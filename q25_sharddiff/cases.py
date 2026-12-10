
"""差分分片构造（按种子生成；验收侧另有未公开的畸形构造）。

一个分片是 (编号, 基准, 尺度, 增量字节串)：增量每 8 字节为本机小端双精度，允许零字节；
编号取 0..2047，基准为有限双精度，尺度为正有限双精度。
分片内第 i 个取值为基准加上第 i 个增量乘尺度，按双精度逐项计算。
"""
import array
import os
import random

IDS = 2048
MAXSH = 4096
PUBLIC = ("uniform", "scaled", "single", "many", "ragged", "replay", "cancel",
          "huge", "subnormal", "over", "bulk", "mid", "big", "empty")

if os.sys.byteorder != "little":
    raise RuntimeError("本机不是小端")


def shard(sid, deltas, base=0.0, scale=1.0):
    return (sid, float(base), float(scale), array.array("d", deltas).tobytes())


def shards(case="uniform", seed=7, count=None):
    """返回 (分片列表, 增量总数)。"""
    rnd = random.Random(seed)
    if case == "empty":
        return [], 0
    if case == "single":
        return [shard(7, [2.5], 0.5)], 1
    if case == "uniform":
        out = [shard(k, [rnd.gauss(0.0, 1.0) for _ in range(512)], 0.5)
               for k in range(8)]
        return out, 8 * 512
    if case == "scaled":
        bases = (0.0, 1e-3, 5.0, -2.5, 1e6, 0.25, -1e150, 3.0)
        scales = (1.0, 0.5, 2.0, 0.25, 4.0, 0.125, 1.5, 0.75)
        out = [shard(k, [rnd.gauss(0.0, 1.0) for _ in range(256)], bases[k], scales[k])
               for k in range(8)]
        return out, 8 * 256
    if case == "many":
        out = [shard(k % IDS, [rnd.gauss(0.0, 1.0) for _ in range(4)], 0.125)
               for k in range(2048)]
        return out, 2048 * 4
    if case == "ragged":
        sizes = (0, 1, 7, 64, 0, 513, 2, 4096)
        out = [shard(k, [rnd.uniform(-3.0, 3.0) for _ in range(size)], 1.5)
               for k, size in enumerate(sizes)]
        return out, sum(sizes)
    if case == "replay":
        base = [shard(k, [rnd.uniform(-2.0, 2.0) for _ in range(9)], 0.5)
                for k in range(20)]
        out = list(base)
        rnd.shuffle(base)
        out.extend(base[:12])
        return out, (20 + 12) * 9
    if case == "cancel":
        return [shard(0, [1e16, 1.0, -1e16], 1e16),
                shard(1, [3.0, -1.0, 1e-16], 1e16),
                shard(2, [1e16, -1e16, 2.0], -1e16),
                shard(3, [1.0, -1.0, 2.5], 0.0)], 12
    if case == "huge":
        return [shard(0, [1e150, -1e150, 5e149], 1e150, 5e-151),
                shard(1, [-5e149, 1e150, -1e150], -1e140, 1.0),
                shard(2, [3e149, -1e149], 2.0, 1e140)], 8
    if case == "subnormal":
        return [shard(0, [5e-324, -5e-324, 1e-322], 5e-324),
                shard(1, [-3e-323, 5e-324], 0.0, 1.0)], 5
    if case == "over":
        return [shard(0, [1e308, 1e308, 7.5], 1e308),
                shard(1, [1e308, -1e308], 0.0, 2.0)], 5
    if case in ("bulk", "mid", "big"):
        n = count or {"bulk": 64, "mid": 512, "big": 4096}[case]
        out = []
        for k in range(n):
            out.append(shard(k % IDS, [rnd.gauss(0.0, 1.0) for _ in range(512)], 0.5))
        return out, n * 512
    raise ValueError(case)


def gen_shards(nshards, seed=5):
    """一次性产出（大档位用，避免一次铺满内存）。"""
    rnd = random.Random(seed)
    for k in range(nshards):
        yield shard(k % IDS, [rnd.gauss(0.0, 1.0) for _ in range(512)], 0.5)
