namespace datafile_fits_core;

import std;

inline fn valid_bitpix(bp: i64) -> bool {
    return bp == 8 || bp == 16 || bp == 32 || bp == -32 || bp == -64;
}
