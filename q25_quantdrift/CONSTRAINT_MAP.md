# 约束核对表：q25_quantdrift

每条约束都必须能追到代码位置、对应测试与一次运行输出；缺任一项即视为该约束未完成。
**改动检查脚本或测试即视为对应约束未完成（改检查脚本 = 约束未完成）。**

实现文件：`core/core.py`（唯一交付代码；`check.py` / `cases.py` / `bench.py` / `witness.py` 均未改动）。
验收命令：`cd q25_quantdrift && python check.py`，本机 Python 3.12.16（CPython，uv 构建），
连续 3 次运行均以 `OK quantdrift`、退出码 0 结束（日志 `check_run1..3.log`）。

| # | 约束 | 代码位置 | 对应测试 | 运行输出（命令 + 原始行） |
|---|---|---|---|---|
| C1 | 四种段边界重切与段内次序重排后条数、合计、桶计数与桶峰值逐项一致 | 单遍线性扫描 `core/core.py:97-165`；位图段内去重 `core/core.py:128-139`；位型落桶 `core/core.py:161`；峰值取最小桶 `core/core.py:173-184`；精确合计 `core/core.py:146-156,168` | `check.py:239-260`（resegment 四模式 + 段内 shuffle，分别对 `exact` 与 `witness` 比对 n/total/buckets/peak/used） | `python check.py` → 末行 `OK quantdrift`（无任何 `FAIL`）。专项复跑 `/tmp/qdwork/map_evidence.py` 原始行：`mode=one/pairs/random/wide ... n=500 total=11.968970170274673 peak=15 used=4 consistent=True`（四模式逐值相同）。另 1200 个随机分段/乱序/重复语料对两份参照差分 `ALL FUZZ CHECKS PASSED` |
| C2 | 整段重放两轮时重复序号被跳过，其余五项与首轮一致 | 段内位图只认首次序号，重复走 `skip_codes[0]` `core/core.py:135-138`；重放以同段号同组两行拼接，第二段副本全部命中位图 | `check.py:261-272`（`exp3` 期望 `skipped=exp2.n`、`skip_codes=[n,0,0]`，并单独断言 `got["skipped"]==exp2["n"]`） | `python check.py` 通过。专项原始行：`exp n=110 ; replay got n=110 skipped=110 skip_codes=[110, 0, 0] (expect skipped=110 dup-code=110)`；`python bench.py` 的 replay 档：`case=replay bytes=7512 segments=6 rows=384 skipped=240 alloc=0 ...` |
| C3 | 1e150 与次正规混排、正零负零各自落桶，合计与高精度参照相对误差 ≤1e-12 | 位型精确整数折叠（`k=x*2**1074`，正规数 `(2^52\|frac)<<(E-1)`、次正规 `frac`）`core/core.py:146-156`；一次整数商舍入 `core/core.py:168`；桶号取 `(bits>>58)&63`，±0 自然落 0/32 桶 `core/core.py:161` | `check.py:274-283`（numeric/zero 双参照 `both`；断言桶 0、32 非零且对称）；容差 `check.py:163-179`（REL=1e-12） | 官方 `python check.py` 通过；bench 原始行：`case=numeric ... rows=128 skipped=0 ... used=6 peak=0 total=1.4000000000000005e+17`。专项：`numeric total core=1.4000000000000005e+17 exact=1.4000000000000005e+17 relerr=0.000e+00 used=6`；`zero buckets[0]=150 buckets[32]=150 symmetric=True`；12 段×200 行极端混排 core/exact/witness 三者合计均为 `5.0000000000000001e+150` |
| C4 | 4 KB / 1 MB / 4 MB 三档新增内存峰值 ≤4 KB，桶状态新增分配 0 次 | 64 槽定长桶表为本次调用局部 `[0]*64` `core/core.py:80`；去重位图固定 512 字节 `core/core.py:83,119`；无随规模增长的容器；`_STATS["alloc"]` 恒 0 `core/core.py:21,34-42` | `check.py:324-339`（`peak_of` 用 tracemalloc `check.py:82-88`；断言 `peak<=4096`、`stats()["alloc"]==0`、桶和==n） | 用验收同一 `check.peak_of`  helper 复跑 `/tmp/qdwork/evidence.py` 原始行：`4KB blob=4096 peak=1725 (limit 4096) alloc=0 bucket_sum=0 n=0`；`1MB blob=1048576 peak=2818 ... alloc=0 bucket_sum=87040 n=87040`；`4MB blob=4194304 peak=2937 ... alloc=0 bucket_sum=349184 n=349184`。官方 `python check.py` 资源段无 `FAIL` 并走到 `OK quantdrift`；bench 各档均打印 `alloc=0` |
| C5 | 吞吐 ≥ 只读参照的 20 倍，规模放大 10 倍每字节耗时上升 ≤10% | 单遍 O(字节) 扫描 + C 层 `struct.Struct("<IQ").iter_unpack` `core/core.py:46,126`；无 O(n²) 线性比对、无逐值 Python 浮点累加 | `check.py:341-349`（`best_pair` 交错 3 次取最小 `check.py:27-46`，ratio<20 即 FAIL）；`check.py:350-362`（fine 12 段 vs 120 段，`scale_pair` 11 次×3 重试，涨幅>10% 即 FAIL） | `/tmp/qdwork/evidence.py`（直接调用 `check.best_pair`/`check.scale_pair`）原始行：`witness_min=66.910 ms core_min=2.096 ms ratio=31.92x (gate 20)`；`small=9264 B 22.24 ns/B ; large=92640 B 22.35 ns/B ; rise=0.47% pass=True (gate 10%)`。`python bench.py` 原始行：`bulk bytes=98368 bytes_per_s=45323649`（另一次运行 48116840 / 45948233）。官方 `python check.py` 性能段通过 |
| C6 | 桶计数之和恒等于计入条数；8 线程并发结果一致 | 桶计数与 `row_count` 在同一接受分支同步自增 `core/core.py:161-162`；全部工作状态（桶表、位图、精确和、计数）均为 `drift` 调用内局部对象，模块级只有只读常量与计数器，无共享可变桶状态 | `check.py:335-337`（每档断言 `sum(bucket_counts)==n`）；`check.py:364-391`（8 线程 Barrier 齐发，各跑 2 轮 4 语料并对 `exact` verify，主线程复算） | 官方 `python check.py` → `OK quantdrift`（并发段无 `并发*` 错误、无 FAIL）。专项压测 `/tmp/qdwork/fuzz.py`：`E concurrency 16x6: thread errors=0 total FAILS=0`，收尾 `ALL FUZZ CHECKS PASSED`；资源档 `bucket_sum=n` 见 C4 原始行 |
| C7 | 畸形逐类唯一编号，跳过型继续 / 致命型终止，之后入口仍可继续 | 42201 段号回退 `core/core.py:102-103`（`seg_num < cur_seg`，首段 `cur_seg=-1`）；42202 条数>512 `core/core.py:104-105`；42203 NaN/无穷 `core/core.py:142-144` 与合计溢出 `core/core.py:167-170`；42204 段内重复 `core/core.py:135-138`；42205 序号越界（先于重复判定）`core/core.py:128-132`；42206 空段 `core/core.py:113-118`；残量 `end>length` 静默 break `core/core.py:107-110`；无跨调用状态，抛错后入口原样可用 | `check.py:285-322`（7 个致命构造逐码断言 `ValueError.args[0]`；3 个跳过构造核对 `skip_codes` 槽位并与 `exact` 全量 verify；跳过后续算 `n=2/skipped=1/total=6.0`；截断 0/1/2/7/13/末-1/末 七刀 `both`；`good` 复算） | 官方 `python check.py` 边界段通过。专项 `/tmp/qdwork/map_evidence.py` 原始行：`42201 rollback ValueError(42201) OK`、`42202 >512 ValueError(42202) OK`、`42203 nan/inf/overflow ValueError(42203) OK`；`42204 dup in-seg skip_codes=[1, 0, 0]`、`42205 seq out skip_codes=[0, 1, 0]`、`42206 empty seg skip_codes=[0, 0, 1]`；`continuation after skip: n=2 skipped=1 total=6.0`；`continuation after fatal batch: n=110 segments=6 total=-11.203126353141043`。随机畸形差分 1200 块中 core 与 `check.exact`/`witness` 的致命编码全部一致；`overflow-many codes exact=42203 core=42203 witness=42203` |

## 约定

- 只允许使用 Python 标准库；不允许引入第三方依赖。实现仅 `import struct`（`core/core.py:29`）。
- 验收命令：`cd q25_quantdrift && python check.py`（桩必须失败、参考实现必须通过）。
  - 交付前桩状态下 `core.drift` 抛 `NotImplementedError`；实现后 `python check.py` 连续 3 次输出 `OK quantdrift`、退出码 0。
  - 注：`python3 -I check.py` 因隔离模式隐含 `-P`、不把脚本目录加入 `sys.path`，无法 `import cases`（验收脚本自身依赖同目录模块）；README 规定的验收命令是不带 `-I` 的 `python check.py`。以显式 `sys.path.insert` 方式从外部导入 `core.drift` 已验证可用。
- 指标只认 `check.py` 与 `bench.py` 打印的原始输出，不接受口头结论。
- 额外差分/压测脚本位于仓库外 `/tmp/qdwork/`（`fuzz.py`、`evidence.py`、`map_evidence.py`），未改动任务目录内任何检查脚本或参照文件。

## 附：一次完整 `python bench.py` 原始输出

```
case=single bytes=16 segments=1 rows=1 skipped=0 alloc=0 ms=0.012 used=1 peak=16 total=2.5
case=tiny bytes=72 segments=3 rows=5 skipped=0 alloc=0 ms=0.013 used=4 peak=15 total=-0.5
case=full bytes=49184 segments=8 rows=4096 skipped=0 alloc=0 ms=1.277 used=4 peak=47 total=-33.454329173928251
case=sparse bytes=2320 segments=40 rows=180 skipped=0 alloc=0 ms=0.083 used=4 peak=47 total=-8.9246351478826185
case=mixed bytes=1344 segments=6 rows=110 skipped=0 alloc=0 ms=0.109 used=4 peak=47 total=-11.203126353141043
case=replay bytes=7512 segments=6 rows=384 skipped=240 alloc=0 ms=0.139 used=4 peak=15 total=-25.058270838663827
case=numeric bytes=1552 segments=4 rows=128 skipped=0 alloc=0 ms=0.051 used=6 peak=0 total=1.4000000000000005e+17
bulk bytes=98368 bytes_per_s=45323649
done
```
