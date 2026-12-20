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
    print("E2E OK");
}
