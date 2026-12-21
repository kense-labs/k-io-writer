namespace io_writer;

import std;

struct Writer { buf: u8[4096] = [0; 4096], len: i64 = 0 }
inline fn buffered(w: const Writer&) -> i64 { return w.len; }
inline fn available(w: const Writer&) -> i64 { return 4096 - w.len; }
inline fn is_empty(w: const Writer&) -> bool { return w.len == 0; }
inline fn clear(w: Writer&) { w.len = 0; }
inline fn append_byte(w: Writer&, b: u8) -> bool {
    if w.len < 0 || w.len >= 4096 { return false; }
    w.buf[w.len] = b;
    w.len += 1;
    return true;
}
inline fn append_bytes(w: Writer&, src: const u8[:]) -> bool {
    let off = w.len;
    let end = off + src.len;
    if off < 0 || off > end || end > 4096 { return false; }
    let d = w.buf[off..end];
    let n = if d.len < src.len { d.len } else { src.len };
    for i in n { d[i] = src[i]; }
    w.len = end;
    return true;
}
inline fn flush_all(w: Writer&, dst: u8[:]) -> i64 {
    let n = w.len;
    if n < 0 || n > dst.len || n > 4096 { return -1; }
    let d = dst[0..n];
    let s = w.buf[0..n];
    let m = if d.len < s.len { d.len } else { s.len };
    for i in m { d[i] = s[i]; }
    w.len = 0;
    return n;
}
inline fn flush_partial(w: Writer&, dst: u8[:]) -> i64 {
    if w.len <= 0 || dst.len <= 0 { return 0; }
    let n = if w.len < dst.len { w.len } else { dst.len };
    if n > 4096 { return 0; }
    let d = dst[0..n];
    let s = w.buf[0..n];
    let m = if d.len < s.len { d.len } else { s.len };
    for i in m { d[i] = s[i]; }
    let rem = w.len - n;
    if rem > 0 {
        for i in rem { w.buf[i] = w.buf[n + i]; }
    }
    w.len = rem;
    return n;
}
