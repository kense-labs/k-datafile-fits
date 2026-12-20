import std;
import datafile_fits from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ends: const bool[2] = [false, true];
    let bps:  const i64[4]  = [8, 16, 24, -64];
    let nxs:  const i64[2]  = [-1, 2];
    for ei in 0..2 {
        for bi in 0..4 {
            for ni in 0..2 {
                let exp = ends[ei] && bps[bi] != 24 && nxs[ni] >= 0;
                let r = datafile_fits::read_hdu(true, ends[ei], bps[bi], nxs[ni]);
                let abp = if bps[bi] < 0 { -bps[bi] } else { bps[bi] };
                let post = if exp { r.rc == 0 && r.bytes_per_pixel == abp / 8 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
