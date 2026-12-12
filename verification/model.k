import std;
import io_writer from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 100 { let n = i / 10; let cap = i % 10; var w = io_writer::Writer { .. }; var b: u8[9] = [0; 9]; let s = "123456789"[..n]; io_writer::append_bytes(w, s); let m = io_writer::flush_all(w, b[..cap]); law(i, n <= cap, m >= 0, if n <= cap { b[..n] == s && w.len == 0 } else { w.len == n && b[0] == 0 }); }
}
