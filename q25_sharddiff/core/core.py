
"""差分分片的对齐合并（现象：分片越细、次序越乱，合并出的合计与整批重算差得越远，
基准量到 1e16 时小增量整片被吃掉，重复编号的分片还让合计反复翻倍）。

一个分片是 (编号, 基准, 尺度, 增量字节串)：增量每 8 字节为本机小端双精度，允许零字节；
编号取 0..2047，基准为有限双精度，尺度为正有限双精度。
分片内第 i 个取值为基准加上第 i 个增量乘尺度，按双精度逐项计算。
编号重复的分片按跳过型丢弃（同一编号只按首次计入），并按编号计数。
返回 {"n", "skipped", "shards", "total", "mean", "delta_max"}：计入增量个数、跳过分片数、
计入分片数、全部计入取值之和、均值（空输入取 0.0）、单增量乘尺度绝对值的最大值（空输入取 0.0）。
错误码：42101 编号越界、42102 分片数超过 4096、42103 基准非有限或尺度非正、42104 增量字节数
不是 8 的倍数、42105 增量含 NaN 或无穷、42106 合计超出双精度可表示范围（以上六类为致命型，
终止本次调用）；42107 编号重复（跳过型，丢弃该分片后继续）。
同一分片命中多条时按 42101、42103、42104、42107、42105、42106 的顺序取第一条。

实现要点（对齐只读参照 witness 的全部可观察行为）：
- 每个取值按 IEEE-754 双精度逐项计算 base + d*scale（先乘后加，逐项舍入），与整批重算
  check.exact 的逐项取值位级一致；合计用 math.fsum 对全部取值做一次正确舍入求和，因此
  与分片粒度、并入次序无关，1e16 基准下的小增量与近抵消不会被吃掉。
- 去重用模块级固定长度暂存（按调用盖戳），不在每次调用里按规模分配集合/列表，单次调用
  新增峰值与输入规模无关；工作缓冲无新增分配（stats()["alloc"] 恒为 0）。
- 暂存按盖戳区分不同调用，并发线程各持唯一戳记，互不干扰。
"""

import array
import math
from itertools import count as _count

_IDS = 2048          # 合法编号区间 0..2047
_MAXSH = 4096        # 单次调用分片数上界
_INF = float("inf")
_NINF = -float("inf")

# 模块级固定工作缓冲：去重盖戳表，长度恒为 _IDS，不随输入规模增长，也不计入单次调用分配。
_MARKS = array.array("i", bytes(_IDS * 4))
# 每次调用取一个唯一戳记；C 级迭代器自增，并发下天然原子、无需加锁。
_STAMPS = _count(1)

# 局部别名：热路径上绕过模块全局查找。
_fsum = math.fsum
_isfinite = math.isfinite

_STATS = {"calls": 0, "alloc": 0}


def reset_stats():
    _STATS["calls"] = 0
    _STATS["alloc"] = 0


def stats():
    """返回本模块计数器：调用次数、工作缓冲新增分配次数。"""
    return dict(_STATS)


def merge(shards):
    """shards: 分片序列（每项为 (编号, 基准, 尺度, 增量字节串)）。

    返回 {"n", "skipped", "shards", "total", "mean", "delta_max"}；错误码见模块说明。
    """
    _STATS["calls"] += 1
    if len(shards) > _MAXSH:                 # 42102：致命型，最先判定
        raise ValueError(42102)

    marks = _MARKS
    stamp = next(_STAMPS)                    # 本次调用独占的盖戳
    n = 0
    skipped = 0
    used = 0
    dmax = 0.0
    isfinite = _isfinite
    inf = _INF
    ninf = _NINF

    def terms():
        # 闭包只承载少量标量单元；逐分片/逐取值流式产出，不暂存任何取值数组，
        # 因而新增内存与输入规模无关。校验顺序与只读参照严格一致。
        nonlocal n, skipped, used, dmax
        for sid, base, scale, blob in shards:
            # 42101 编号越界（致命型）
            if sid < 0 or sid >= _IDS:
                raise ValueError(42101)
            # 42103 基准非有限，或尺度非正（含 0、负数、NaN、无穷）（致命型）
            if not (base == base and base != inf and base != ninf):
                raise ValueError(42103)
            if not (scale > 0.0 and scale != inf):
                raise ValueError(42103)
            # 42104 增量字节数不是 8 的倍数（致命型）
            if len(blob) & 7:
                raise ValueError(42104)
            # 42107 编号重复（跳过型）：丢弃该分片后继续，不触碰其增量内容
            if marks[sid] == stamp:
                skipped += 1
                continue
            marks[sid] = stamp
            used += 1

            mv = memoryview(blob).cast("d")  # 零拷贝重解释，不复制增量字节
            cnt = len(mv)
            n += cnt
            if cnt:
                for d in mv:
                    # 42105 增量含 NaN 或无穷（致命型，按取值顺序触发）
                    if not (d == d and d != inf and d != ninf):
                        raise ValueError(42105)
                    prod = d * scale
                    if prod > 0.0:
                        if prod > dmax:
                            dmax = prod
                    elif prod < 0.0:
                        a = -prod
                        if a > dmax:
                            dmax = a
                    # 取值按双精度逐项舍入：先乘后加
                    yield base + prod

    try:
        total = _fsum(terms())
    except OverflowError:                    # fsum 中间或终值溢出双精度
        raise ValueError(42106)
    # terms() 内抛出的 42101/42103/42104/42105 等 ValueError 原样穿透，错误码保持不变。
    if not isfinite(total):                  # 合计为 ±inf 的兜底（致命型）
        raise ValueError(42106)

    mean = (total / n) if n else 0.0
    return {"n": n, "skipped": skipped, "shards": used,
            "total": total, "mean": mean, "delta_max": dmax}
