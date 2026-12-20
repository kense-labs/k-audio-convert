import std;
import audio_convert from "..";

fn main() {
    var c1 = audio_convert::SampleConvertSpec { mode: 0, sample: 128 };
    let r1 = audio_convert::convert_samples(c1);
    assert(r1.ok && r1.out_sample == 0);

    var c2 = audio_convert::SampleConvertSpec { mode: 1, sample: 0 };
    let r2 = audio_convert::convert_samples(c2);
    assert(r2.ok && r2.out_sample == 128);

    var bad = audio_convert::SampleConvertSpec { mode: 0, sample: 300 };
    let e = audio_convert::convert_samples(bad);
    assert(!e.ok && e.rc == 2);
    assert(audio_convert::convert_diagnostic(e.rc) == "input_sample_out_of_range");
    assert(audio_convert::convert_diagnostic(0) == "ok");
    assert(audio_convert::convert_diagnostic(1) == "unsupported_convert_mode");
    assert(audio_convert::convert_diagnostic(2) == "input_sample_out_of_range");
    assert(audio_convert::convert_diagnostic(99) == "unknown_error");
    var cov_s_1 = audio_convert::SampleConvertSpec { mode: 0, sample: -32769 };
    let cov_r_1 = audio_convert::convert_samples(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    var cov_bm = audio_convert::SampleConvertSpec { mode: 9, sample: 0 };
    let cov_e1 = audio_convert::convert_samples(cov_bm);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    var cov_s16 = audio_convert::SampleConvertSpec { mode: 1, sample: -40000 };
    let cov_e2 = audio_convert::convert_samples(cov_s16);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    print("E2E OK");
}
