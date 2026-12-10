
import time

import cases
import core


def main():
    for case in ("single", "uniform", "lopsided", "tiny", "replay", "outlier"):
        blob, cnt = cases.stream(case, 11)
        core.reset_stats()
        t0 = time.perf_counter()
        got = core.merge(blob)
        dt = (time.perf_counter() - t0) * 1e3
        st = core.stats()
        print("case=%s bytes=%d records=%d skipped=%d shards=%d alloc=%d ms=%.3f "
              "ratio=%.17g max=%.17g min=%.17g"
              % (case, len(blob), got["records"], got["skipped"], got["shards"],
                 st["alloc"], dt, got["ratio"], got["max_ratio"], got["min_ratio"]))
    blob, cnt = cases.stream("bulk", 12)
    best = 0.0
    for _ in range(3):
        t0 = time.perf_counter()
        core.merge(blob)
        dt = time.perf_counter() - t0
        rate = cnt / dt if dt > 0 else 0.0
        if rate > best:
            best = rate
    print("bulk bytes=%d records=%d records_per_s=%.0f" % (len(blob), cnt, best))
    print("done")


if __name__ == "__main__":
    main()
