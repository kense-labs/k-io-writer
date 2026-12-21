import std;
import io_writer from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 100 {
        let n = i / 10;
        let cap = i % 10;
        var w = io_writer::Writer { .. };
        var b: u8[9] = [0; 9];
        let s = "123456789"[..n];
        io_writer::append_bytes(w, s);
        let m = io_writer::flush_all(w, b[..cap]);
        law(i, n <= cap, m >= 0, if n <= cap { b[..n] == s && io_writer::is_empty(w) } else { io_writer::buffered(w) == n && b[0] == 0 });
    }
    for n in 1..8 {
        var w = io_writer::Writer { .. };
        assert(io_writer::append_byte(w, 'A'));
        assert(io_writer::append_bytes(w, "BCDEFGH"[..n]));
        var p1: u8[3] = [0; 3];
        var p2: u8[8] = [0; 8];
        let c1 = io_writer::flush_partial(w, p1[..]);
        let c2 = io_writer::flush_partial(w, p2[..]);
        io_writer::clear(w);
        law(100 + n - 1, true, c1 + c2 == n + 1, io_writer::is_empty(w) && p1[0] == 'A');
    }
}
