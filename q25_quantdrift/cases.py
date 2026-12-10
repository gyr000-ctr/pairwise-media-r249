
"""分段取样块构造（按种子生成；验收侧另有未公开的畸形构造）。

一段 = 段号 u16 小端 + 条数 u16 小端 + 条数组；每条 = 序号 u32 小端 + 取值 8 字节小端双精度。
段号只增不减；段内序号取 0..4095，重复到达表示上游重放且与首次取值相同；单段条数上限 512。
流尾不足一段的字节是残量，静默丢弃。
"""
import random
import struct

SEQMAX = 4096
MAXROW = 512
_PAIR = struct.Struct("<Id")
PUBLIC = ("single", "tiny", "full", "sparse", "mixed", "replay", "numeric",
          "zero", "fine", "bulk", "mid", "big", "empty")


def seg(segnum, rows):
    """拼一段：rows 为 (序号, 取值) 序列。"""
    return (struct.pack("<HH", segnum & 0xFFFF, len(rows))
            + b"".join(_PAIR.pack(seq & 0xFFFFFFFF, float(val)) for seq, val in rows))


def _rows(segnum, count, seed, mode="gauss"):
    rnd = random.Random(seed * 1000 + segnum)
    seqs = list(range(SEQMAX))
    rnd.shuffle(seqs)
    seqs = seqs[:count]
    if mode == "gauss":
        return [(q, rnd.gauss(0.0, 1.0)) for q in seqs]
    if mode == "grain":
        return [(q, ((q * 37) % 997) / 8.0 - 62.0) for q in seqs]
    if mode == "zero":
        return [(q, 0.0 if q % 2 else -0.0) for q in seqs]
    if mode == "scale":
        pat = (1e150, -1e150, 1e16, 1.0, 5e-324, -3e-323, 1e-300, 2.0)
        return [(q, pat[q % len(pat)]) for q in seqs]
    raise ValueError(mode)


def _segments(case, seed, count=None):
    if case == "empty":
        return []
    if case == "single":
        return [seg(0, [(7, 2.5)])]
    if case == "tiny":
        return [seg(0, [(0, 1.5), (1, -2.5)]), seg(1, [(3, 0.5)]),
                seg(2, [(0, 0.0), (4095, -0.0)])]
    if case == "full":
        return [seg(k, _rows(k, MAXROW, 3)) for k in range(8)]
    if case == "sparse":
        sizes = (3, 5, 9, 1)
        return [seg(k, _rows(k, sizes[k % 4], 4)) for k in range(40)]
    if case == "mixed":
        sizes = (1, 2, 7, 64, 3, 33)
        return [seg(k, _rows(k, sizes[k % 6], 5)) for k in range(6)]
    if case == "replay":
        out = []
        for k in range(6):
            rows = _rows(k, 64, 6)
            dup = list(rows)
            random.Random(k).shuffle(dup)
            out.append(seg(k, rows + dup[:32] + rows[:8]))
        return out
    if case == "numeric":
        out = []
        for k in range(4):
            out.append(seg(k, _rows(k, 32, 7, "scale")))
        return out
    if case == "zero":
        return [seg(k, _rows(k, 60, 8, "zero")) for k in range(5)]
    if case in ("bulk", "mid", "big"):
        n = count or {"bulk": 16, "mid": 400, "big": 700}[case]
        return [seg(k, _rows(k, MAXROW, 9, "grain")) for k in range(n)]
    if case == "fine":
        n = count or 400
        return [seg(k, _rows(k, 64, 9, "grain")) for k in range(n)]
    raise ValueError(case)


def stream(case="mixed", seed=7, count=None):
    """返回 (字节串, 条数)。"""
    segs = _segments(case, seed, count)
    return b"".join(segs), sum(struct.unpack_from("<H", s, 2)[0] for s in segs)


def gen_segments(nseg, seed=5):
    """一次性产出（大档位用，避免一次铺满内存）。"""
    for k in range(nseg):
        yield seg(k, _rows(k, MAXROW, seed, "grain"))
