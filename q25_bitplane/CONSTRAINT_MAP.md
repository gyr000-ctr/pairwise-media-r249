# 约束核对表：q25_bitplane

每条约束都必须能追到代码位置、对应测试与一次运行输出；缺任一项即视为该约束未完成。
**改动检查脚本或测试即视为对应约束未完成（改检查脚本 = 约束未完成）。**

验收命令：`cd q25_bitplane && cargo test --release --offline -q`
全档通过时 `test result: ok. 12 passed; 0 failed`。

| # | 约束 | 代码位置 | 对应测试 | 运行输出（命令 + 原始行） |
|---|---|---|---|---|
| C1 | 取值个数 0/1/对齐与未对齐、全零全满与单比特形态都与现状实现逐项一致 | `scan` src/lib.rs:284；`fold` :323；`kernel` :348；`kernel_avx2` :410；`kernel_avx512` :485 | `empty_and_single` tests/spec.rs:63；`counts_cover_all` :89；`bit_patterns` :100；`planes_agree_with_and_or` :132 | `test empty_and_single ... ok` / `test counts_cover_all ... ok` / `test bit_patterns ... ok` / `test planes_agree_with_and_or ... ok` |
| C2 | 同一份块上比现状实现快 20 倍以上 | `acc_dispatch` src/lib.rs:358（运行时挑 AVX-512/AVX2/标量内核） | `speedup_over_baseline` tests/spec.rs:242 | `bitplane ratio=180.01x`（`cargo run --release --offline --bin bench`）；`test speedup_over_baseline ... ok` |
| C3 | 单次调用堆分配次数为 0、分配峰值 0 字节，且不随块增大 | `scan` :284 全程栈上累加、无 `Vec`/暂存；`kernel*` 均为逐值/向量寄存器累加 | `zero_heap_allocation` :226；`size_matrix` :279 | `allocs=0 peak=0`（4 KB/1 MB/4 MB 三档，见 `size_matrix` 打印：`4KB ... allocs=0 peak=0` / `1MB ...` / `4MB ...`） |
| C4 | 极大尺度与次正规尺度下加权合计与 128 位整型参照相对误差 ≤1e-12 | `scan` :284 先用 u64 整型求和，末尾单次 `(sum as f64) * scale`（相对误差只来自一次乘法舍入） | `precision_on_pathological_scales` :199 | `test precision_on_pathological_scales ... ok` |
| C5 | 头部不足 / 取值个数超限 / 块长不符 / 标志非零 / 保留非零 / 载荷不足 / 填充槽位非零各返回唯一错误码，不 panic | `parse_header` src/lib.rs:140（42401–42406 逐条）；`header` :122（42407 填充校验） | `error_codes_are_fixed_numbers` :154（含“坏块之后同一入口仍可用”） | `test error_codes_are_fixed_numbers ... ok` |
| C6 | 尾部多余字节按跳过型忽略并计数，反复交错重放结果一致 | `scan` :284 的 `skipped` 计算与仅遍历 `count` 个取值 | `tail_bytes_ignored_and_replay` :307 | `test tail_bytes_ignored_and_replay ... ok` |
| C7 | 只读参照的参照块与期望值表逐项命中；8 线程并发无数据竞争且与单线程一致 | `scan` 无共享可变状态（CPU 档位只缓存一次于原子变量）；`feature` src/lib.rs:384 | `golden_reference_matches` :390；`concurrent_matches_single` :336 | `test golden_reference_matches ... ok` / `test concurrent_matches_single ... ok` |

## 实现要点

- **单遍统计，零展开/零回拼**：直接对载荷逐值累加 16 条位平面计数器与与/或/异或，
  不再像 `baseline` 那样建平面表再回拼；这是 20 倍以上加速的来源。
- **三层内核，运行时挑选一次**：`avx512`（`vptestmw` + `vpmaddwd`，32 值/轮）、
  `avx2`（`vpmaddwd`，16 值/轮）、标量回退。均用未对齐加载直接读取原始载荷字节，
  载荷起点对齐与否不影响走哪条路径。
- **合计精度**：所有取值先按 u64 精确求和，最后只做一次 f64 乘法；AVX 内核内部用
  64 位通道累加，避免 32 位通道在极值（全 65535）时溢出。因此与 128 位整型参照
  只在末端乘法的舍入上有差。
- **零堆分配**：所有计数器都在寄存器/栈上；`scan` 不申请任何堆内存。

## 约定

- 只允许使用标准库，不引入第三方 crate，离线构建。
- 验收命令：`cd q25_bitplane && cargo test --release --offline -q`。
- 指标只认测试与 `bench` 打印的原始输出，不接受口头结论。
