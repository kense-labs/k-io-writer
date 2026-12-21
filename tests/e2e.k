import std;
import io_writer from "..";

fn main() {
    var w = io_writer::Writer { .. };
    var b: u8[6] = [0; 6];
    assert(io_writer::is_empty(w) && io_writer::available(w) == 4096);
    assert(io_writer::append_bytes(w, "abc") && io_writer::append_bytes(w, "def"));
    assert(io_writer::buffered(w) == 6 && io_writer::available(w) == 4090);
    assert(io_writer::flush_all(w, b[..3]) == -1 && io_writer::flush_all(w, b[..]) == 6 && b[..] == "abcdef");
    assert(io_writer::is_empty(w));

    assert(io_writer::append_byte(w, 'x') && io_writer::append_bytes(w, "yz12"));
    var part: u8[3] = [0; 3];
    assert(io_writer::flush_partial(w, part[..]) == 3 && part[..] == "xyz" && io_writer::buffered(w) == 2);
    assert(io_writer::flush_partial(w, part[..]) == 2 && part[..2] == "12" && io_writer::is_empty(w));
    assert(io_writer::append_bytes(w, "tmp"));
    io_writer::clear(w);
    assert(io_writer::is_empty(w));
    print("E2E OK");
}
