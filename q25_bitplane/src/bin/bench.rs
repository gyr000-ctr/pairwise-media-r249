use std::time::Instant;

use q25_bitplane::{baseline, measure, scan, BLOCK};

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

fn main() {
    let count = 1usize << 20;
    let d = block(count, 0.25, |i| ((i as u64 * 2654435761) & 0xFFFF) as u16);

    let t0 = Instant::now();
    let base = baseline(&d).unwrap();
    let tb = t0.elapsed().as_secs_f64();

    let mut tn = f64::INFINITY;
    let mut peak = 0usize;
    let mut allocs = 0u64;
    for _ in 0..3 {
        let t0 = Instant::now();
        let (rep, mem) = measure(|| scan(&d).unwrap());
        let dt = t0.elapsed().as_secs_f64();
        if dt < tn {
            tn = dt;
        }
        peak = mem.peak;
        allocs = mem.allocs;
        std::hint::black_box(rep);
    }
    println!(
        "bitplane bytes={} values={} base_ms={:.3} scan_ms={:.3} ns_per_value={:.2}",
        d.len(),
        count,
        tb * 1e3,
        tn * 1e3,
        tn * 1e9 / count as f64
    );
    println!(
        "bitplane ratio={:.2}x peak_extra={} B allocs={} total={:.17e} and={} or={} xor={}",
        tb / tn.max(1e-9),
        peak,
        allocs,
        base.total,
        base.and_all,
        base.or_all,
        base.xor_all
    );
}
