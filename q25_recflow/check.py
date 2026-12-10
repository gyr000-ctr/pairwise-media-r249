
"""公开检查：功能 / 精度 / 资源 / 边界 / 性能 / 稳定性，与两条只读参照同时比对。"""
import gc
import random
import struct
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

MAXREC = 262144
INTMAX = 1 << 63
SHMAX = 1 << 72
NREC = 19


def exact(blob):
    """第二条参照：整块顺序切片、集合去重、整数精确累加、比率用有理数一次舍入。"""
    mv = memoryview(blob)
    if mv.format != "B" or mv.itemsize != 1:
        mv = mv.cast("B")
    L = len(mv)
    whole = L - L % NREC
    if whole // NREC > MAXREC:
        raise ValueError(42303)
    seen = set()
    snum = [0] * 8
    sden = [0] * 8
    num_tot = 0
    den_tot = 0
    records = n_skip = 0
    sc = [0, 0]
    for p in range(0, whole, NREC):
        rid = int.from_bytes(mv[p:p + 2], "little")
        shard = mv[p + 2]
        num = int.from_bytes(mv[p + 3:p + 11], "little")
        den = int.from_bytes(mv[p + 11:p + 19], "little")
        if shard > 7:
            raise ValueError(42301)
        if den == 0:
            raise ValueError(42302)
        if num >= INTMAX or den >= INTMAX:
            n_skip += 1
            sc[1] += 1
            continue
        if rid in seen:
            n_skip += 1
            sc[0] += 1
            continue
        seen.add(rid)
        records += 1
        num_tot += num
        den_tot += den
        snum[shard] += num
        if snum[shard] > SHMAX:
            raise ValueError(42306)
        sden[shard] += den
    shards = 0
    best = 0.0
    worst = 0.0
    for k in range(8):
        if sden[k]:
            r = float(Fraction(snum[k], sden[k]))
            if shards == 0:
                best = r
                worst = r
            elif r > best:
                best = r
            elif r < worst:
                worst = r
            shards += 1
    return {"records": records, "skipped": n_skip, "skip_codes": sc,
            "shards": shards, "num_total": num_tot, "den_total": den_tot,
            "ratio": float(Fraction(num_tot, den_tot)) if den_tot else 0.0,
            "max_ratio": best, "min_ratio": worst}


def verify(got, exp, tag):
    if not isinstance(got, dict):
        fail("%s 返回值不是字典" % tag)
    for k in ("records", "skipped", "shards", "num_total", "den_total"):
        if got.get(k) != exp[k]:
            fail("%s %s=%r 期望 %r" % (tag, k, got.get(k), exp[k]))
    if list(got.get("skip_codes") or []) != list(exp["skip_codes"]):
        fail("%s skip_codes=%r 期望 %r" % (tag, got.get("skip_codes"), exp["skip_codes"]))
    for k in ("ratio", "max_ratio", "min_ratio"):
        try:
            g = float(got.get(k))
        except (TypeError, ValueError):
            fail("%s %s 不是数值" % (tag, k))
        e = exp[k]
        if abs(g - e) > REL * max(abs(e), 1e-300):
            fail("%s %s=%r 期望 %r" % (tag, k, g, e))


def both(blob, tag):
    exp = exact(blob)
    got = core.merge(blob)
    verify(got, exp, tag + "/整块参照")
    verify(got, witness.merge(blob), tag + "/只读参照")


def main():
    # 一、功能：单条 / 均匀 / 悬殊 / 小分母 / 大量 / 含重放 / 极值比率
    for case in ("single", "uniform", "lopsided", "tiny", "many", "replay", "outlier"):
        blob, _n = cases.stream(case, 7)
        both(blob, case)
    verify(core.merge(b""),
           {"records": 0, "skipped": 0, "skip_codes": [0, 0], "shards": 0,
            "num_total": 0, "den_total": 0, "ratio": 0.0, "max_ratio": 0.0,
            "min_ratio": 0.0}, "空输入")

    # 二、不变量：到达次序打乱、编号整体重排、整段重放，五项对齐结果都不变
    rnd = random.Random(13)
    pairs = [(k, k % 8, rnd.randrange(1, 1 << 40), rnd.randrange(1, 1 << 40))
             for k in range(300)]
    blob = b"".join(cases.rec(*p) for p in pairs)
    exp = exact(blob)
    shuffled = list(pairs)
    random.Random(5).shuffle(shuffled)
    verify(core.merge(b"".join(cases.rec(*p) for p in shuffled)), exp, "到达次序打乱")
    rename = [(1000 + k, p[1], p[2], p[3]) for k, p in enumerate(shuffled)]
    verify(core.merge(b"".join(cases.rec(*p) for p in rename)), exp, "编号重排")
    replay = list(pairs) + list(pairs)
    got = core.merge(b"".join(cases.rec(*p) for p in replay))
    exp2 = dict(exp)
    exp2["skipped"] = len(pairs)
    exp2["skip_codes"] = [len(pairs), 0]
    verify(got, exp2, "整段重放")
    if got["skipped"] != len(pairs):
        fail("整段重放跳过数 %r 期望 %d" % (got.get("skipped"), len(pairs)))
    # 分片内条目换次序后，分子分母合计与比率逐位相同
    by_shard = {}
    for p in pairs:
        by_shard.setdefault(p[1], []).append(p)
    reordered = []
    for k in sorted(by_shard):
        grp = list(by_shard[k])
        random.Random(k).shuffle(grp)
        reordered.extend(grp)
    verify(core.merge(b"".join(cases.rec(*p) for p in reordered)), exp, "分片内换序")

    # 三、精度：2 的 63 次方边界的分子分母，比率与有理数参照逐位相同
    edge = [(0, 0, (1 << 63) - 1, 1), (1, 1, 1, (1 << 63) - 1),
            (2, 2, (1 << 63) - 1, (1 << 63) - 1), (3, 3, 3, 7),
            (4, 4, (1 << 62), 3), (5, 5, 7, (1 << 62))]
    both(b"".join(cases.rec(*p) for p in edge), "边界精度")
    blob, _n = cases.stream("outlier", 9)
    got = core.merge(blob)
    if abs(got["max_ratio"] - float(Fraction((1 << 63) - 1, 1))) > REL * got["max_ratio"]:
        fail("分片比率最大值 %r 与有理数参照不一致" % (got.get("max_ratio"),))

    # 四、边界与畸形：逐类唯一编号，跳过型继续 / 致命型终止，之后仍可继续
    good = cases.stream("uniform", 5)[0]
    bad = [
        (42301, cases.rec(0, 8, 1, 1)),
        (42301, cases.rec(0, 9, 1, 1)),
        (42302, cases.rec(0, 0, 5, 0)),
        (42303, b"\x00" * (19 * (MAXREC + 1))),
        (42306, b"".join(cases.rec(k, 0, (1 << 63) - 1, 1) for k in range(8193))),
    ]
    for code, blob in bad:
        try:
            core.merge(blob)
            fail("畸形记录 %d 未报错" % code)
        except ValueError as e:
            if not e.args or e.args[0] != code:
                fail("畸形记录错误码 %r 期望 %d" % (e.args[:1], code))
        except Exception as e:  # noqa: BLE001
            fail("畸形记录抛了 %r 期望 ValueError(%d)" % (type(e).__name__, code))
    skip = [
        (0, cases.rec(0, 0, 2, 4) + cases.rec(1, 1, 1, 2) + cases.rec(0, 0, 99, 1)),
        (1, cases.rec(0, 0, 2, 4) + cases.rec(1, 2, 1 << 63, 1)),
        (1, cases.rec(0, 0, 2, 4) + cases.rec(2, 3, 1, 1 << 63)),
    ]
    for slot, blob in skip:
        got = core.merge(blob)
        if got["skip_codes"][slot] != 1:
            fail("跳过型畸形 %d 的编号落错: %r" % (slot, got["skip_codes"]))
        verify(got, exact(blob), "跳过型畸形 %d" % slot)
    ok = core.merge(cases.rec(0, 0, 2, 4) + cases.rec(1, 1, 1, 2) + cases.rec(0, 0, 8, 1))
    if ok["records"] != 2 or ok["skipped"] != 1 or ok["shards"] != 2:
        fail("跳过型之后的结果不对：%r" % (ok,))
    if ok["num_total"] != 3 or ok["den_total"] != 6:
        fail("跳过型之后的合计不对：%r" % (ok,))
    for cut in (0, 1, 5, 18, 19, 38, 57, len(good) - 1, len(good)):
        both(good[:cut], "截断%d" % cut)
    both(good, "坏输入之后复算")

    # 五、资源：4 KB / 1 MB / 4 MB 三档，新增内存峰值与分片状态分配
    big, _n = cases.stream("big", 5)
    for name, limit in (("4KB", 4096), ("1MB", 1 << 20), ("4MB", 4 << 20)):
        blob = big[:limit]
        core.reset_stats()
        got, peak = peak_of(lambda: core.merge(blob))
        st = core.stats()
        if peak > MEM_MAX:
            fail("%s 单次调用新增内存峰值 %d 字节超过 %d" % (name, peak, MEM_MAX))
        if st.get("alloc", 0) != 0:
            fail("%s 分片状态被新增分配了 %d 次" % (name, st["alloc"]))
        if got["records"] + got["skipped"] != len(blob) // NREC:
            fail("%s 计入与跳过的条数之和 %r 不等于完整记录数 %d"
                 % (name, got["records"] + got["skipped"], len(blob) // NREC))
        del blob, got
    del big

    # 六、性能：与只读参照比吞吐，且规模放大 10 倍后每条耗时涨幅不超过 10%
    bulk, nrec = cases.stream("bulk", 12)
    core.merge(bulk)
    tb, tn = best_pair(lambda: witness.merge(bulk), lambda: core.merge(bulk))
    verify(core.merge(bulk), witness.merge(bulk), "性能档")
    ratio = tb / max(tn, 1e-9)
    if ratio < ACCEL:
        fail("吞吐只有只读参照的 %.2f 倍（参照 %.1f ms，当前 %.3f ms）"
             % (ratio, tb * 1e3, tn * 1e3))
    mid, _n = cases.stream("mid", 22)
    small = mid[:4096]
    large = mid[:40960]
    del mid
    for _ in range(3):
        core.merge(small)
        core.merge(large)
    (t_small, t_big), ok_drop = scale_pair(lambda: core.merge(small),
                                   lambda: core.merge(large),
                                   len(small) // NREC, len(large) // NREC, reps=11)
    if not ok_drop:
        fail("规模放大 10 倍后每条耗时从 %.2f ns 涨到 %.2f ns（超过 %.0f%%）"
             % (t_small * 1e9, t_big * 1e9, DROP * 100))

    # 七、稳定性：8 线程并发结果与单线程一致
    docs = []
    for case in ("uniform", "lopsided", "tiny", "outlier"):
        blob, _n = cases.stream(case, 31)
        docs.append((blob, exact(blob)))
    errors = []
    barrier = threading.Barrier(8)

    def work(k):
        try:
            barrier.wait()
            for r in range(2):
                blob, exp = docs[(k + r) % len(docs)]
                verify(core.merge(blob), exp, "并发%d" % k)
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
    for blob, exp in docs:
        verify(core.merge(blob), exp, "并发后复算")

    # 八、工具链
    import bench
    bench.main()
    print("OK recflow")
    sys.exit(0)


if __name__ == "__main__":
    main()
