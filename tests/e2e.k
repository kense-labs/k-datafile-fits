import std;
import datafile_fits from "..";

fn main() {
    let h = datafile_fits::read_hdu(true, true, -32, 2);
    assert(h.ok && h.bitpix == -32 && h.naxis == 2 && h.bytes_per_pixel == 4);

    let bad = datafile_fits::read_hdu(true, true, 24, 2);
    assert(!bad.ok && bad.rc == 2);
    assert(datafile_fits::fits_diagnostic(bad.rc) == "unsupported_fits_bitpix");

    let b1 = datafile_fits::read_hdu(false, true, -32, 2);
    assert(!b1.ok && b1.rc == 1);
    let b3 = datafile_fits::read_hdu(true, true, -32, -1);
    assert(!b3.ok && b3.rc == 3);
    assert(datafile_fits::fits_diagnostic(0) == "ok");
    assert(datafile_fits::fits_diagnostic(1) == "missing_simple_or_end_card");
    assert(datafile_fits::fits_diagnostic(3) == "invalid_fits_naxis");
    print("E2E OK");
}
