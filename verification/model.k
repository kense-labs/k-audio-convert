import std;
import audio_convert from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sams: i64[3] = [0, 128, 300];
    for mode in 0..3 {
        for si in 0..3 {
            let sm = sams[si];
            var c = audio_convert::SampleConvertSpec { mode: mode, sample: sm };
            let res = audio_convert::convert_samples(c);
            let exp = (mode == 0 && sm <= 255) || (mode == 1);
            let exp_v = if mode == 0 { (sm - 128) * 256 } else { (sm / 256) + 128 };
            let post = if exp {
                res.rc == 0 && res.out_sample == exp_v
            } else {
                res.rc > 0 && res.out_sample == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
