//! 列式位平面统计：现状实现与待提速的高频调用段入口。
//!
//! 头 24 字节（全部小端）：取值个数 u32、块长 u32、标志 u32、保留字段 u32、尺度 f64。
//! 载荷：取值按 u16 小端连续排布，每块固定块长个取值；最后一块里超出取值个数的填充槽位必须为零。
//! 尾部多余字节属于跳过型，忽略并计入 skipped。

use std::alloc::{GlobalAlloc, Layout, System};
use std::cell::Cell;

// ---- 堆分配观测：记录本线程的新增峰值与分配次数 ----

thread_local! {
    static LIVE: Cell<isize> = const { Cell::new(0) };
    static PEAK: Cell<isize> = const { Cell::new(0) };
    static ALLOCS: Cell<u64> = const { Cell::new(0) };
}

pub struct Tracker;

unsafe impl GlobalAlloc for Tracker {
    unsafe fn alloc(&self, layout: Layout) -> *mut u8 {
        let p = System.alloc(layout);
        if !p.is_null() {
            count();
            bump(layout.size() as isize);
        }
        p
    }

    unsafe fn dealloc(&self, ptr: *mut u8, layout: Layout) {
        System.dealloc(ptr, layout);
        shrink(layout.size() as isize);
    }

    unsafe fn realloc(&self, ptr: *mut u8, layout: Layout, new_size: usize) -> *mut u8 {
        let p = System.realloc(ptr, layout, new_size);
        if !p.is_null() {
            count();
            bump(new_size as isize - layout.size() as isize);
        }
        p
    }
}

fn count() {
    let _ = ALLOCS.try_with(|c| c.set(c.get() + 1));
}

fn bump(d: isize) {
    let _ = LIVE.try_with(|live| {
        let n = live.get() + d;
        live.set(n);
        let _ = PEAK.try_with(|peak| {
            if n > peak.get() {
                peak.set(n);
            }
        });
    });
}

fn shrink(d: isize) {
    let _ = LIVE.try_with(|live| live.set(live.get() - d));
}

#[global_allocator]
static GLOBAL: Tracker = Tracker;

/// 一次调用的分配记账。
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Mem {
    pub peak: usize,
    pub allocs: u64,
}

/// 在闭包执行期间记录本线程的新增分配峰值与分配次数。
pub fn measure<R>(f: impl FnOnce() -> R) -> (R, Mem) {
    let base = LIVE.with(|c| c.get());
    PEAK.with(|p| p.set(base));
    ALLOCS.with(|c| c.set(0));
    let r = f();
    let peak = PEAK.with(|p| p.get());
    let allocs = ALLOCS.with(|c| c.get());
    (r, Mem { peak: (peak - base).max(0) as usize, allocs })
}

// ---- 错误码 ----

#[repr(u32)]
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Code {
    /// 头部不足 24 字节。
    HeaderTooShort = 42401,
    /// 头部声明的取值个数超过 2097152。
    CountTooLarge = 42402,
    /// 块长不是 64。
    BadBlocks = 42403,
    /// 标志字段非零。
    FlagsNotZero = 42404,
    /// 保留字段非零。
    ReservedNotZero = 42405,
    /// 载荷字节数少于块数所需。
    PayloadTooShort = 42406,
    /// 最后一块的填充槽位非零。
    PaddingNotZero = 42407,
}

/// 一次统计的结果；取值个数为 0 时位平面计数、按位与/或/异或与合计都是 0。
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct Report {
    pub values: u64,
    pub planes: [u32; 16],
    pub and_all: u16,
    pub or_all: u16,
    pub xor_all: u16,
    pub total: f64,
    pub skipped: u64,
}

pub const MAX_COUNT: usize = 2_097_152;
pub const BLOCK: usize = 64;

fn header(data: &[u8]) -> Result<(usize, f64, usize), Code> {
    let (count, scale, need, pad_off, pad_len) = parse_header(data)?;
    // 填充槽位：位于 24 + count*2 起，共 pad_len 个槽位，必须全零。
    let body = &data[24..24 + need];
    let pad = &body[pad_off..pad_off + pad_len];
    let mut any = 0u16;
    for pair in pad.chunks_exact(2) {
        any |= u16::from_le_bytes([pair[0], pair[1]]);
    }
    if any != 0 {
        return Err(Code::PaddingNotZero);
    }
    Ok((count, scale, need))
}

/// 校验头部（字段顺序与错误码优先级同 `baseline`），返回取值个数、尺度、
/// 必需载荷字节数，以及填充槽位在载荷内的偏移与字节数。
#[inline]
fn parse_header(data: &[u8]) -> Result<(usize, f64, usize, usize, usize), Code> {
    if data.len() < 24 {
        return Err(Code::HeaderTooShort);
    }
    let count = u32::from_le_bytes([data[0], data[1], data[2], data[3]]) as usize;
    let blocks = u32::from_le_bytes([data[4], data[5], data[6], data[7]]) as usize;
    let flags = u32::from_le_bytes([data[8], data[9], data[10], data[11]]);
    let reserved = u32::from_le_bytes([data[12], data[13], data[14], data[15]]);
    let scale = f64::from_le_bytes([
        data[16], data[17], data[18], data[19], data[20], data[21], data[22], data[23],
    ]);
    if count > MAX_COUNT {
        return Err(Code::CountTooLarge);
    }
    if blocks != BLOCK {
        return Err(Code::BadBlocks);
    }
    if flags != 0 {
        return Err(Code::FlagsNotZero);
    }
    if reserved != 0 {
        return Err(Code::ReservedNotZero);
    }
    let nblocks = (count + BLOCK - 1) / BLOCK;
    let need = nblocks * BLOCK * 2;
    if data.len() - 24 < need {
        return Err(Code::PayloadTooShort);
    }
    Ok((count, scale, need, count * 2, nblocks * BLOCK * 2 - count * 2))
}

fn kahan(acc: &mut f64, comp: &mut f64, x: f64) {
    let t = *acc + x;
    if acc.abs() >= x.abs() {
        *comp += (*acc - t) + x;
    } else {
        *comp += (x - t) + *acc;
    }
    *acc = t;
}

/// 现状实现：先把载荷逐位展开成十六张平面表，再从平面逐值回拼，最后按块整理后再统计。
pub fn baseline(data: &[u8]) -> Result<Report, Code> {
    let (count, scale, need) = header(data)?;
    let body = &data[24..24 + need];
    let skipped = (data.len() - 24 - need) as u64;
    let mut flat: Vec<u8> = Vec::with_capacity(count * 2);
    for i in 0..count {
        flat.push(body[2 * i]);
        flat.push(body[2 * i + 1]);
    }
    let mut planes: Vec<Vec<u8>> = Vec::with_capacity(16);
    for _ in 0..16 {
        planes.push(Vec::with_capacity(count));
    }
    for i in 0..count {
        let lo = flat[2 * i];
        let hi = flat[2 * i + 1];
        for b in 0..8u32 {
            planes[b as usize].push((lo >> b) & 1);
            planes[8 + b as usize].push((hi >> b) & 1);
        }
    }
    let mut rebuilt: Vec<u16> = Vec::with_capacity(count);
    for i in 0..count {
        let mut v: u16 = 0;
        for b in 0..16u32 {
            v |= (planes[b as usize][i] as u16) << b;
        }
        rebuilt.push(v);
    }
    let mut grid: Vec<Vec<u16>> = Vec::with_capacity((count + BLOCK - 1) / BLOCK);
    let mut row: Vec<u16> = Vec::with_capacity(BLOCK);
    for v in rebuilt.iter() {
        row.push(*v);
        if row.len() == BLOCK {
            grid.push(row);
            row = Vec::with_capacity(BLOCK);
        }
    }
    if !row.is_empty() {
        grid.push(row);
    }
    let mut reports = [0u32; 16];
    let mut and_all: u16 = 0xFFFF;
    let mut or_all: u16 = 0;
    let mut xor_all: u16 = 0;
    let mut total = 0.0f64;
    let mut comp = 0.0f64;
    for block in grid.iter() {
        for v in block.iter() {
            let v = *v;
            and_all &= v;
            or_all |= v;
            xor_all ^= v;
            for b in 0..16u32 {
                if (v >> b) & 1 == 1 {
                    reports[b as usize] += 1;
                }
            }
            kahan(&mut total, &mut comp, (v as f64) * scale);
        }
    }
    if count == 0 {
        and_all = 0;
        or_all = 0;
        xor_all = 0;
    }
    Ok(Report {
        values: count as u64,
        planes: reports,
        and_all,
        or_all,
        xor_all,
        total: total + comp,
        skipped,
    })
}

// ---- 高速入口 ----

/// 内层统计器的中间结果；是 `Report` 的逐字段前身，不做任何暂存。
#[derive(Clone, Copy)]
struct Acc {
    planes: [u32; 16],
    and_all: u16,
    or_all: u16,
    xor_all: u16,
    sum: u64,
}

impl Acc {
    #[inline]
    const fn new() -> Self {
        Acc { planes: [0; 16], and_all: 0xFFFF, or_all: 0, xor_all: 0, sum: 0 }
    }
}

/// 返回取值个数、十六个位平面各自的置位个数、按位与/或/异或、加权合计与跳过字节数；
/// 错误码见 Code。取值个数为 0 时位平面计数与按位与/或/异或以及合计都是 0。
///
/// 零堆分配、零暂存：单遍逐值统计，不展开平面表也不回拼取值。
/// 合计用 u64 整型累加（位宽足以容纳 2^21 个 u16 取值），最后只乘一次尺度，
/// 因此极大与次正规尺度下相对误差只来自这一次乘法的舍入。
pub fn scan(data: &[u8]) -> Result<Report, Code> {
    let (count, scale, need) = header(data)?;
    let body = &data[24..24 + need];
    let skipped = (data.len() - 24 - need) as u64;

    let (mut planes, mut and_all, mut or_all, mut xor_all, mut sum) =
        ([0u32; 16], 0xFFFFu16, 0u16, 0u16, 0u64);

    // 载荷是按 u16 小端连续排布的字节流。向量路径用未对齐加载直接按 u16 通道解释，
    // 因此载荷起点对齐与否都走同一条快路径；标量路径按小端逐字节对拼。
    if count >= 32 {
        let a = acc_dispatch(body, count);
        (planes, and_all, or_all, xor_all, sum) =
            (a.planes, a.and_all, a.or_all, a.xor_all, a.sum);
    } else {
        for i in 0..count {
            let v = u16::from_le_bytes([body[2 * i], body[2 * i + 1]]);
            fold(&mut planes, &mut and_all, &mut or_all, &mut xor_all, &mut sum, v);
        }
    }

    if count == 0 {
        and_all = 0;
        or_all = 0;
        xor_all = 0;
    }

    Ok(Report {
        values: count as u64,
        planes,
        and_all,
        or_all,
        xor_all,
        total: (sum as f64) * scale,
        skipped,
    })
}

#[inline(always)]
fn fold(
    planes: &mut [u32; 16],
    and_all: &mut u16,
    or_all: &mut u16,
    xor_all: &mut u16,
    sum: &mut u64,
    v: u16,
) {
    *and_all &= v;
    *or_all |= v;
    *xor_all ^= v;
    *sum += v as u64;
    // 16 条计数器无损增量：无分支、计数器与被测块长无关。
    let mut m = 1u16;
    for slot in planes.iter_mut() {
        *slot += (v & m != 0) as u32;
        m <<= 1;
    }
}

// ---- 对齐读取与向量化内核 ----

/// 逐值累积内核：16 条计数器写成同一个数组元素累加，LLVM 可整体向量化；
/// 无分支、无堆分配、无暂存，逐值成本与块长无关。按小端逐字节对拼，兼容任意对齐。
#[inline(always)]
fn kernel(body: &[u8], count: usize) -> Acc {
    let mut a = Acc::new();
    for pair in body[..count * 2].chunks_exact(2) {
        let v = u16::from_le_bytes([pair[0], pair[1]]);
        fold(&mut a.planes, &mut a.and_all, &mut a.or_all, &mut a.xor_all, &mut a.sum, v);
    }
    a
}

#[inline]
fn acc_dispatch(body: &[u8], count: usize) -> Acc {
    #[cfg(target_arch = "x86_64")]
    {
        // 小端 x86 上 u16 通道即为载荷字节序；未对齐读取由各内核自行处理。
        match feature() {
            // SAFETY：运行时检测保证对应特性集可用；内核只读 `count*2` 字节范围内的载荷。
            Feat::Avx512 => unsafe { kernel_avx512(body, count) },
            Feat::Avx2 => unsafe { kernel_avx2(body, count) },
            Feat::Plain => kernel(body, count),
        }
    }
    #[cfg(not(target_arch = "x86_64"))]
    {
        kernel(body, count)
    }
}

/// 运行时 CPU 特性档位；进程内只探测一次。
#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
enum Feat {
    Plain,
    Avx2,
    Avx512,
}

#[cfg(target_arch = "x86_64")]
fn feature() -> Feat {
    use std::sync::atomic::{AtomicU8, Ordering};
    static CACHED: AtomicU8 = AtomicU8::new(0); // 0 = 未探测
    match CACHED.load(Ordering::Relaxed) {
        1 => Feat::Plain,
        2 => Feat::Avx2,
        3 => Feat::Avx512,
        _ => {
            let f = if std::is_x86_feature_detected!("avx512f")
                && std::is_x86_feature_detected!("avx512bw")
                && std::is_x86_feature_detected!("avx512vl")
            {
                Feat::Avx512
            } else if std::is_x86_feature_detected!("avx2") {
                Feat::Avx2
            } else {
                Feat::Plain
            };
            CACHED.store(f as u8 + 1, Ordering::Relaxed);
            f
        }
    }
}

#[cfg(target_arch = "x86_64")]
#[target_feature(enable = "avx2")]
unsafe fn kernel_avx2(body: &[u8], count: usize) -> Acc {
    use std::arch::x86_64::*;
    let zero = _mm256_setzero_si256();
    let one16 = _mm256_set1_epi16(1);
    // 每条位平面一个 u32 计数器向量，用 madd 把 16 个 0/1 两两求和再累加。
    let mut cnt = [_mm256_setzero_si256(); 16];
    // 合计按 u64 加宽累加：每个取值最多 65535，加宽后整段不会溢出。
    let mut sum_lo = _mm256_setzero_si256();
    let mut sum_hi = _mm256_setzero_si256();
    let mut and_v = _mm256_set1_epi16(-1i16);
    let mut or_v = _mm256_setzero_si256();
    let mut xor_v = _mm256_setzero_si256();

    let n = count;
    let mut i = 0;
    while i + 16 <= n {
        let v = _mm256_loadu_si256(body.as_ptr().add(i * 2) as *const __m256i);
        and_v = _mm256_and_si256(and_v, v);
        or_v = _mm256_or_si256(or_v, v);
        xor_v = _mm256_xor_si256(xor_v, v);
        let lo = _mm256_castsi256_si128(v);
        let hi = _mm256_extracti128_si256(v, 1);
        sum_lo = _mm256_add_epi64(sum_lo, _mm256_cvtepu16_epi64(lo));
        sum_lo = _mm256_add_epi64(
            sum_lo,
            _mm256_cvtepu16_epi64(_mm_srli_si128::<8>(lo)),
        );
        sum_hi = _mm256_add_epi64(sum_hi, _mm256_cvtepu16_epi64(hi));
        sum_hi = _mm256_add_epi64(
            sum_hi,
            _mm256_cvtepu16_epi64(_mm_srli_si128::<8>(hi)),
        );
        for b in 0..16 {
            let m = _mm256_set1_epi16(1i16 << b);
            let z = _mm256_cmpeq_epi16(_mm256_and_si256(v, m), zero);
            // z 为 0xFFFF 表示该位清零；加 1 后变成 0x0000（清零）/0x0001（置位）。
            let bit = _mm256_add_epi16(z, one16);
            cnt[b] = _mm256_add_epi32(cnt[b], _mm256_madd_epi16(bit, one16));
        }
        i += 16;
    }

    let mut a = Acc::new();
    for b in 0..16 {
        let mut buf = [0u32; 8];
        _mm256_storeu_si256(buf.as_mut_ptr() as *mut __m256i, cnt[b]);
        a.planes[b] = buf.iter().sum();
    }
    let mut s = [0u64; 4];
    _mm256_storeu_si256(s.as_mut_ptr() as *mut __m256i, sum_lo);
    let mut sum: u64 = s.iter().sum();
    _mm256_storeu_si256(s.as_mut_ptr() as *mut __m256i, sum_hi);
    sum += s.iter().sum::<u64>();
    let mut ab = [0i16; 16];
    _mm256_storeu_si256(ab.as_mut_ptr() as *mut __m256i, and_v);
    let mut ob = [0i16; 16];
    _mm256_storeu_si256(ob.as_mut_ptr() as *mut __m256i, or_v);
    let mut xb = [0i16; 16];
    _mm256_storeu_si256(xb.as_mut_ptr() as *mut __m256i, xor_v);
    for j in 0..16 {
        a.and_all &= ab[j] as u16;
        a.or_all |= ob[j] as u16;
        a.xor_all ^= xb[j] as u16;
    }
    a.sum = sum;
    // 尾部不足 16 个取值逐值补齐。
    for pair in body[i * 2..count * 2].chunks_exact(2) {
        let v = u16::from_le_bytes([pair[0], pair[1]]);
        fold(&mut a.planes, &mut a.and_all, &mut a.or_all, &mut a.xor_all, &mut a.sum, v);
    }
    a
}

#[cfg(target_arch = "x86_64")]
#[target_feature(enable = "avx512f,avx512bw,avx512vl")]
unsafe fn kernel_avx512(body: &[u8], count: usize) -> Acc {
    use std::arch::x86_64::*;
    let one16 = _mm512_set1_epi16(1);
    let mut cnt = [_mm512_setzero_si512(); 16];
    let mut sum_lo = _mm512_setzero_si512();
    let mut sum_hi = _mm512_setzero_si512();
    let mut and_v = _mm512_set1_epi16(-1i16);
    let mut or_v = _mm512_setzero_si512();
    let mut xor_v = _mm512_setzero_si512();

    let n = count;
    let mut i = 0;
    while i + 32 <= n {
        let v = _mm512_loadu_si512(body.as_ptr().add(i * 2) as *const __m512i);
        and_v = _mm512_and_si512(and_v, v);
        or_v = _mm512_or_si512(or_v, v);
        xor_v = _mm512_xor_si512(xor_v, v);
        let lo = _mm512_castsi512_si256(v);
        let hi = _mm512_extracti64x4_epi64::<1>(v);
        sum_lo = _mm512_add_epi64(sum_lo, _mm512_cvtepu16_epi64(_mm256_castsi256_si128(lo)));
        sum_lo = _mm512_add_epi64(
            sum_lo,
            _mm512_cvtepu16_epi64(_mm256_extracti128_si256(lo, 1)),
        );
        sum_hi = _mm512_add_epi64(sum_hi, _mm512_cvtepu16_epi64(_mm256_castsi256_si128(hi)));
        sum_hi = _mm512_add_epi64(
            sum_hi,
            _mm512_cvtepu16_epi64(_mm256_extracti128_si256(hi, 1)),
        );
        for b in 0..16 {
            let m = _mm512_set1_epi16(1i16 << b);
            let nz = _mm512_test_epi16_mask(v, m);
            let bit = _mm512_maskz_mov_epi16(nz, one16);
            cnt[b] = _mm512_add_epi32(cnt[b], _mm512_madd_epi16(bit, one16));
        }
        i += 32;
    }

    let mut a = Acc::new();
    for b in 0..16 {
        let mut buf = [0u32; 16];
        _mm512_storeu_si512(buf.as_mut_ptr() as *mut __m512i, cnt[b]);
        a.planes[b] = buf.iter().sum();
    }
    let mut s = [0u64; 8];
    _mm512_storeu_si512(s.as_mut_ptr() as *mut __m512i, sum_lo);
    let mut sum: u64 = s.iter().sum();
    _mm512_storeu_si512(s.as_mut_ptr() as *mut __m512i, sum_hi);
    sum += s.iter().sum::<u64>();
    let mut ab = [0i16; 32];
    _mm512_storeu_si512(ab.as_mut_ptr() as *mut __m512i, and_v);
    let mut ob = [0i16; 32];
    _mm512_storeu_si512(ob.as_mut_ptr() as *mut __m512i, or_v);
    let mut xb = [0i16; 32];
    _mm512_storeu_si512(xb.as_mut_ptr() as *mut __m512i, xor_v);
    for j in 0..32 {
        a.and_all &= ab[j] as u16;
        a.or_all |= ob[j] as u16;
        a.xor_all ^= xb[j] as u16;
    }
    a.sum = sum;
    for pair in body[i * 2..count * 2].chunks_exact(2) {
        let v = u16::from_le_bytes([pair[0], pair[1]]);
        fold(&mut a.planes, &mut a.and_all, &mut a.or_all, &mut a.xor_all, &mut a.sum, v);
    }
    a
}
