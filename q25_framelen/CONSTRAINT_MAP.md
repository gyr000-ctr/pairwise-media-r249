# 约束核对表：q25_framelen

每条约束都必须能追到代码位置、对应测试与一次运行输出；缺任一项即视为该约束未完成。
**改动检查脚本或测试即视为对应约束未完成（改检查脚本 = 约束未完成）。**

实现文件：`core/core.py`（唯一交付代码；`check.py` / `cases.py` / `bench.py` / `witness.py` 均未改动，
`git diff --stat` 仅 `q25_framelen/core/core.py` 一个文件）。
验收命令：`cd q25_framelen && python check.py`，本机 Python 3.12.16（CPython），Linux/WSL2。
交付后官方验收连续 6 次运行（首次 + 连续 5 次复跑）均以 `OK framelen`、退出码 0 结束，日志
`/tmp/fl_work/check_run.log`、`/tmp/fl_work/check_rep1..5.log`，无任何 `FAIL`/`Traceback`。
专项证据脚本 `/tmp/fl_work/map_evidence.py`（用 `check.py` 自己的 `peak_of`/`best_pair`/`scale_pair`
helper）原始输出见下表与 `/tmp/fl_work/map_evidence.out`；另有 400 条随机合法流 × 8 切分策略
（3200 次切分运行）与 escapes 语料 66795 个两切点枚举的三方差分，全部一致（`/tmp/fl_work/fuzz_valid.py`）。

| # | 约束 | 代码位置 | 对应测试 | 运行输出（命令 + 原始行） |
|---|---|---|---|---|
| C1 | 定界帧、转义密集帧、宽载荷帧、宽度上限取值与空流在整块/逐字节/随机千组切分下逐项一致；各类帧体与任意切分结果与两份只读参照逐位相同 | C 层 `bytes.find` 定位定界段 `core/core.py:124-141`；跨片段 carry 拼接 `core/core.py:118-122,147-150`；无转义快速结算 `_settle_plain` `core/core.py:198-226`；含转义严格扫描 `_settle_escaped` `core/core.py:228-289`；结果九项字典 `snapshot` `core/core.py:158-170` | `check.py:202-213`（8 语料 × whole/byte/random2/7/1000，分别对 `exact(raw)` 与 `witness.parse([raw])` 做 `verify`）；第二条参照 `exact` `check.py:116-159`；比对器 `verify` `check.py:162-178` | `python check.py` → 末行 `OK framelen`（功能段无 FAIL）。专项 `/tmp/fl_work/map_evidence.py` 原始行（seed=7，与 check 同种子）：`C1 case=one bytes=12 modes=5 parity_exact=OK parity_witness=OK frames=1 by_type=[0,1,0] body_bytes=11 max_body=11 payload=5 esc=0 sum=1234`；`C1 case=escapes bytes=364 ... frames=12 by_type=[4,4,4] body_bytes=214 max_body=25 payload=138 esc=138 sum=594`；`C1 case=wide bytes=6363 ... frames=6 by_type=[0,0,6] body_bytes=6189 max_body=1032 payload=6141 esc=168 sum=6291456`；`C1 case=maxval ... sum=38655297765`；`C1 case=zero ... frames=30 sum=0`；8 行全部 `parity_exact=OK parity_witness=OK`。额外差分：`valid-framing fuzz OK: streams=400 frames=4814 split-runs=3200 fails=0` |
| C2 | 短流枚举全部两个切点（落进类型、标志、序号、取值与转义对中间）结果一致 | 切点任意时先把未闭合段尾部留 `carry`，下一片 `carry + data` 后再按定界符切完整段 `core/core.py:115-150`；转义对跨片由同一段扫描统一处理 `core/core.py:234-253` | `check.py:215-221`（`cases.stream("tiny",19)`，`i in 0..n`、`j in i..n` 全枚举，三片 `[raw[:i],raw[i:j],raw[j:]]` 对 `exact` verify） | 官方 `python check.py` 切点段通过（走到 `OK framelen`）。专项原始行：`C2 tiny seed=19 raw_bytes=25 cut_pairs=351 all_three_fragment_results=OK frames=3 skipped=0 sum=70307`（351 = 26×27/2，与 check 枚举同一语料）。更强压测：`all pair cuts on escapes seed3: pairs=66795 OK (raw=364)`；另对 tiny 种子 0..79 全两切点枚举 `exhaustive cuts done, fails= 0` |
| C3 | 三类跳过编号各自计数正确，跳过之后入账帧数与合计不变；尾部残量静默丢弃 | 空/过短→`skip_codes[0]`(42004) `core/core.py:204-207,274-277`；标志非零→`[1]`(42005) `core/core.py:211-214,278-281`；载荷>1024→`[2]`(42006) `core/core.py:215-218,282-286`；计数入口 `_skip` `core/core.py:182-184`；尾段只入 `carry`、流结束不结算即丢弃 `core/core.py:143-150,172-175` | `check.py:263-280`（5 个跳过构造整块+逐字节，核对 `frames/skipped/skip_codes[slot]` 并 `verify(got, exact(chunk))`；跳过后续算 `frames==2 skipped==1 value_sum==16`）；截断 8 刀 `check.py:281-282`；坏输入后复算 `check.py:283` | 官方 `python check.py` 边界段通过。专项原始行：`C3 skip code=42004 slot=0 chunk=7e skip_codes=[1, 0, 0] exact=OK`；`C3 skip code=42004 slot=0 chunk=017e skip_codes=[1, 0, 0] exact=OK`；`C3 skip code=42004 slot=0 chunk=030000007e skip_codes=[1, 0, 0] exact=OK`；`C3 skip code=42005 slot=1 chunk=0201000000007e skip_codes=[0, 1, 0] exact=OK`；`C3 skip code=42006 slot=2 chunk=0100000000... skip_codes=[0, 0, 1] exact=OK`；`C3 after-skip continuation stream: frames=2 skipped=1 skip_codes=[1, 0, 0] sum=16 (expect 2/1/[1,0,0]/16)`；`C3 truncation cuts=(0, 1, 2, 5, 11, 17, 1720, 1721) vs exact(good[:cut]) all OK` |
| C4 | 4 KB / 1 MB / 4 MB 三档新增内存峰值与暂存峰值 ≤4 KB，缓冲零新增分配并跨调用复用 | 无随输入规模增长的帧缓冲：当前帧只保留标量结算状态（`Parser.__slots__` `core/core.py:67-83`），扫描用 `find` 不落整段列表；唯一暂存是单个定界段切片与跨片 `carry`，长度受单帧线上长度约束（语料峰值 990 B）；`staging_peak` 高水位 `core/core.py:129-131,143-146`；统计回写 `core/core.py:305-307`，`reset_stats/stats` `core/core.py:53-61`；同一实例跨片段复用 `carry`/状态 `feed` `core/core.py:115-150` | `check.py:285-301`（`peak_of` tracemalloc `check.py:80-86`；`MEM_MAX=4096` `check.py:15`；断言 `peak<=4096`、`stats()["staging"]<=4096`、`bytes==len(blob)`、`frames==got["frames"]`） | 用验收同一 `chk.peak_of(lambda: core.parse([blob]))` 复跑的原始行：`C4 tier=4KB blob= 4096 tracemalloc_peak=2572 staging_peak=988 stats_bytes= 4096 frames=4/4 limit=4096 PASS=True`；`C4 tier=1MB blob=1048576 tracemalloc_peak=2735 staging_peak=990 stats_bytes=1048576 frames=1062/1062 PASS=True`；`C4 tier=4MB blob=4146864 tracemalloc_peak=2736 staging_peak=990 stats_bytes=4146864 frames=4200/4200 PASS=True`。官方 `python check.py` 资源段无 `FAIL` 并走到 `OK framelen`；`python bench.py` 各档 `staging` 最大 `wide ... staging=1060`，均 ≤4096 |
| C5 | 吞吐 ≥ 只读参照的 20 倍，规模放大 10 倍每字节耗时涨幅 ≤10% | 单遍 O(n)：定界扫描与“是否含转义”均为 C 层 `bytes.find`/`in` `core/core.py:124-129`；占语料绝大多数的无转义帧走 `_settle_plain` 常数次操作、零逐字节 Python 循环、零 `bytearray`/每帧字典 `core/core.py:198-226`；含转义才进入标量单遍扫描 `core/core.py:228-289`；无 O(n²) 结构 | `check.py:303-312`（`best_pair` 交错 3 次各取最小 `check.py:25-44`，`ACCEL=20.0` `check.py:16`，ratio<20 即 FAIL）；`check.py:313-325`（mid 前 987×4 与 987×40 字节，`scale_pair` reps=11、最多 3 次重试，`DROP=0.10` `check.py:17`） | 直接调用 `check.best_pair`/`check.scale_pair` 的专项原始行：`C5 bulk bytes=39492 witness_min=1.1963ms core_min=0.0204ms ratio=58.76x gate=20 PASS=True`（另几次复跑 62.9x / 70.7x）；`C5 scale small=3948B 0.570 ns/B ; large=39480B 0.360 ns/B ; rise=-36.84% gate=10% PASS=True`。`python bench.py` 原始行：`bulk bytes=39492 frames=40 bytes_per_s=2704932478`（复跑 `2587950267`，即约 2.6–2.7 GB/s）。官方 `python check.py` 性能段 6 次运行全部通过（20× 判定无重试） |
| C6 | 取值之和与整型高精度参照逐值相等（容差 1e-12）；8 线程并发结果一致 | 取值按小端宽度直接拼成任意精度整数并在接受分支精确累加 `core/core.py:218-225`（无转义）与 `core/core.py:258-262,290`（转义段）、`_accept` `core/core.py:187-195`；`value_sum` 为 Python int 返回；每次 `parse` 新建 `Parser` 局部状态 `core/core.py:301-303`，模块级只有只读常量与 `_STATS` 计数器，线程间无共享解析状态 | `check.py:235-241`（maxval 断言 `exp["value_sum"]==9*(255+65535+4294967295)` 并 `both` 三切分）；容差比对 `check.py:172-178`（`REL=1e-12`）；并发 `check.py:327-355`（8 线程 Barrier，各 2 轮 4 语料随机切分对 `exact` verify，主线程收尾复算） | 专项原始行：`C6 maxval sum core=38655297765 exact_int=38655297765 expected_const=38655297765 relerr_vs_float_ref=0.00e+00 tol=1e-12 OK`；`C6 concurrency threads=8 rounds=2 docs=4 errors=0 post_join_recompute=OK`。官方 `python check.py` 精度段与第八节并发段通过（无 `并发*` 错误、无 FAIL），末尾 `OK framelen` |
| C7 | 畸形逐类唯一编号；类型/非法转义/超 2048 三类致命终止整条流，过短/标志非零/载荷超 1024 三类跳过计数后继续；坏帧之后同一入口仍可继续 | 错误码常量 `core/core.py:41-46`；42001 类型不在 {1,2,3} `core/core.py:208-209,278`；42002 非法伙伴 `core/core.py:247-249` 与段尾悬垂 0x7d（`7d 7e`）`core/core.py:270-271`；42003 解码长度 >2048（扫描途中即判）`core/core.py:201-202,267-268`；三类跳过编号见 C3；致命异常直接穿出 `parse`（无结果返回），跳过只计数并继续 while 循环；`parse` 无跨调用可变状态，抛错后再次调用即为全新实例 `core/core.py:291-308`；另提供可反复 `feed` 的 `Parser` 实例 `core/core.py:64-180` | `check.py:243-262`（6 个致命构造，各做整块与逐字节两种 parts，断言 `ValueError.args[0]` 唯一编码、且不得抛其他异常）；`check.py:263-280`（5 个跳过构造 + 跳过后入账）；`check.py:281-283`（截断与坏输入后复算） | 官方 `python check.py` 第五节通过。专项原始行（每个致命构造均跑 whole+bytewise）：`C7 fatal code=42001 chunk=0700000000007e ... -> ValueError(42001) terminates=OK`；`C7 fatal code=42001 chunk=00000000007e ... -> ValueError(42001) OK`；`C7 fatal code=42002 chunk=7d017e -> ValueError(42002) OK`；`C7 fatal code=42002 chunk=7d7e -> ValueError(42002) OK`；`C7 fatal code=42003 chunk=0100000000... -> ValueError(42003) OK`；`C7 fatal code=42003 chunk=7d5e7d5e...(2049 对) -> ValueError(42003) OK`；跳过五行见 C3；`C7 entry reuse after fatal: core.parse(good one) frames=1 sum=1234 OK`。随机畸形差分中 core 与 `check.exact`/`witness` 的编码在所有定界终止样本上一致；边界补充：解码体恰 2048 → `skip_codes=[0,0,1]`（载荷 2043>1024，非致命），2049 → `ValueError(42003)`；载荷恰 1024 入账 `frames=1 payload_bytes=1024 max_body=1029`，1025 → `skip_codes=[0,0,1]` |

## 约定

- 只允许使用 Python 标准库；不允许引入第三方依赖。实现零 import（仅用内置 `bytes`/`bytearray`/异常与模块内常量），
  并发安全由“每次 `parse` 一个局部 `Parser`”保证，`threading` 只出现在验收/证据脚本中。
- 验收命令：`cd q25_framelen && python check.py`（桩必须失败、参考实现必须通过）。
  - 交付前桩状态下 `core.parse` 抛 `NotImplementedError`（首次运行在 `check.py:211` 处复现）；
    实现后 `python check.py` 连续 6 次输出 `OK framelen`、退出码 0。
  - 注：`python3 -I check.py` 因隔离模式隐含 `-P`、不把脚本目录加入 `sys.path`，会在 `import cases` 处
    `ModuleNotFoundError`（验收脚本依赖同目录模块）；README 规定的验收命令是不带 `-I` 的 `python check.py`。
- 指标只认 `check.py` 与 `bench.py` 打印的原始输出，不接受口头结论。
- 额外差分/压测/证据脚本位于仓库外 `/tmp/fl_work/`（`cand.py`、`verify_real.py`、`fuzz_valid.py`、
  `map_evidence.py` 及各 `.out`/`.log`），未改动任务目录内任何检查脚本、语料或只读参照。
- 公共 API：`core.parse(chunks)`（chunks 为字节片段可迭代对象，亦接受单个 bytes/bytearray/memoryview）、
  `core.Parser`（`feed`/`feed_many`/`snapshot`/`finish`/`reset`/`parse`，同一实例可反复推进同一流）、
  `core.reset_stats()`、`core.stats()`，返回字典键与 `check.py`/`witness` 约定完全一致。

## 附：一次完整 `python bench.py` 原始输出（seed=11 语料）

```
case=one bytes=12 frames=1 skipped=0 staging=11 ms=0.010 esc=0 sum=1234
case=tiny bytes=25 frames=3 skipped=0 staging=10 ms=0.008 esc=0 sum=70307
case=escapes bytes=364 frames=12 skipped=0 staging=42 ms=0.027 esc=138 sum=594
case=ascii bytes=480 frames=9 skipped=0 staging=58 ms=0.026 esc=18 sum=108
case=mixed bytes=1721 frames=36 skipped=0 staging=90 ms=0.045 esc=20 sum=21529350409
case=wide bytes=6363 frames=6 skipped=0 staging=1060 ms=0.279 esc=168 sum=6291456
case=maxval bytes=198 frames=27 skipped=0 staging=8 ms=0.014 esc=0 sum=38655297765
bulk bytes=39492 frames=40 bytes_per_s=2587950267
done
```

官方 `python check.py` 末尾自带的同构 bench 原始行（首次验收运行 `/tmp/fl_work/check_run.log`）：

```
case=one bytes=12 frames=1 skipped=0 staging=11 ms=0.005 esc=0 sum=1234
case=tiny bytes=25 frames=3 skipped=0 staging=10 ms=0.004 esc=0 sum=70307
case=escapes bytes=364 frames=12 skipped=0 staging=42 ms=0.023 esc=138 sum=594
case=ascii bytes=480 frames=9 skipped=0 staging=58 ms=0.025 esc=18 sum=108
case=mixed bytes=1721 frames=36 skipped=0 staging=90 ms=0.047 esc=20 sum=21529350409
case=wide bytes=6363 frames=6 skipped=0 staging=1060 ms=0.283 esc=168 sum=6291456
case=maxval bytes=198 frames=27 skipped=0 staging=8 ms=0.013 esc=0 sum=38655297765
bulk bytes=39492 frames=40 bytes_per_s=2704932478
done
OK framelen
```
