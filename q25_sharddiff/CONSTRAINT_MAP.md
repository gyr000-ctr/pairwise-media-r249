# 约束核对表：q25_sharddiff

每条约束都必须能追到代码位置、对应测试与一次运行输出；缺任一项即视为该约束未完成。
**改动检查脚本或测试即视为对应约束未完成（改检查脚本 = 约束未完成）。**

实现仅改 `core/core.py`（入口签名、错误码约定、`stats/reset_stats` 保持不变），未改 `check.py`、`bench.py`、`cases.py`、`witness.py`。

| # | 约束 | 代码位置 | 对应测试 | 运行输出（命令 + 原始行） |
|---|---|---|---|---|
| C1 | 五种分片粒度重切与分片顺序打乱后，个数、合计、均值与单增量上界逐项一致 | `core/core.py:115`（逐项 `base + d*scale` 双精度取值）、`core/core.py:118`（全局 `math.fsum` 一次正确舍入求和，与粒度/次序无关） | `check.py` 第二节「重切 one/pairs/pervalue/random/wide」「打乱顺序」对 `exact` 与 `witness` 双比对 | `cd q25_sharddiff && python check.py` → `OK sharddiff`；独立探针 20 次随机重切+打乱：`regroup+shuffle bit-identical totals over 20 trials: OK` |
| C2 | 整段重放两轮时重复编号被跳过，其余四项与首轮一致 | `core/core.py:92-94`（盖戳命中即 `skipped += 1` 并 `continue`，不触碰增量内容） | `check.py` 第二节「整段重放」（`skipped == len(base_sh)`，其余四项对 `exact` 一致） | `python check.py` → `OK sharddiff`；功能档 `replay` 与 `both(...)` 双参照通过 |
| C3 | 1e16 基准近抵消、1e150 尺度悬殊与次正规增量同高精度参照相对误差 ≤1e-12 | `core/core.py:99-115`（逐值舍入后送入 fsum，小增量不被大基准吃掉）、`core/core.py:107-113`（`d*scale` 绝对值上界） | `check.py` 第三节 `cancel/huge/subnormal` 与「近抵消」断言（total=64、dmax=1e16） | `python check.py` → `OK sharddiff`；独立探针：`worst relative error vs both references across corpus: 2.214e-16`；`1e16 near-cancel all granularities: total=200 exact, dmax=1e16`；次正规 `core 1.04e-322` 与 `witness 1.04e-322` 位级相同 |
| C4 | 4 KB / 1 MB / 4 MB 三档新增内存峰值 ≤4 KB，工作缓冲新增分配 0 次 | `core/core.py:35-37`（模块级固定 `array('i')` 2048 项盖戳表 + 盖戳迭代器，不随规模分配）、`core/core.py:75-115`（生成器流式产出，无取值数组） | `check.py` 第五节 `peak_of` 三档峰值与 `stats()["alloc"]==0` | `python check.py` → `OK sharddiff`；独立 tracemalloc 探针：`4KB peak=1408 bytes alloc=0`、`1MB peak=1892 bytes alloc=0`、`4MB peak=1924 bytes alloc=0`；`bench.py` 各档 `alloc=0` |
| C5 | 吞吐 ≥ 只读参照的 20 倍，规模放大 10 倍每增量耗时上升 ≤10% | 全热路径在 `core/core.py:75-123`（局部别名 + 零拷贝 `memoryview.cast` + 单次 fsum） | `check.py` 第六节 `best_pair`（20 倍）与 `scale_pair`（10 倍档 ≤10%） | `python check.py` → `OK sharddiff`；`bench.py` → `bulk ... values_per_s=17181262`（参照约 2.81e3 ns/值 ⇒ 约 48 倍）；独立探针 `small 58.82 ns/val | big 59.18 ns/val | growth 0.61% (limit 10%)` |
| C6 | 空分片与空输入给出全零结果；8 线程并发结果一致 | `core/core.py:66`（每调用唯一 `stamp`，盖戳表按调用隔离）、`core/core.py:125`（`n==0` 时 mean=0.0） | `check.py` 第一节「空输入」与第七节 8 线程 Barrier 并发对 `exact` 比对 | `python check.py` → `OK sharddiff`；独立探针 `empty input: {'n':0,...'total':0.0,'mean':0.0,'delta_max':0.0}`、`concurrency errors: []` |
| C7 | 畸形逐类唯一编号，跳过型继续 / 致命型终止，之后入口仍可继续 | `core/core.py:62-63`(42102)、`80-82`(42101)、`83-87`(42103)、`88-90`(42104)、`91-94`(42107 跳过型)、`103-105`(42105)、`118-123`(42106)；判定顺序 42101→42103→42104→42107→42105→42106 | `check.py` 第四节 13 组畸形逐码断言、`dup` 跳过型、`both(good, "坏输入之后复算")` | `python check.py` → `OK sharddiff`；独立优先级探针全部 `OK ... -> (码,)`，`duplicate with NaN blob skipped (no 42105): True`，`recover after fatal: True` |

## 约定

- 只允许使用 Python 标准库；不允许引入第三方依赖。（实现仅 `array`、`math`、`itertools.count`）
- 验收命令：`cd q25_sharddiff && python check.py`（桩必须失败、参考实现必须通过）。
- 指标只认 `check.py` 与 `bench.py` 打印的原始输出，不接受口头结论。
