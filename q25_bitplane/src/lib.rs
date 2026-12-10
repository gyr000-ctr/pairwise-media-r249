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
    let body = &data[24..24 + need];
    for i in count..(nblocks * BLOCK) {
        let off = i * 2;
        if body[off] != 0 || body[off + 1] != 0 {
            return Err(Code::PaddingNotZero);
        }
    }
    Ok((count, scale, need))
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

// ---- 待实现 ----

/// 返回取值个数、十六个位平面各自的置位个数、按位与/或/异或、加权合计与跳过字节数；
/// 错误码见 Code。取值个数为 0 时位平面计数与按位与/或/异或以及合计都是 0。
pub fn scan(data: &[u8]) -> Result<Report, Code> {
    todo!()
}
