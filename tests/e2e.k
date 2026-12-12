import std;
import io_writer from "..";

fn main() {
    var w = io_writer::Writer { .. }; var b: u8[6] = [0; 6]; assert(io_writer::append_bytes(w, "abc") && io_writer::append_bytes(w, "def")); assert(io_writer::flush_all(w, b[..3]) == -1 && io_writer::flush_all(w, b[..]) == 6 && b[..] == "abcdef");
    print("E2E OK");
}
