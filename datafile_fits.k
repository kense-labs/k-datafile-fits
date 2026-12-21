namespace datafile_fits;

import std;
import .internal.datafile_fits_core;

struct FitsHdu {
    ok:              bool = false,
    rc:              i64  = 0,
    bitpix:          i64  = 0,
    naxis:           i64  = 0,
    bytes_per_pixel: i64  = 0,
}

inline fn fits_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_simple_or_end_card"; }
    if rc == 2 { return "unsupported_fits_bitpix"; }
    return "invalid_fits_naxis";
}

inline fn read_hdu(is_simple: bool, has_end: bool, bitpix: i64, naxis: i64) -> FitsHdu {
    if !is_simple || !has_end {
        return FitsHdu { ok: false, rc: 1, .. };
    }
    if !datafile_fits_core::valid_bitpix(bitpix) {
        return FitsHdu { ok: false, rc: 2, .. };
    }
    if naxis < 0 || naxis > 999 {
        return FitsHdu { ok: false, rc: 3, .. };
    }
    let abs_bp = if bitpix < 0 { -bitpix } else { bitpix };
    return FitsHdu { ok: true, rc: 0, bitpix: bitpix, naxis: naxis, bytes_per_pixel: abs_bp / 8 };
}
