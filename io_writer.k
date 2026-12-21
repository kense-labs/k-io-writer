namespace io_writer;

import std;

struct Writer { buf: u8[4096] = [0; 4096], len: i64 = 0 }
inline fn append_bytes(w: Writer&, src: const u8[:]) -> bool {
    let off = w.len;
    let end = off + src.len;
    if off < 0 || off > end || end > 4096 { return false; }
    let d = w.buf[off..end];
    let n = if d.len < src.len { d.len } else { src.len };
    for i in n { d[i] = src[i]; }
    w.len = end; return true;
}
inline fn flush_all(w: Writer&, dst: u8[:]) -> i64 {
    if w.len > dst.len { return -1; } let n = w.len; for i in n { dst[i] = w.buf[i]; } w.len = 0; return n;
}
