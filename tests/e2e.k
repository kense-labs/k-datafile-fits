import std;
import datafile_fits from "..";

fn main() {
    let h = datafile_fits::read_hdu(true, true, -32, 2);
    assert(h.ok && h.bitpix == -32 && h.naxis == 2 && h.bytes_per_pixel == 4);

    let bad = datafile_fits::read_hdu(true, true, 24, 2);
    assert(!bad.ok && bad.rc == 2);
    assert(datafile_fits::fits_diagnostic(bad.rc) == "unsupported_fits_bitpix");
    print("E2E OK");
}
