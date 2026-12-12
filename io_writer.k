namespace io_writer;

import std;

struct Writer { buf: u8[4096] = [0; 4096], len: i64 = 0 }
fn append_bytes(w: Writer&, src: const u8[:]) -> bool {
    if src.len > 4096 - w.len { return false; } for i in src.len { w.buf[w.len + i] = src[i]; } w.len += src.len; return true;
}
fn flush_all(w: Writer&, dst: u8[:]) -> i64 {
    if w.len > dst.len { return -1; } let n = w.len; for i in n { dst[i] = w.buf[i]; } w.len = 0; return n;
}
