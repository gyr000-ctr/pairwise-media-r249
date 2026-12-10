
"""分片成败对的整数折叠（现象：同一批对换个到达次序，全局比率末位就跳；
重复编号的残包混进来后分子被重复计入，各分片比率的极差也跟着失真）。

一条记录定长 19 字节：编号 u16 小端、分片编号 1 字节、分子 u64 小端、分母 u64 小端。
记录首尾相接；流尾不足一条记录的字节是残量，静默丢弃。分片编号取 0..7。
编号重复的记录按跳过型丢弃（同一编号只按首次计入）并计数。
返回 {"records", "skipped", "skip_codes", "shards", "num_total", "den_total",
"ratio", "max_ratio", "min_ratio"}：计入记录数、跳过记录数、两类跳过编号各自的计数、
出现过的分片数、分子合计、分母合计、全局比率（空输入取 0.0）、
各分片比率的最大值与最小值（无分片时均取 0.0）。分子与分母都按整数精确累加，
比率按整数商一次舍入。
错误码：42301 分片编号超过 7、42302 分母为零、42303 记录条数超过 262144、
42306 单分片分子合计超过 2 的 72 次方（以上四类为致命型，终止本次调用）；
42304 编号重复、42305 分子或分母不小于 2 的 63 次方（以上两类为跳过型，丢弃该条按编号计数后继续）。
同一条命中多条时按 42301、42302、42305、42304、42306 的顺序取第一条。
"""
import threading
from fractions import Fraction
from struct import Struct

MAXREC = 262144
INTMAX = 1 << 63
SHMAX = 1 << 72
NREC = 19

_REC = Struct("<HBQQ")

_STATS = {"calls": 0, "alloc": 0}

# 常驻分片状态：导入时一次性分配，调用期间就地复用，零新增分配。
# _SEEN 存“编号最近一次被计入时的调用纪元”，免逐次清表；纪元只增不减，
# 上一调用残留的标记自然失效，致命错误中途退出也不会污染后续调用。
_SEEN = [0] * 65536
_SNUM = [0] * 8
_SDEN = [0] * 8
_LOCK = threading.Lock()
_EPOCH = 0


def reset_stats():
    _STATS["calls"] = 0
    _STATS["alloc"] = 0


def stats():
    """返回本模块计数器：调用次数、分片状态新增分配次数。"""
    return dict(_STATS)


def merge(blob):
    """blob: 首尾相接的分片成败对记录块（bytes/bytearray/memoryview）。"""
    global _EPOCH
    mv = memoryview(blob)
    if mv.format != "B" or mv.itemsize != 1:
        mv = mv.cast("B")
    L = len(mv)
    whole = L - L % NREC
    if whole // NREC > MAXREC:
        raise ValueError(42303)
    buf = mv if whole == L else mv[:whole]
    with _LOCK:
        _EPOCH += 1
        epoch = _EPOCH
        seen = _SEEN
        snum = _SNUM
        sden = _SDEN
        for k in range(8):
            snum[k] = 0
            sden[k] = 0
        records = 0
        skipped = 0
        sc0 = 0
        sc1 = 0
        num_tot = 0
        den_tot = 0
        i63 = INTMAX
        s72 = SHMAX
        for rid, shard, num, den in _REC.iter_unpack(buf):
            if shard > 7:
                raise ValueError(42301)
            if den == 0:
                raise ValueError(42302)
            if num >= i63 or den >= i63:
                skipped += 1
                sc1 += 1
                continue
            if seen[rid] == epoch:
                skipped += 1
                sc0 += 1
                continue
            seen[rid] = epoch
            records += 1
            num_tot += num
            den_tot += den
            s = snum[shard] + num
            if s > s72:
                raise ValueError(42306)
            snum[shard] = s
            sden[shard] += den
        shards = 0
        best = 0.0
        worst = 0.0
        for k in range(8):
            d = sden[k]
            if d:
                r = float(Fraction(snum[k], d))
                if shards == 0:
                    best = r
                    worst = r
                elif r > best:
                    best = r
                elif r < worst:
                    worst = r
                shards += 1
        ratio = float(Fraction(num_tot, den_tot)) if den_tot else 0.0
        _STATS["calls"] += 1
        return {"records": records, "skipped": skipped,
                "skip_codes": [sc0, sc1], "shards": shards,
                "num_total": num_tot, "den_total": den_tot,
                "ratio": ratio, "max_ratio": best, "min_ratio": worst}
