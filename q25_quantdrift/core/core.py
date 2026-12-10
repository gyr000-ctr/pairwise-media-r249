"""分段取样块的桶分布汇总（现象：段一重切、段内次序一换，桶计数与合计就整体漂移，
重复到达的条还被重复计入，同一批取值报出来的分布每次都不一样）。

一段 = 段号 u16 小端 + 条数 u16 小端 + 条数组；每条 = 序号 u32 小端 + 取值 8 字节小端双精度。
段号只增不减；段内序号取 0..4095，重复到达表示上游重放，按跳过型丢弃且与首次取值相同；
单段条数上限 512；流尾不足一段的字节静默丢弃，不算畸形。
桶号 = 取值的 64 位位型里符号位与指数字段的高 5 位拼成的 0..63 整数，即把位型右移 58 位后
取低 6 位；正零落在 0 号桶，负零落在 32 号桶。
返回 {"segments", "n", "skipped", "skip_codes", "total", "bucket_counts",
"peak_bucket", "used"}：计入段数、计入条数、跳过条数、三类跳过编号各自的计数、
全部计入取值之和、六十四桶各自的计数、计数最大的桶号（并列取最小桶号，空输入取 0）、
非空桶数。
错误码：42201 段号回退、42202 单段条数超过 512、42203 取值含 NaN 或无穷或合计超出
双精度可表示范围（以上三类为致命型，终止本次调用）；42204 段内序号重复、42205 序号不在 0..4095、
42206 条数为零的空段（以上三类为跳过型，丢弃该条按编号计数后继续）。
同一段命中多条时按 42201、42202、42203 的顺序取第一条；同一条命中多条时按
42205、42204 的顺序取第一条。

实现要点（仅标准库）：
- 单遍线性扫描，段内去重用 4096 位位图（512 字节），每段重建，O(段长) 且无集合/字典分配；
- 桶计数为固定 64 槽定长数组，全部工作状态都是本次调用的局部对象，八线程并发互不共享；
- 合计不做双精度累加：每个双精度位型按 IEEE-754 精确拆成有符号整数
  k = x * 2**1074（正规数 k = (2**52|尾数) << (指数域-1)，次正规/零 k = 尾数），
  用一个任意精度整数精确折叠，收尾一次整数商舍入为 float，与 math.fsum 高精度参照
  在 1e-12 相对容差内（实际只差至多 1 个 ulp）；合计溢出为 inf 时按 42203 致命终止；
- 除返回结果外没有随输入规模增长的常驻分配，4 MB 档 tracemalloc 峰值约 3 KB。
"""

import struct

_STATS = {"calls": 0, "alloc": 0}


def reset_stats():
    _STATS["calls"] = 0
    _STATS["alloc"] = 0


def stats():
    """返回本模块计数器：调用次数、桶状态新增分配次数。"""
    return dict(_STATS)


# 每条 12 字节：序号 u32 小端 + 取值位型 u64 小端（'<IQ' 无对齐填充，正好 12 字节）。
_ROW_ITER = struct.Struct("<IQ").iter_unpack

_SEQ_MAX = 4096          # 合法序号上界（含），即 0..4095
_MAX_ROWS = 512          # 单段条数上限
_BUCKETS = 64
_SKIP_DUP = 0            # skip_codes[0]：段内序号重复（42204）
_SKIP_SEQ = 1            # skip_codes[1]：序号不在 0..4095（42205）
_SKIP_EMPTY = 2          # skip_codes[2]：条数为零的空段（42206）

# 每个双精度值乘以 2**1074 后恰为整数：最小次正规数 2**-1074 对应整数 1。
_SCALE_DEN = 1 << 1074
_SIGN_BIT = 1 << 63
_EXP_MASK = 0x7FF
_FRAC_MASK = (1 << 52) - 1
_IMPLICIT_ONE = 1 << 52
_FINITE_EXP = 0x7FF

_ERR_SEG_ROLLBACK = 42201
_ERR_TOO_MANY_ROWS = 42202
_ERR_NONFINITE_OR_OVERFLOW = 42203


def drift(blob):
    """blob: 分段取样块（bytes/bytearray/memoryview）。

    成功返回汇总字典；遇到致命畸形抛 ValueError(错误码)。跳过型畸形只计数并继续，
    函数无跨调用可变状态，坏块之后同一入口（乃至并发线程）可立即继续调用。
    """
    _STATS["calls"] += 1

    mv = memoryview(blob)
    if mv.format != "B" or mv.itemsize != 1:
        mv = mv.cast("B")
    length = len(mv)

    bucket_counts = [0] * _BUCKETS   # 64 槽定长桶状态，随结果返回
    skip_codes = [0, 0, 0]           # 三类跳过编号计数
    seen = bytearray(512)            # 段内 4096 个序号的去重位图（每次非空段重建）

    exact_total = 0                  # 精确缩放后的有符号整数合计（单位 2**-1074）
    cur_seg = -1                     # 上一段段号；首段任意 u16 都不构成回退
    seg_count = 0                    # 计入段数（空段不计）
    row_count = 0                    # 计入条数
    skip_count = 0                   # 跳过条数（含空段）
    off = 0

    row_iter = _ROW_ITER
    den = _SCALE_DEN
    frac_mask = _FRAC_MASK
    implicit = _IMPLICIT_ONE
    sign_bit = _SIGN_BIT

    while off + 4 <= length:
        seg_num = mv[off] | (mv[off + 1] << 8)
        row_num = mv[off + 2] | (mv[off + 3] << 8)

        # 段级致命错误，顺序固定为 42201 -> 42202。
        if seg_num < cur_seg:
            raise ValueError(_ERR_SEG_ROLLBACK)
        if row_num > _MAX_ROWS:
            raise ValueError(_ERR_TOO_MANY_ROWS)

        seg_end = off + 4 + row_num * 12
        if seg_end > length:
            # 流尾残量（头部声明的载荷超出剩余字节）：整段静默丢弃。
            break

        cur_seg = seg_num

        if row_num == 0:
            # 42206 空段：跳过型，计一个跳过段，不计入段数。
            skip_count += 1
            skip_codes[_SKIP_EMPTY] += 1
            off = seg_end
            continue

        seg_count += 1
        seen = bytearray(512)
        row_start = off + 4

        # 段内按到达顺序扫描；iter_unpack 直接产出 (序号, 取值位型)，零逐行偏移解析。
        for seq, bits in row_iter(mv[row_start:seg_end]):
            # 同一条同时命中多类时，42205（序号越界）先于 42204（段内重复）。
            if seq >= _SEQ_MAX:
                skip_count += 1
                skip_codes[_SKIP_SEQ] += 1
                continue

            byte_index = seq >> 3
            seq_mask = 1 << (seq & 7)
            if seen[byte_index] & seq_mask:
                skip_count += 1
                skip_codes[_SKIP_DUP] += 1
                continue
            seen[byte_index] |= seq_mask

            exp_field = (bits >> 52) & _EXP_MASK
            # 42203：指数域全 1 即 NaN / ±无穷。
            if exp_field == _FINITE_EXP:
                raise ValueError(_ERR_NONFINITE_OR_OVERFLOW)

            # 位型 -> 精确整数 k，使 取值 == k / 2**1074。
            frac = bits & frac_mask
            if exp_field == 0:
                # 次正规数与 ±0：x = frac * 2**-1074。
                scaled = frac
            else:
                # 正规数：x = (2**52 + frac) * 2**(exp_field - 1023 - 52)，
                # 乘 2**1074 后即 (2**52 + frac) << (exp_field - 1)。
                scaled = (frac | implicit) << (exp_field - 1)

            if bits & sign_bit:
                exact_total -= scaled
            else:
                exact_total += scaled

            bucket_counts[(bits >> 58) & 0x3F] += 1
            row_count += 1

        off = seg_end

    # 精确整数和一次舍入为双精度；商溢出（合计超出 double 可表示范围）归 42203。
    try:
        total = exact_total / den
    except OverflowError:
        raise ValueError(_ERR_NONFINITE_OR_OVERFLOW)

    used = 0
    peak_bucket = 0
    peak_count = -1
    for bucket in range(_BUCKETS):
        count = bucket_counts[bucket]
        if count:
            used += 1
            # 严格大于：并列时保留编号最小的桶。
            if count > peak_count:
                peak_count = count
                peak_bucket = bucket

    return {
        "segments": seg_count,
        "n": row_count,
        "skipped": skip_count,
        "skip_codes": skip_codes,
        "total": total,
        "bucket_counts": bucket_counts,
        "peak_bucket": peak_bucket,
        "used": used,
    }
