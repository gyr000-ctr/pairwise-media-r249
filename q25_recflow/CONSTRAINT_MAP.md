# 约束核对表：q25_recflow

每条约束都必须能追到代码位置、对应测试与一次运行输出；缺任一项即视为该约束未完成。
**改动检查脚本或测试即视为对应约束未完成（改检查脚本 = 约束未完成）。**

| # | 约束 | 代码位置 | 对应测试 | 运行输出（命令 + 原始行） |
|---|---|---|---|---|
| C1 | 到达次序打乱、编号整体重排与分片内换序后计入条数、分子分母合计与三个比率逐位一致 | `core/core.py:79-116`（`merge` 主循环整数精确累加，`Fraction` 一次舍入） | `check.py` 第二节「到达次序打乱 / 编号重排 / 分片内换序」 | `python check.py` → `OK recflow`（该节任一不一致即 FAIL 退出） |
| C2 | 整段重放两轮时重复编号被跳过，其余五项与首轮一致 | `core/core.py:88-91`（`_SEEN[rid] == epoch` 判重，`sc0` 计数） | `check.py` 第二节「整段重放」 | `python check.py` → `OK recflow`；`python bench.py` → `case=replay bytes=2090 records=100 skipped=10 shards=8 alloc=0` |
| C3 | 2 的 63 次方边界附近的分子分母与有理数参照相对误差 ≤1e-12 | `core/core.py:107,116`（`float(Fraction(...))` 与参照同式） | `check.py` 第三节「边界精度」+ outlier 最大值断言 | `python check.py` → `OK recflow`；`python bench.py` → `case=outlier ... ratio=1 max=9.2233720368547758e+18 min=1.0842021724855044e-19` |
| C4 | 4 KB / 1 MB / 4 MB 三档新增内存峰值 ≤4 KB，分片状态新增分配 0 次 | `core/core.py:34-36`（`_SEEN/_SNUM/_SDEN` 导入期一次性分配，调用期就地复用）；`core/core.py:79`（`iter_unpack` 流式逐条解包，无批量物化） | `check.py` 第五节三档 `peak_of` + `stats()["alloc"]` | 实测脚本（`tracemalloc` 同 `check.py:peak_of`）：`C4 4KB peak=1732 alloc=0`、`C4 1MB peak=1816 alloc=0`、`C4 4MB peak=1688 alloc=0` |
| C5 | 吞吐 ≥ 只读参照的 20 倍，规模放大 10 倍每条耗时上升 ≤10% | `core/core.py:79-100`（`Struct.iter_unpack` C 级解包 + 纪元查重表 O(1) 判重） | `check.py` 第六节 `best_pair` 与 `scale_pair` | 实测：`C5 witness=19.113 ms core=0.154 ms accel=123.7x (18665 ns/rec -> 151 ns/rec)`；`C5 scale small=140.79 ns/rec large=133.54 ns/rec rise=-5.2%`；`python bench.py` → `bulk bytes=19456 records=1024 records_per_s=7484234` |
| C6 | 空输入给出全零结果；8 线程并发结果一致 | `core/core.py:37,64`（`_LOCK` 串行化常驻状态访问；空流时循环体不执行，落全零字典） | `check.py` 第一节「空输入」与第七节 8 线程 `Barrier` 并发 | `python check.py` → `OK recflow`（并发断言失败会打印 `并发不一致` 并退出） |
| C7 | 畸形逐类唯一编号，跳过型继续 / 致命型终止，之后入口仍可继续 | `core/core.py:60`（42303）、`81`（42301）、`83`（42302）、`85-86`（42305 跳过）、`89-90`（42304 跳过）、`98`（42306）；纪元机制使致命退出不污染后续调用 | `check.py` 第四节六类畸形错误码断言 + 「坏输入之后复算」 | `python check.py` → `OK recflow`（错误码不符即 FAIL 退出） |

## 约定

- 只允许使用 Python 标准库；不允许引入第三方依赖。
- 验收命令：`cd q25_recflow && python check.py`（桩必须失败、参考实现必须通过）。
- 指标只认 `check.py` 与 `bench.py` 打印的原始输出，不接受口头结论。
