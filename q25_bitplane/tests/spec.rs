use std::time::Instant;

use q25_bitplane::{baseline, measure, scan, Code, Report, BLOCK, MAX_COUNT};

// ---- 造块（只给测试与基准脚本用） ----

fn block(count: usize, scale: f64, mut value: impl FnMut(usize) -> u16) -> Vec<u8> {
    let mut out = Vec::new();
    out.extend_from_slice(&(count as u32).to_le_bytes());
    out.extend_from_slice(&(BLOCK as u32).to_le_bytes());
    out.extend_from_slice(&0u32.to_le_bytes());
    out.extend_from_slice(&0u32.to_le_bytes());
    out.extend_from_slice(&scale.to_le_bytes());
    let nblocks = (count + BLOCK - 1) / BLOCK;
    let mut body = vec![0u8; nblocks * BLOCK * 2];
    for i in 0..count {
        let v = value(i);
        body[2 * i..2 * i + 2].copy_from_slice(&v.to_le_bytes());
    }
    out.extend_from_slice(&body);
    out
}

fn xorshift(state: &mut u64) -> u64 {
    let mut x = *state;
    x ^= x << 13;
    x ^= x >> 7;
    x ^= x << 17;
    *state = x;
    x
}

fn close(a: f64, b: f64) -> bool {
    (a - b).abs() <= 1e-12 * a.abs().max(b.abs()).max(1e-300)
}

fn same(a: Report, b: Report, tag: &str) {
    assert_eq!(a.values, b.values, "{} 取值个数不一致", tag);
    assert_eq!(a.planes, b.planes, "{} 位平面计数不一致", tag);
    assert_eq!(a.and_all, b.and_all, "{} 按位与不一致", tag);
    assert_eq!(a.or_all, b.or_all, "{} 按位或不一致", tag);
    assert_eq!(a.xor_all, b.xor_all, "{} 按位异或不一致", tag);
    assert_eq!(a.skipped, b.skipped, "{} 跳过字节数不一致", tag);
    assert!(
        close(a.total, b.total),
        "{} 加权合计 {} 与 {} 不一致",
        tag,
        a.total,
        b.total
    );
}

fn code_of(data: &[u8]) -> u32 {
    match scan(data) {
        Err(c) => c as u32,
        Ok(r) => panic!("期望报错，实际返回 {:?}", r),
    }
}

// ---- 一、空块与单值 ----

#[test]
fn empty_and_single() {
    let empty = block(0, 2.0, |_i| 0);
    let got = scan(&empty).unwrap();
    assert_eq!(got.values, 0);
    assert_eq!(got.planes, [0u32; 16]);
    assert_eq!(got.and_all, 0);
    assert_eq!(got.or_all, 0);
    assert_eq!(got.xor_all, 0);
    assert_eq!(got.total, 0.0);
    same(got, baseline(&empty).unwrap(), "空块");

    let one = block(1, 3.0, |_i| 0xBEEF);
    let got = scan(&one).unwrap();
    assert_eq!(got.values, 1);
    assert_eq!(got.and_all, 0xBEEF);
    assert_eq!(got.or_all, 0xBEEF);
    assert_eq!(got.xor_all, 0xBEEF);
    assert_eq!(got.planes[0], 1);
    assert_eq!(got.planes[15], 1);
    assert!(close(got.total, 0xBEEF as f64 * 3.0), "单值合计 {}", got.total);
    same(got, baseline(&one).unwrap(), "单值");
}

// ---- 二、取值个数矩阵：对齐与未对齐、整块与残块 ----

#[test]
fn counts_cover_all() {
    for count in [0usize, 1, 2, 63, 64, 65, 127, 128, 129, 1000] {
        let mut st = (count as u64 * 7919) | 1;
        let d = block(count, 0.5, |_i| (xorshift(&mut st) & 0xFFFF) as u16);
        same(scan(&d).unwrap(), baseline(&d).unwrap(), &format!("个数 {}", count));
    }
}

// ---- 三、位形态：全零、全满、单比特、交替 ----

#[test]
fn bit_patterns() {
    let cases: [(usize, u16, &str); 6] = [
        (777, 0x0000, "全零"),
        (777, 0xFFFF, "全满"),
        (777, 0x8000, "最高位"),
        (777, 0x0001, "最低位"),
        (777, 0x5555, "交替"),
        (777, 0xAAAA, "反向交替"),
    ];
    for (count, want, tag) in cases {
        let d = block(count, 1.0, move |_i| want);
        let got = scan(&d).unwrap();
        assert_eq!(got.or_all, want, "{} 按位或不对", tag);
        assert_eq!(got.and_all, want, "{} 按位与不对", tag);
        assert_eq!(
            got.xor_all,
            if count % 2 == 1 { want } else { 0 },
            "{} 按位异或不对",
            tag
        );
        for k in 0..16usize {
            let bit = (want >> k) & 1;
            let want_n = if bit == 1 { count as u32 } else { 0 };
            assert_eq!(got.planes[k], want_n, "{} 第 {} 个平面计数不对", tag, k);
        }
        same(got, baseline(&d).unwrap(), tag);
    }
}

// ---- 四、平面一致性：按位或/与的每一位都由平面计数决定 ----

#[test]
fn planes_agree_with_and_or() {
    let count = 4096usize;
    let mut st = 12345u64;
    let d = block(count, 0.25, |_i| (xorshift(&mut st) & 0xFFFF) as u16);
    let got = scan(&d).unwrap();
    for k in 0..16usize {
        let all_set = got.planes[k] as usize == count;
        let none_set = got.planes[k] == 0;
        assert_eq!((got.or_all >> k) & 1 == 1, !none_set, "第 {} 位按位或与平面不符", k);
        assert_eq!(
            (got.and_all >> k) & 1 == 1,
            all_set,
            "第 {} 位按位与与平面不符",
            k
        );
    }
    same(got, baseline(&d).unwrap(), "平面一致性");
}

// ---- 五、错误码 ----

#[test]
fn error_codes_are_fixed_numbers() {
    assert_eq!(Code::HeaderTooShort as u32, 42401);
    assert_eq!(Code::CountTooLarge as u32, 42402);
    assert_eq!(Code::BadBlocks as u32, 42403);
    assert_eq!(Code::FlagsNotZero as u32, 42404);
    assert_eq!(Code::ReservedNotZero as u32, 42405);
    assert_eq!(Code::PayloadTooShort as u32, 42406);
    assert_eq!(Code::PaddingNotZero as u32, 42407);

    assert_eq!(code_of(&[]), 42401);
    assert_eq!(code_of(&[0u8; 23]), 42401);

    let good = block(16, 1.0, |i| i as u16);
    let mut over = good.clone();
    over[0..4].copy_from_slice(&((MAX_COUNT as u32) + 1).to_le_bytes());
    assert_eq!(code_of(&over), 42402);

    let mut blocks = good.clone();
    blocks[4..8].copy_from_slice(&32u32.to_le_bytes());
    assert_eq!(code_of(&blocks), 42403);

    let mut flags = good.clone();
    flags[8] = 1;
    assert_eq!(code_of(&flags), 42404);

    let mut res = good.clone();
    res[12] = 1;
    assert_eq!(code_of(&res), 42405);

    let short = &good[..good.len() - 1];
    assert_eq!(code_of(short), 42406);

    // 取值 16 个、块长 64：最后一块的第 17 个槽位是填充，非零即报
    let mut pad = good.clone();
    let last = pad.len() - 1;
    pad[last] = 1;
    assert_eq!(code_of(&pad), 42407);

    // 坏块之后同一入口仍可用
    assert_eq!(scan(&good).unwrap().values, 16);
}

// ---- 六、精度：极大尺度与次正规尺度 ----

#[test]
fn precision_on_pathological_scales() {
    let count = 65536usize;
    for scale in [1e150f64, 5e-324, 1e-300, -3.5e120] {
        let mut st = 777u64;
        let d = block(count, scale, |_i| (xorshift(&mut st) & 0xFFFF) as u16);
        let got = scan(&d).unwrap();
        let mut st2 = 777u64;
        let mut exact: u128 = 0;
        for _ in 0..count {
            exact += (xorshift(&mut st2) & 0xFFFF) as u128;
        }
        let want = (exact as f64) * scale;
        assert_eq!(got.values, count as u64);
        assert!(
            close(got.total, want),
            "尺度 {} 合计 {} 与整型参照 {} 不一致",
            scale,
            got.total,
            want
        );
        same(got, baseline(&d).unwrap(), &format!("尺度 {}", scale));
    }
}

// ---- 七、资源：单次调用零堆分配 ----

#[test]
fn zero_heap_allocation() {
    let small = block(4096, 1.0, |i| i as u16);
    let big = block(1 << 20, 1.0, |i| i as u16);
    let (r0, m0) = measure(|| scan(&small).unwrap());
    assert_eq!(r0.values, 4096);
    assert_eq!(m0.allocs, 0, "小块堆分配次数 {} 不是 0", m0.allocs);
    assert_eq!(m0.peak, 0, "小块分配峰值 {} 不是 0", m0.peak);
    let (r1, m1) = measure(|| scan(&big).unwrap());
    assert_eq!(r1.values, 1 << 20);
    assert_eq!(m1.allocs, 0, "大块堆分配次数 {} 不是 0", m1.allocs);
    assert_eq!(m1.peak, 0, "大块分配峰值 {} 不是 0", m1.peak);
}

// ---- 八、吞吐：同一份块上比现状实现快 20 倍以上 ----

#[test]
fn speedup_over_baseline() {
    let d = block(1 << 20, 0.25, |i| ((i as u64 * 2654435761) & 0xFFFF) as u16);
    let t0 = Instant::now();
    let base = baseline(&d).unwrap();
    let tb = t0.elapsed().as_secs_f64();
    let mut tn = f64::INFINITY;
    let mut got = Report {
        values: 0,
        planes: [0u32; 16],
        and_all: 0,
        or_all: 0,
        xor_all: 0,
        total: 0.0,
        skipped: 0,
    };
    for _ in 0..3 {
        let t0 = Instant::now();
        got = scan(&d).unwrap();
        let dt = t0.elapsed().as_secs_f64();
        if dt < tn {
            tn = dt;
        }
    }
    same(got, base, "性能档");
    let ratio = tb / tn.max(1e-9);
    assert!(
        ratio >= 20.0,
        "加速比 {:.2}x 未到 20x（现状 {:.3} ms，当前 {:.3} ms）",
        ratio,
        tb * 1e3,
        tn * 1e3
    );
}

// ---- 九、规模矩阵：约 4 KB / 1 MB / 4 MB 三档 ----

#[test]
fn size_matrix() {
    for (name, count) in [("4KB", 2048usize), ("1MB", 524_288usize), ("4MB", 2_097_152usize)] {
        let d = block(count, 0.5, |i| (2 * i as u64 + 1) as u16);
        let t0 = Instant::now();
        let (rep, mem) = measure(|| scan(&d).unwrap());
        let dt = t0.elapsed().as_secs_f64();
        assert_eq!(rep.values, count as u64, "{} 档取值个数不对", name);
        assert_eq!(rep.planes[0], count as u32, "{} 档第 0 平面计数不对", name);
        assert_eq!(rep.and_all & 1, 1, "{} 档按位与的最低位应为 1", name);
        assert_eq!(rep.or_all & 1, 1, "{} 档按位或的最低位应为 1", name);
        assert_eq!(mem.allocs, 0, "{} 档堆分配次数 {} 不是 0", name, mem.allocs);
        assert_eq!(mem.peak, 0, "{} 档分配峰值 {} 不是 0", name, mem.peak);
        assert!(dt < 0.05, "{} 档单次调用耗时 {:.3} ms 过长", name, dt * 1e3);
        println!(
            "{} bytes={} values={} rate={:.3} Gvalue/s allocs={} peak={}",
            name,
            d.len(),
            rep.values,
            (count as f64 / dt) / 1e9,
            mem.allocs,
            mem.peak
        );
    }
}

// ---- 十、尾部多余字节与反复交错重放 ----

#[test]
fn tail_bytes_ignored_and_replay() {
    let base = block(5000, 0.75, |i| ((i as u64 * 37) & 0xFFFF) as u16);
    let want = scan(&base).unwrap();
    for extra in [1usize, 2, 3, 5, 7] {
        let mut d = base.clone();
        d.extend(std::iter::repeat(0xABu8).take(extra));
        let got = scan(&d).unwrap();
        assert_eq!(got.values, want.values, "尾部 {} 字节后取值个数变了", extra);
        assert_eq!(got.planes, want.planes, "尾部 {} 字节后位平面变了", extra);
        assert!(
            close(got.total, want.total),
            "尾部 {} 字节后合计变了",
            extra
        );
        assert_eq!(got.skipped, extra as u64, "尾部 {} 字节的跳过计数不对", extra);
    }
    let other = block(321, 1.5, |i| (i as u64 & 0x7F) as u16);
    let mut first = Some(want);
    for _ in 0..3 {
        let _ = scan(&other).unwrap();
        let got = scan(&base).unwrap();
        same(got, first.unwrap(), "交错重放");
        first = Some(got);
    }
}

// ---- 十一、并发 ----

#[test]
fn concurrent_matches_single() {
    let blocks: Vec<Vec<u8>> = (0..4u64)
        .map(|k| block(1 << 16, 0.25 + k as f64, |i| ((i as u64 * 7 + k) & 0xFFFF) as u16))
        .collect();
    let single: Vec<Report> = blocks.iter().map(|d| scan(d).unwrap()).collect();
    let results: Vec<Vec<Report>> = std::thread::scope(|s| {
        let mut handles = Vec::new();
        for k in 0..8usize {
            let blocks = &blocks;
            handles.push(s.spawn(move || {
                let mut got = Vec::new();
                for r in 0..2 {
                    got.push(scan(&blocks[(k + r) % blocks.len()]).unwrap());
                }
                got
            }));
        }
        handles
            .into_iter()
            .map(|h| h.join().expect("线程 panic"))
            .collect()
    });
    for (k, got) in results.into_iter().enumerate() {
        for (r, rep) in got.iter().enumerate() {
            same(*rep, single[(k + r) % single.len()], &format!("线程 {}", k));
        }
    }
    for (d, exp) in blocks.iter().zip(single.iter()) {
        same(scan(d).unwrap(), *exp, "并发后复算");
    }
}

// ---- 十二、只读参照的期望值表（仓库内不含其算法与源码） ----

fn parse_hex(text: &str) -> Vec<u8> {
    let mut out = Vec::new();
    let mut hi: Option<u8> = None;
    for c in text.trim().chars() {
        if let Some(d) = c.to_digit(16) {
            let d = d as u8;
            match hi {
                None => hi = Some(d),
                Some(h) => {
                    out.push((h << 4) | d);
                    hi = None;
                }
            }
        }
    }
    assert!(hi.is_none(), "十六进制串长度为奇数");
    out
}

#[test]
fn golden_reference_matches() {
    let hex = include_str!("../assets/golden_block.hex");
    let want = include_str!("../assets/golden_expect.txt");
    let blob = parse_hex(hex);
    let got = scan(&blob).unwrap();
    let mut values = 0u64;
    let mut planes = [0u32; 16];
    let mut and_all = 0u16;
    let mut or_all = 0u16;
    let mut xor_all = 0u16;
    let mut total = 0.0f64;
    let mut skipped = 0u64;
    for line in want.lines() {
        let line = line.trim();
        if line.is_empty() || line.starts_with('#') {
            continue;
        }
        let (k, v) = line.split_once('=').expect("期望值表每行形如 键=值");
        match k {
            "values" => values = v.parse().expect("values"),
            "planes" => {
                for (i, part) in v.split(',').enumerate() {
                    planes[i] = part.trim().parse().expect("planes");
                }
            }
            "and" => and_all = v.parse().expect("and"),
            "or" => or_all = v.parse().expect("or"),
            "xor" => xor_all = v.parse().expect("xor"),
            "total" => total = v.parse().expect("total"),
            "skipped" => skipped = v.parse().expect("skipped"),
            other => panic!("期望值表出现未知字段 {}", other),
        }
    }
    assert_eq!(got.values, values, "参照块取值个数不一致");
    assert_eq!(got.planes, planes, "参照块位平面计数不一致");
    assert_eq!(got.and_all, and_all, "参照块按位与不一致");
    assert_eq!(got.or_all, or_all, "参照块按位或不一致");
    assert_eq!(got.xor_all, xor_all, "参照块按位异或不一致");
    assert_eq!(got.skipped, skipped, "参照块跳过字节数不一致");
    assert!(close(got.total, total), "参照块加权合计 {} 与 {} 不一致", got.total, total);
}
