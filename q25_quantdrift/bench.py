
import time

import cases
import core


def main():
    for case in ("single", "tiny", "full", "sparse", "mixed", "replay", "numeric"):
        raw, _n = cases.stream(case, 11)
        core.reset_stats()
        t0 = time.perf_counter()
        got = core.drift(raw)
        dt = (time.perf_counter() - t0) * 1e3
        st = core.stats()
        print("case=%s bytes=%d segments=%d rows=%d skipped=%d alloc=%d ms=%.3f "
              "used=%d peak=%d total=%.17g"
              % (case, len(raw), got["segments"], got["n"], got["skipped"],
                 st["alloc"], dt, got["used"], got["peak_bucket"], got["total"]))
    raw, _n = cases.stream("bulk", 12)
    best = 0.0
    for _ in range(3):
        t0 = time.perf_counter()
        core.drift(raw)
        dt = time.perf_counter() - t0
        rate = len(raw) / dt if dt > 0 else 0.0
        if rate > best:
            best = rate
    print("bulk bytes=%d bytes_per_s=%.0f" % (len(raw), best))
    print("done")


if __name__ == "__main__":
    main()
