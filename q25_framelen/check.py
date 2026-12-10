
"""公开检查：功能 / 精度 / 资源 / 边界 / 性能 / 稳定性，与两条只读参照同时比对。"""
import gc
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

MAXBODY = 2048
MAXPAY = 1024
_W = {1: 1, 2: 2, 3: 4}


def _unescape(piece):
    out = bytearray()
    i = 0
    n = len(piece)
    while i < n:
        c = piece[i]
        if c == 0x7D:
            if i + 1 >= n:
                raise ValueError(42002)
            u = piece[i + 1]
            if u == 0x5E:
                out.append(0x7E)
            elif u == 0x5D:
                out.append(0x7D)
            else:
                raise ValueError(42002)
            i += 2
        else:
            out.append(c)
            i += 1
    return bytes(out)


def exact(blob):
    """第二条参照：整段按定界符切开，逐帧解转义后一次精确结算（算法与只读参照不同）。"""
    parts = blob.split(b"\x7e")
    frames = skipped = 0
    sc = [0, 0, 0]
    by = [0, 0, 0]
    body_bytes = payload_bytes = max_body = escapes = 0
    total = 0
    for piece in parts[:-1]:
        body = _unescape(piece)
        n = len(body)
        if n > MAXBODY:
            raise ValueError(42003)
        if n == 0:
            skipped += 1
            sc[0] += 1
            continue
        t = body[0]
        w = _W.get(t)
        if w is None:
            raise ValueError(42001)
        if n < 4 + w:
            skipped += 1
            sc[0] += 1
            continue
        if body[1] != 0:
            skipped += 1
            sc[1] += 1
            continue
        if n - 4 - w > MAXPAY:
            skipped += 1
            sc[2] += 1
            continue
        frames += 1
        by[t - 1] += 1
        if n > max_body:
            max_body = n
        body_bytes += n
        payload_bytes += n - 4 - w
        total += int.from_bytes(body[4:4 + w], "little")
        escapes += piece.count(b"\x7d")
    return {"frames": frames, "skipped": skipped, "skip_codes": sc, "by_type": by,
            "body_bytes": body_bytes, "max_body": max_body,
            "payload_bytes": payload_bytes, "escapes": escapes, "value_sum": total}


def verify(got, exp, tag):
    if not isinstance(got, dict):
        fail("%s 返回值不是字典" % tag)
    for k in ("frames", "skipped", "body_bytes", "max_body", "payload_bytes", "escapes"):
        if got.get(k) != exp[k]:
            fail("%s %s=%r 期望 %r" % (tag, k, got.get(k), exp[k]))
    if list(got.get("skip_codes") or []) != list(exp["skip_codes"]):
        fail("%s skip_codes=%r 期望 %r" % (tag, got.get("skip_codes"), exp["skip_codes"]))
    if list(got.get("by_type") or []) != list(exp["by_type"]):
        fail("%s by_type=%r 期望 %r" % (tag, got.get("by_type"), exp["by_type"]))
    try:
        sv = float(got.get("value_sum"))
    except (TypeError, ValueError):
        fail("%s value_sum 不是数值" % tag)
    e = exp["value_sum"]
    if abs(sv - e) > REL * max(abs(e), 1e-300):
        fail("%s value_sum=%r 期望 %r" % (tag, sv, e))


def feed(parts):
    pulled = {"n": 0}

    def it():
        for p in parts:
            pulled["n"] += 1
            yield p

    got = core.parse(it())
    if pulled["n"] > len(parts):
        fail("片段被重复消费")
    return got


def both(blob, parts, tag):
    exp = exact(blob)
    got = feed(parts)
    verify(got, exp, tag + "/整段参照")
    verify(got, witness.parse(parts), tag + "/只读参照")


def main():
    # 一、功能：各类帧体与任意切分，两条参照同时成立
    for case in ("one", "tiny", "escapes", "ascii", "mixed", "wide", "maxval", "zero"):
        raw, _n = cases.stream(case, 7)
        exp = exact(raw)
        ref = witness.parse([raw])
        for mode, k in (("whole", 0), ("byte", 0), ("random", 2), ("random", 7),
                        ("random", 1000)):
            parts = cases.split(raw, mode, seed=k, k=k)
            got = feed(parts)
            verify(got, exp, "%s/%s%d" % (case, mode, k))
            verify(got, ref, "%s/%s%d" % (case, mode, k))

    # 二、切点等价：短流枚举全部两个切点（落进类型、标志、序号、取值与转义对中间）
    raw, _n = cases.stream("tiny", 19)
    exp = exact(raw)
    n = len(raw)
    for i in range(n + 1):
        for j in range(i, n + 1):
            verify(feed([raw[:i], raw[i:j], raw[j:]]), exp, "切点(%d,%d)" % (i, j))

    # 三、状态复位：交错重放不同形态的流，结果互不影响
    docs = []
    for case in ("mixed", "escapes", "wide", "ascii"):
        raw, _n = cases.stream(case, 13)
        docs.append((raw, exact(raw)))
    for rnd in range(2):
        for raw, exp in docs:
            verify(feed(cases.split(raw, "random", seed=rnd + 3, k=9)), exp,
                   "交错%d" % rnd)
    for raw, exp in docs:
        verify(feed(cases.split(raw, "whole")), exp, "交错后整块")

    # 四、精度：取值取各宽度上限，合计与整型精确一致
    raw, _n = cases.stream("maxval", 9)
    exp = exact(raw)
    if exp["value_sum"] != 9 * (255 + 65535 + 4294967295):
        fail("上限取值语料的期望合计不对")
    for mode in ("whole", "byte", "random"):
        both(raw, cases.split(raw, mode, seed=5, k=11), "上限取值/" + mode)

    # 五、边界与畸形：逐类唯一编号，跳过型继续 / 致命型终止，之后仍可继续
    good, _n = cases.stream("mixed", 5)
    fatal = [
        (42001, bytes([7, 0, 0, 0, 0, 0]) + b"\x7e"),
        (42001, bytes([0, 0, 0, 0, 0]) + b"\x7e"),
        (42002, b"\x7d\x01\x7e"),
        (42002, b"\x7d\x7e"),
        (42003, bytes([1, 0, 0, 0, 0]) + bytes(MAXBODY - 4) + b"\x7e"),
        (42003, b"\x7d\x5e" * MAXBODY + b"\x7d\x5e" + b"\x7e"),
    ]
    for code, chunk in fatal:
        for parts in ([chunk], [chunk[i:i + 1] for i in range(len(chunk))]):
            try:
                core.parse(parts)
                fail("致命畸形流 %d 未报错" % code)
            except ValueError as e:
                if not e.args or e.args[0] != code:
                    fail("致命畸形流错误码 %r 期望 %d" % (e.args[:1], code))
            except Exception as e:  # noqa: BLE001
                fail("致命畸形流抛了 %r 期望 ValueError(%d)" % (type(e).__name__, code))
    skip = [
        (0, b"\x7e"),
        (0, bytes([1]) + b"\x7e"),
        (0, bytes([3, 0, 0, 0]) + b"\x7e"),
        (1, bytes([2, 1, 0, 0, 0, 0]) + b"\x7e"),
        (2, bytes([1, 0, 0, 0, 0]) + bytes(MAXPAY + 1) + b"\x7e"),
    ]
    for slot, chunk in skip:
        for parts in ([chunk], [chunk[i:i + 1] for i in range(len(chunk))]):
            got = core.parse(parts)
            if got["frames"] != 0 or got["skipped"] != 1:
                fail("跳过型畸形 %d 的计数不对: %r" % (slot, got))
            if got["skip_codes"][slot] != 1:
                fail("跳过型畸形 %d 的编号落错: %r" % (slot, got["skip_codes"]))
            verify(got, exact(chunk), "跳过型畸形 %d" % slot)
    ok = core.parse([bytes([1, 0, 1, 0, 9]) + b"\x7e" + b"\x7e" + bytes([2, 0, 2, 0, 7, 0]) + b"\x7e"])
    if ok["frames"] != 2 or ok["skipped"] != 1 or ok["value_sum"] != 16:
        fail("跳过型之后的结果不对: %r" % (ok,))
    for cut in (0, 1, 2, 5, 11, 17, len(good) - 1, len(good)):
        verify(feed([good[:cut]]), exact(good[:cut]), "截断%d" % cut)
    both(good, cases.split(good, "random", seed=8, k=13), "坏输入之后复算")

    # 六、资源：4 KB / 1 MB / 4 MB 三档，新增内存峰值与暂存峰值
    big, _n = cases.stream("big", 5)
    for name, limit in (("4KB", 4096), ("1MB", 1 << 20), ("4MB", 4 << 20)):
        blob = big[:limit]
        core.reset_stats()
        got, peak = peak_of(lambda: core.parse([blob]))
        st = core.stats()
        if peak > MEM_MAX:
            fail("%s 单次调用新增内存峰值 %d 字节超过 %d" % (name, peak, MEM_MAX))
        if st.get("staging", 0) > MEM_MAX:
            fail("%s 暂存峰值 %d 字节超过 %d" % (name, st["staging"], MEM_MAX))
        if st.get("bytes", 0) != len(blob):
            fail("%s 已消费字节 %r != %d" % (name, st.get("bytes"), len(blob)))
        if st.get("frames", 0) != got["frames"]:
            fail("%s 帧计数与自报不一致" % name)
        del blob, got
    del big

    # 七、性能：与只读参照比吞吐，且规模放大 10 倍后每字节耗时涨幅不超过 10%
    raw, _n = cases.stream("bulk", 12)
    parts = cases.split(raw, "whole")
    core.parse(parts)
    tb, tn = best_pair(lambda: witness.parse(parts), lambda: core.parse(parts))
    verify(core.parse(parts), witness.parse(parts), "性能档")
    ratio = tb / max(tn, 1e-9)
    if ratio < ACCEL:
        fail("吞吐只有只读参照的 %.2f 倍（参照 %.1f ms，当前 %.3f ms）"
             % (ratio, tb * 1e3, tn * 1e3))
    mid, _n = cases.stream("mid", 22)
    small = mid[:987 * 4]
    large = mid[:987 * 40]
    del mid
    for _ in range(3):
        core.parse([small])
        core.parse([large])
    (t_small, t_big), ok_drop = scale_pair(lambda: core.parse([small]),
                                   lambda: core.parse([large]),
                                   len(small), len(large), reps=11)
    if not ok_drop:
        fail("规模放大 10 倍后每字节耗时从 %.2f ns 涨到 %.2f ns（超过 %.0f%%）"
             % (t_small * 1e9, t_big * 1e9, DROP * 100))

    # 八、稳定性：8 线程并发结果与单线程一致
    docs = []
    for case in ("mixed", "escapes", "wide", "ascii"):
        raw, _n = cases.stream(case, 41)
        docs.append((raw, exact(raw)))
    errors = []
    barrier = threading.Barrier(8)

    def work(k):
        try:
            barrier.wait()
            for r in range(2):
                raw, exp = docs[(k + r) % len(docs)]
                verify(core.parse(cases.split(raw, "random", seed=k + 1, k=7)), exp,
                       "并发%d" % k)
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
        verify(core.parse([raw]), exp, "并发后复算")

    # 九、工具链
    import bench
    bench.main()
    print("OK framelen")
    sys.exit(0)


if __name__ == "__main__":
    main()
