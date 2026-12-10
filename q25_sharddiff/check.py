
"""公开检查：功能 / 精度 / 资源 / 边界 / 性能 / 稳定性，与两条只读参照同时比对。"""
import array
import gc
import random
import sys
import threading
import time
import tracemalloc
from fractions import Fraction

import cases
import core
import witness

REL = 1e-12
MEM_MAX = 4096
ACCEL = 20.0
DROP = 0.10


def fail(msg):
    print("FAIL %s" % msg)
    sys.exit(1)


def best_pair(a, b, reps=3):
    """参照实现与当前实现交错计时，各取最小值，抵消机器抖动。"""
    gc.disable()
    try:
        ta = float("inf")
        tb = float("inf")
        for _ in range(reps):
            t0 = time.perf_counter()
            a()
            dt = time.perf_counter() - t0
            if dt < ta:
                ta = dt
            t0 = time.perf_counter()
            b()
            dt = time.perf_counter() - t0
            if dt < tb:
                tb = dt
        return ta, tb
    finally:
        gc.enable()


def per_unit_pair(small, big, n_small, n_big, reps=9):
    """大小两档交错计时并各取最小值，返回每单位耗时（秒）。"""
    gc.disable()
    try:
        ta = float("inf")
        tb = float("inf")
        for _ in range(reps):
            t0 = time.perf_counter()
            small()
            dt = time.perf_counter() - t0
            if dt < ta:
                ta = dt
            t0 = time.perf_counter()
            big()
            dt = time.perf_counter() - t0
            if dt < tb:
                tb = dt
        return ta / n_small, tb / n_big
    finally:
        gc.enable()


def scale_pair(a, b, n_small, n_big, reps=9, tries=3):
    """规模档检查：每单位耗时涨幅达标即通过，机器抖动时最多重测三次。"""
    last = (0.0, 0.0)
    for _ in range(tries):
        x, y = per_unit_pair(a, b, n_small, n_big, reps=reps)
        last = (x, y)
        if y <= (1.0 + DROP) * x:
            return last, True
    return last, False


def peak_of(fn):
    tracemalloc.start()
    tracemalloc.reset_peak()
    r = fn()
    _cur, peak = tracemalloc.get_traced_memory()
    tracemalloc.stop()
    return r, peak

IDS = 2048


def exact(shards):
    """第二条参照：整批逐项按精确有理数累加（与只读参照的逐分片有理小计不同）。"""
    seen = set()
    n = 0
    skipped = 0
    used = 0
    total = Fraction(0)
    dmax = 0.0
    for sid, base, scale, blob in shards:
        mv = memoryview(blob)
        if mv.format != "d" or mv.itemsize != 8:
            mv = mv.cast("d")
        if sid in seen:
            skipped += 1
            continue
        seen.add(sid)
        used += 1
        n += len(mv)
        for d in mv:
            total += Fraction(base + d * scale)
            a = d * scale
            if a < 0.0:
                a = -a
            if a > dmax:
                dmax = a
    try:
        ft = float(total)
    except OverflowError:
        raise ValueError(42106)
    return {"n": n, "skipped": skipped, "shards": used, "total": ft,
            "mean": (ft / n) if n else 0.0, "delta_max": dmax}


def verify(got, exp, tag):
    if not isinstance(got, dict):
        fail("%s 返回值不是字典" % tag)
    for k in ("n", "skipped", "shards"):
        if got.get(k) != exp[k]:
            fail("%s %s=%r 期望 %r" % (tag, k, got.get(k), exp[k]))
    for k in ("total", "mean", "delta_max"):
        try:
            g = float(got.get(k))
        except (TypeError, ValueError):
            fail("%s %s 不是数值" % (tag, k))
        e = exp[k]
        if abs(g - e) > REL * max(abs(e), 1e-300):
            fail("%s %s=%r 期望 %r" % (tag, k, g, e))


def verify_subset(got, exp, keys, tag):
    part = {k: exp[k] for k in keys}
    for k in keys:
        if k in ("total", "mean", "delta_max"):
            try:
                g = float(got.get(k))
            except (TypeError, ValueError):
                fail("%s %s 不是数值" % (tag, k))
            e = part[k]
            if abs(g - e) > REL * max(abs(e), 1e-300):
                fail("%s %s=%r 期望 %r" % (tag, k, g, e))
        elif got.get(k) != part[k]:
            fail("%s %s=%r 期望 %r" % (tag, k, got.get(k), part[k]))


def both(sh, tag):
    verify(core.merge(sh), exact(sh), tag + "/逐项有理")
    verify(core.merge(sh), witness.merge(sh), tag + "/只读参照")


def regroup(vals, mode, seed=7, base=0.0):
    """把同一批增量按不同分片粒度重切（编号重排，基准与尺度不变）。"""
    rnd = random.Random(seed)
    if mode == "one":
        groups = [vals]
    elif mode == "pairs":
        groups = [vals[i:i + 2] for i in range(0, len(vals), 2)]
    elif mode == "pervalue":
        groups = [[v] for v in vals]
    elif mode == "random":
        cuts = sorted(rnd.sample(range(len(vals) + 1), min(9, len(vals))))
        groups = []
        prev = 0
        for c in cuts:
            groups.append(vals[prev:c])
            prev = c
        groups.append(vals[prev:])
    elif mode == "wide":
        groups = [vals[i:i + 97] for i in range(0, len(vals), 97)]
    else:
        raise ValueError(mode)
    return [cases.shard(k, g, base) for k, g in enumerate(groups)]


def main():
    # 一、功能：等规模 / 悬殊尺度 / 单分片 / 大量小分片 / 参差含空 / 含重放
    for case in ("uniform", "scaled", "single", "many", "ragged", "replay"):
        sh, _n = cases.shards(case, 7)
        both(sh, case)
    verify(core.merge([]),
           {"n": 0, "skipped": 0, "shards": 0, "total": 0.0, "mean": 0.0,
            "delta_max": 0.0}, "空输入")

    # 二、不变量：同一批增量按五种分片粒度重切，与粒度无关的四项逐项一致
    rnd = random.Random(13)
    vals = [rnd.gauss(0.0, 1.0) for _ in range(600)]
    one = [cases.shard(0, vals)]
    exp1 = exact(one)
    ref1 = witness.merge(one)
    for mode in ("one", "pairs", "pervalue", "random", "wide"):
        parts = regroup(vals, mode)
        got = core.merge(parts)
        verify_subset(got, exp1, ("n", "total", "mean", "delta_max"), "重切/%s" % mode)
        verify_subset(got, ref1, ("n", "total", "mean", "delta_max"),
                      "重切/%s/只读参照" % mode)
    bleed = [1e16, 1.0, -1e16] * 64
    one_b = [cases.shard(0, bleed)]
    exp_b = exact(one_b)
    for mode in ("one", "pairs", "pervalue", "random", "wide"):
        got = core.merge(regroup(bleed, mode))
        verify_subset(got, exp_b, ("n", "total", "delta_max"), "近抵消/%s" % mode)
        if abs(got["total"] - 64.0) > REL * 64.0:
            fail("近抵消重切后合计 %r 期望 64" % (got.get("total"),))
        if got["delta_max"] != 1e16:
            fail("近抵消重切后单增量上界 %r 期望 1e16" % (got.get("delta_max"),))
    base_sh, _n = cases.shards("uniform", 15)
    exp2 = exact(base_sh)
    ref2 = witness.merge(base_sh)
    shuffled = list(base_sh)
    random.Random(5).shuffle(shuffled)
    verify(core.merge(shuffled), exp2, "打乱顺序")
    verify(core.merge(shuffled), ref2, "打乱顺序/只读参照")
    replay = list(base_sh) + list(base_sh)
    got = core.merge(replay)
    exp3 = dict(exp2)
    exp3["skipped"] = len(base_sh)
    verify(got, exp3, "整段重放")
    if got["skipped"] != len(base_sh):
        fail("整段重放跳过数 %r 期望 %d" % (got.get("skipped"), len(base_sh)))

    # 三、精度：1e16 基准近抵消、1e150 尺度悬殊、次正规
    for case in ("cancel", "huge", "subnormal"):
        sh, _n = cases.shards(case, 9)
        both(sh, case)

    # 四、边界与畸形：逐类唯一编号，跳过型继续 / 致命型终止，之后仍可继续
    good = cases.shards("uniform", 5)[0]
    bad = [
        (42101, [cases.shard(IDS, [1.0])]),
        (42101, [cases.shard(-1, [1.0])]),
        (42102, [cases.shard(0, [])] * 4097),
        (42103, [cases.shard(0, [1.0], float("nan"))]),
        (42103, [cases.shard(0, [1.0], 1.0, 0.0)]),
        (42103, [cases.shard(0, [1.0], 1.0, -1.0)]),
        (42103, [cases.shard(0, [1.0], 1.0, float("inf"))]),
        (42104, [(0, 1.0, 1.0, b"\x00" * 12)]),
        (42105, [cases.shard(0, [1.0, float("nan")])]),
        (42105, [cases.shard(0, [float("inf")])]),
        (42105, [cases.shard(0, [float("-inf")])]),
        (42106, [cases.shard(0, [1e308, 1e308], 1e308)]),
        (42106, [cases.shard(0, [1e308, 1e308, 7.5], 1e308)]),
    ]
    for code, sh in bad:
        try:
            core.merge(sh)
            fail("畸形分片 %d 未报错" % code)
        except ValueError as e:
            if not e.args or e.args[0] != code:
                fail("畸形分片错误码 %r 期望 %d" % (e.args[:1], code))
        except Exception as e:  # noqa: BLE001
            fail("畸形分片抛了 %r 期望 ValueError(%d)" % (type(e).__name__, code))
    dup = [cases.shard(0, [2.0, 4.0]), cases.shard(1, [1.0], 0.5, 0.5),
           cases.shard(0, [9.0]), cases.shard(2, [])]
    got = core.merge(dup)
    if got["n"] != 3 or got["skipped"] != 1 or got["shards"] != 3:
        fail("跳过型处理不对：%r" % (got,))
    if abs(got["total"] - 7.0) > 1e-12:
        fail("跳过型合计 %r 期望 7" % (got.get("total"),))
    both(good, "坏输入之后复算")

    # 五、资源：4 KB / 1 MB / 4 MB 三档，新增内存峰值与工作缓冲分配
    for name, nshards in (("4KB", 1), ("1MB", 256), ("4MB", 1024)):
        sh = list(cases.gen_shards(nshards))
        core.reset_stats()
        _r, peak = peak_of(lambda: core.merge(sh))
        st = core.stats()
        if peak > MEM_MAX:
            fail("%s 单次调用新增内存峰值 %d 字节超过 %d" % (name, peak, MEM_MAX))
        if st.get("alloc", 0) != 0:
            fail("%s 工作缓冲被新增分配了 %d 次" % (name, st["alloc"]))
        del sh

    # 六、性能：与只读参照比吞吐，且规模放大 10 倍后每增量耗时涨幅不超过 10%
    bulk, _n = cases.shards("bulk", 12)
    core.merge(bulk)
    tb, tn = best_pair(lambda: witness.merge(bulk), lambda: core.merge(bulk))
    verify(core.merge(bulk), witness.merge(bulk), "性能档")
    ratio = tb / max(tn, 1e-9)
    if ratio < ACCEL:
        fail("吞吐只有只读参照的 %.2f 倍（参照 %.1f ms，当前 %.3f ms）"
             % (ratio, tb * 1e3, tn * 1e3))
    small, _a = cases.shards("bulk", 21, 16)
    large, _b = cases.shards("big", 22, 160)
    for _ in range(3):
        core.merge(small)
        core.merge(large)
    (t_small, t_big), ok_drop = scale_pair(lambda: core.merge(small),
                                   lambda: core.merge(large), 16 * 512, 160 * 512,
                                   reps=11)
    if not ok_drop:
        fail("规模放大 10 倍后每增量耗时从 %.2f ns 涨到 %.2f ns（超过 %.0f%%）"
             % (t_small * 1e9, t_big * 1e9, DROP * 100))

    # 七、稳定性：8 线程并发结果与单线程一致
    docs = []
    for case in ("uniform", "scaled", "many", "cancel"):
        sh, _n = cases.shards(case, 31)
        docs.append((sh, exact(sh)))
    errors = []
    barrier = threading.Barrier(8)

    def work(k):
        try:
            barrier.wait()
            for r in range(2):
                sh, exp = docs[(k + r) % len(docs)]
                verify(core.merge(sh), exp, "并发%d" % k)
        except SystemExit:
            errors.append("线程 %d 断言失败" % k)
        except Exception as e:  # noqa: BLE001
            errors.append("线程 %d 抛 %r" % (k, e))

    threads = [threading.Thread(target=work, args=(k,)) for k in range(8)]
    for t in threads:
        t.start()
    for t in threads:
        t.join()
    if errors:
        fail("并发不一致: " + errors[0])
    for sh, exp in docs:
        verify(core.merge(sh), exp, "并发后复算")

    # 八、工具链
    import bench
    bench.main()
    print("OK sharddiff")
    sys.exit(0)


if __name__ == "__main__":
    main()
