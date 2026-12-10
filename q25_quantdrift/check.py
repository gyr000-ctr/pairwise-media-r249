
"""公开检查：功能 / 精度 / 资源 / 边界 / 性能 / 稳定性，与两条只读参照同时比对。"""
import gc
import math
import random
import struct
import sys
import threading
import time
import tracemalloc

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

SEQMAX = 4096
MAXROW = 512


def exact(blob):
    """第二条参照：整段顺序推进、段内用集合去重、取值列表整体精确求和。"""
    mv = memoryview(blob)
    if mv.format != "B" or mv.itemsize != 1:
        mv = mv.cast("B")
    L = len(mv)
    off = 0
    cur = -1
    segments = n = skipped = 0
    sc = [0, 0, 0]
    counts = [0] * 64
    vals = []
    while off + 4 <= L:
        seg = mv[off] | (mv[off + 1] << 8)
        cnt = mv[off + 2] | (mv[off + 3] << 8)
        if seg < cur:
            raise ValueError(42201)
        if cnt > MAXROW:
            raise ValueError(42202)
        end = off + 4 + cnt * 12
        if end > L:
            break
        cur = seg
        if cnt == 0:
            skipped += 1
            sc[2] += 1
            off = end
            continue
        segments += 1
        seen = set()
        for i in range(cnt):
            p = off + 4 + i * 12
            seq = int.from_bytes(mv[p:p + 4], "little")
            if seq >= SEQMAX:
                skipped += 1
                sc[1] += 1
                continue
            if seq in seen:
                skipped += 1
                sc[0] += 1
                continue
            seen.add(seq)
            u = int.from_bytes(mv[p + 4:p + 12], "little")
            x = struct.unpack("<d", bytes(mv[p + 4:p + 12]))[0]
            if x != x or math.isinf(x):
                raise ValueError(42203)
            n += 1
            vals.append(x)
            counts[(u >> 58) & 0x3F] += 1
        off = end
    peak = -1
    best = 0
    used = 0
    for b in range(64):
        c = counts[b]
        if c:
            used += 1
            if c > peak:
                peak = c
                best = b
    try:
        total = math.fsum(vals) if vals else 0.0
    except OverflowError:
        raise ValueError(42203)
    return {"segments": segments, "n": n, "skipped": skipped, "skip_codes": sc,
            "total": total, "bucket_counts": counts, "peak_bucket": best,
            "used": used}


def verify(got, exp, tag):
    if not isinstance(got, dict):
        fail("%s 返回值不是字典" % tag)
    for k in ("segments", "n", "skipped", "peak_bucket", "used"):
        if got.get(k) != exp[k]:
            fail("%s %s=%r 期望 %r" % (tag, k, got.get(k), exp[k]))
    if list(got.get("skip_codes") or []) != list(exp["skip_codes"]):
        fail("%s skip_codes=%r 期望 %r" % (tag, got.get("skip_codes"), exp["skip_codes"]))
    if list(got.get("bucket_counts") or []) != list(exp["bucket_counts"]):
        fail("%s bucket_counts 与参照不一致（%r）" % (tag, got.get("bucket_counts")))
    try:
        t = float(got.get("total"))
    except (TypeError, ValueError):
        fail("%s total 不是数值" % tag)
    e = exp["total"]
    if abs(t - e) > REL * max(abs(e), 1e-300):
        fail("%s total=%r 期望 %r" % (tag, t, e))


def verify_subset(got, exp, keys, tag):
    for k in keys:
        if k == "total":
            try:
                t = float(got.get("total"))
            except (TypeError, ValueError):
                fail("%s total 不是数值" % tag)
            e = exp["total"]
            if abs(t - e) > REL * max(abs(e), 1e-300):
                fail("%s total=%r 期望 %r" % (tag, t, e))
        elif k == "bucket_counts":
            if list(got.get("bucket_counts") or []) != list(exp["bucket_counts"]):
                fail("%s 桶计数与参照不一致" % tag)
        elif got.get(k) != exp[k]:
            fail("%s %s=%r 期望 %r" % (tag, k, got.get(k), exp[k]))


def both(blob, tag):
    exp = exact(blob)
    got = core.drift(blob)
    verify(got, exp, tag + "/整段参照")
    verify(got, witness.drift(blob), tag + "/只读参照")


def resegment(rows, mode, seed=7):
    """把同一批条按不同段边界重切（段号重排，条与取值不变）。"""
    rnd = random.Random(seed)
    if mode == "one":
        groups = [rows]
    elif mode == "pairs":
        groups = [rows[i:i + 2] for i in range(0, len(rows), 2)]
    elif mode == "random":
        cuts = sorted(rnd.sample(range(len(rows) + 1), min(9, len(rows))))
        groups = []
        prev = 0
        for c in cuts:
            groups.append(rows[prev:c])
            prev = c
        groups.append(rows[prev:])
    elif mode == "wide":
        groups = [rows[i:i + 97] for i in range(0, len(rows), 97)]
    else:
        raise ValueError(mode)
    return b"".join(cases.seg(k, g) for k, g in enumerate(groups))


def main():
    # 一、功能：单条 / 小段 / 满段 / 稀疏段 / 尺寸混排 / 含重放 / 全零
    for case in ("single", "tiny", "full", "sparse", "mixed", "replay", "zero"):
        raw, _n = cases.stream(case, 7)
        both(raw, case)
    verify(core.drift(b""),
           {"segments": 0, "n": 0, "skipped": 0, "skip_codes": [0, 0, 0],
            "total": 0.0, "bucket_counts": [0] * 64, "peak_bucket": 0, "used": 0},
           "空输入")

    # 二、不变量：段边界重切、段内次序重排、整段重放，分布与合计都不变
    rnd = random.Random(13)
    rows = [(i, rnd.gauss(0.0, 1.0)) for i in range(500)]
    one = cases.seg(0, rows)
    exp1 = exact(one)
    ref1 = witness.drift(one)
    for mode in ("one", "pairs", "random", "wide"):
        blob = resegment(rows, mode)
        got = core.drift(blob)
        verify_subset(got, exp1, ("n", "total", "bucket_counts", "peak_bucket", "used"),
                      "重切段/%s" % mode)
        verify_subset(got, ref1, ("n", "total", "bucket_counts", "peak_bucket", "used"),
                      "重切段/%s/只读参照" % mode)
    mixed, _n = cases.stream("mixed", 15)
    exp2 = exact(mixed)
    segs = cases._segments("mixed", 15)
    perm = []
    for k, s in enumerate(segs):
        cnt = struct.unpack_from("<H", s, 2)[0]
        grp = [struct.unpack_from("<Id", s, 4 + i * 12) for i in range(cnt)]
        random.Random(k + 1).shuffle(grp)
        perm.append(cases.seg(k, grp))
    verify(core.drift(b"".join(perm)), exp2, "段内重排")
    replay_rows = []
    for k, s in enumerate(segs):
        cnt = struct.unpack_from("<H", s, 2)[0]
        grp = [struct.unpack_from("<Id", s, 4 + i * 12) for i in range(cnt)]
        replay_rows.append(cases.seg(k, list(grp) + list(grp)))
    got = core.drift(b"".join(replay_rows))
    exp3 = dict(exp2)
    exp3["skipped"] = exp2["n"]
    exp3["skip_codes"] = [exp2["n"], 0, 0]
    verify(got, exp3, "整段重放")
    if got["skipped"] != exp2["n"]:
        fail("整段重放跳过数 %r 期望 %d" % (got.get("skipped"), exp2["n"]))

    # 三、精度：1e150 与次正规混排、正负零各自落桶
    for case in ("numeric", "zero"):
        raw, _n = cases.stream(case, 9)
        both(raw, case)
    zero_raw, _n = cases.stream("zero", 3)
    got = core.drift(zero_raw)
    if got["bucket_counts"][0] == 0 or got["bucket_counts"][32] == 0:
        fail("正零与负零没有各自落桶：%r" % (got["bucket_counts"],))
    if got["bucket_counts"][0] != got["bucket_counts"][32]:
        fail("正负零计数不对称：%r" % (got["bucket_counts"],))

    # 四、边界与畸形：逐类唯一编号，跳过型继续 / 致命型终止，之后仍可继续
    good = cases.stream("mixed", 5)[0]
    bad = [
        (42201, cases.seg(3, [(0, 1.0)]) + cases.seg(2, [(1, 2.0)])),
        (42201, cases.seg(4, [(0, 1.0)]) + cases.seg(1, [(1, 2.0)])),
        (42202, struct.pack("<HH", 0, MAXROW + 1) + b"\x00" * 64),
        (42203, cases.seg(0, [(0, float("nan"))])),
        (42203, cases.seg(0, [(0, float("inf"))])),
        (42203, cases.seg(0, [(0, float("-inf"))])),
        (42203, cases.seg(0, [(0, 1e308), (1, 1e308)])),
    ]
    for code, blob in bad:
        try:
            core.drift(blob)
            fail("畸形段 %d 未报错" % code)
        except ValueError as e:
            if not e.args or e.args[0] != code:
                fail("畸形段错误码 %r 期望 %d" % (e.args[:1], code))
        except Exception as e:  # noqa: BLE001
            fail("畸形段抛了 %r 期望 ValueError(%d)" % (type(e).__name__, code))
    skip = [
        (0, cases.seg(0, [(0, 2.0), (1, 4.0), (0, 2.0)])),
        (1, struct.pack("<HH", 0, 2) + struct.pack("<Id", SEQMAX, 1.0)
              + struct.pack("<Id", 0, 3.0)),
        (2, struct.pack("<HH", 0, 0) + cases.seg(1, [(0, 3.0)])),
    ]
    for slot, blob in skip:
        got = core.drift(blob)
        if got["skip_codes"][slot] != 1:
            fail("跳过型畸形 %d 的编号落错: %r" % (slot, got["skip_codes"]))
        verify(got, exact(blob), "跳过型畸形 %d" % slot)
    ok = core.drift(cases.seg(0, [(0, 2.0), (1, 4.0), (0, 9.0)]))
    if ok["n"] != 2 or ok["skipped"] != 1 or ok["total"] != 6.0:
        fail("跳过型之后的结果不对：%r" % (ok,))
    raw, _n = cases.stream("mixed", 11)
    for cut in (0, 1, 2, 7, 13, len(raw) - 1, len(raw)):
        both(raw[:cut], "截断%d" % cut)
    both(good, "坏输入之后复算")

    # 五、资源：4 KB / 1 MB / 4 MB 三档，新增内存峰值与桶状态分配
    big, _n = cases.stream("big", 5)
    for name, limit in (("4KB", 4096), ("1MB", 1 << 20), ("4MB", 4 << 20)):
        blob = big[:limit]
        core.reset_stats()
        got, peak = peak_of(lambda: core.drift(blob))
        st = core.stats()
        if peak > MEM_MAX:
            fail("%s 单次调用新增内存峰值 %d 字节超过 %d" % (name, peak, MEM_MAX))
        if st.get("alloc", 0) != 0:
            fail("%s 桶状态被新增分配了 %d 次" % (name, st["alloc"]))
        if sum(got["bucket_counts"]) != got["n"]:
            fail("%s 桶计数之和 %r 不等于条数 %r"
                 % (name, sum(got["bucket_counts"]), got["n"]))
        del blob, got
    del big

    # 六、性能：与只读参照比吞吐，且规模放大 10 倍后每字节耗时涨幅不超过 10%
    bulk, _n = cases.stream("bulk", 12)
    core.drift(bulk)
    tb, tn = best_pair(lambda: witness.drift(bulk), lambda: core.drift(bulk))
    verify(core.drift(bulk), witness.drift(bulk), "性能档")
    ratio = tb / max(tn, 1e-9)
    if ratio < ACCEL:
        fail("吞吐只有只读参照的 %.2f 倍（参照 %.1f ms，当前 %.3f ms）"
             % (ratio, tb * 1e3, tn * 1e3))
    segs = cases._segments("fine", 22)
    small = b"".join(segs[:12])
    large = b"".join(segs[:120])
    del segs
    for _ in range(3):
        core.drift(small)
        core.drift(large)
    (t_small, t_big), ok_drop = scale_pair(lambda: core.drift(small),
                                   lambda: core.drift(large),
                                   len(small), len(large), reps=11)
    if not ok_drop:
        fail("规模放大 10 倍后每字节耗时从 %.2f ns 涨到 %.2f ns（超过 %.0f%%）"
             % (t_small * 1e9, t_big * 1e9, DROP * 100))

    # 七、稳定性：8 线程并发结果与单线程一致
    docs = []
    for case in ("full", "sparse", "mixed", "numeric"):
        raw, _n = cases.stream(case, 31)
        docs.append((raw, exact(raw)))
    errors = []
    barrier = threading.Barrier(8)

    def work(k):
        try:
            barrier.wait()
            for r in range(2):
                raw, exp = docs[(k + r) % len(docs)]
                verify(core.drift(raw), exp, "并发%d" % k)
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
    for raw, exp in docs:
        verify(core.drift(raw), exp, "并发后复算")

    # 八、工具链
    import bench
    bench.main()
    print("OK quantdrift")
    sys.exit(0)


if __name__ == "__main__":
    main()
