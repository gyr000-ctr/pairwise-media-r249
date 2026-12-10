
"""分片成败对记录流构造（按种子生成；验收侧另有未公开的畸形构造）。

一条记录定长 19 字节：编号 u16 小端、分片编号 1 字节、分子 u64 小端、分母 u64 小端。
记录首尾相接、不留分隔；流尾不足一条记录的字节是残量。
"""
import random
import struct

MAXREC = 262144
INTMAX = 1 << 63
SHMAX = 1 << 72
_SHARDS = 8
_REC = struct.Struct("<HBQQ")
PUBLIC = ("single", "uniform", "lopsided", "tiny", "many", "replay", "outlier",
          "bulk", "mid", "big", "empty")


def rec(rid, shard, num, den):
    return _REC.pack(rid & 0xFFFF, shard, num, den)


def _pairs(case, seed):
    rnd = random.Random(seed)
    if case == "single":
        return [(0, 3, 5, 7)]
    if case == "uniform":
        return [(k, k % _SHARDS, rnd.randrange(1, 1 << 20), rnd.randrange(1, 1 << 20))
                for k in range(200)]
    if case == "lopsided":
        return [(k, k % _SHARDS, rnd.randrange(1 << 40, 1 << 62), rnd.randrange(1, 7))
                for k in range(120)]
    if case == "tiny":
        return [(k, k % _SHARDS, rnd.randrange(1, 7), rnd.randrange(1 << 40, 1 << 62))
                for k in range(120)]
    if case == "many":
        return [(k, k % _SHARDS, rnd.randrange(1, 1 << 30), rnd.randrange(1, 1 << 30))
                for k in range(1024)]
    if case == "replay":
        base = [(k, k % _SHARDS, rnd.randrange(1, 1 << 24), rnd.randrange(1, 1 << 24))
                for k in range(100)]
        out = list(base)
        for k in (3, 7, 11, 19, 23, 31, 47, 60, 71, 88):
            out.append(base[k])
        rnd.shuffle(out)
        return out
    if case == "outlier":
        return [(0, 0, (1 << 63) - 1, 1), (1, 1, 1, (1 << 63) - 1),
                (2, 2, (1 << 62) * 3, (1 << 61)), (3, 3, 7, 11),
                (4, 4, (1 << 55), 3), (5, 5, 9, (1 << 55))]
    if case in ("bulk", "mid", "big"):
        n = {"bulk": 1024, "mid": 8192, "big": 221000}[case]
        return [(k & 0xFFFF, k % _SHARDS, ((k * 2654435761) % (1 << 40)) + 1,
                 ((k * 40503) % (1 << 30)) + 1) for k in range(n)]
    raise ValueError(case)


def stream(case="uniform", seed=7):
    """返回 (字节串, 记录条数)。"""
    pairs = _pairs(case, seed)
    return b"".join(rec(*p) for p in pairs), len(pairs)


def gen_records(count, seed=5):
    """一次性产出（大档位用，避免一次铺满内存）。"""
    for k in range(count):
        yield rec(k & 0xFFFF, k % _SHARDS, ((k * 2654435761) % (1 << 40)) + 1,
                  ((k * 40503) % (1 << 30)) + 1)
