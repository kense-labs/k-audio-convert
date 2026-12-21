namespace audio_convert;

import std;
import .internal.audio_convert_core;

struct SampleConvertSpec {
    mode:   i64 = 0,
    sample: i64 = 128,
}

struct SampleConvertResult {
    ok:         bool = false,
    rc:         i64  = 0,
    out_sample: i64  = 0,
}

inline fn convert_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported_convert_mode"; }
    if rc == 2 { return "input_sample_out_of_range"; }
    return "unknown_error";
}

inline fn convert_samples(req: SampleConvertSpec&) -> SampleConvertResult {
    if req.mode != 0 && req.mode != 1 {
        return SampleConvertResult { ok: false, rc: 1, .. };
    }
    if req.mode == 0 {
        if req.sample < 0 || req.sample > 255 {
            return SampleConvertResult { ok: false, rc: 2, .. };
        }
        return SampleConvertResult { ok: true, rc: 0, out_sample: audio_convert_core::u8_to_s16(req.sample) };
    }
    if req.sample < -32768 || req.sample > 32767 {
        return SampleConvertResult { ok: false, rc: 2, .. };
    }
    return SampleConvertResult { ok: true, rc: 0, out_sample: audio_convert_core::s16_to_u8(req.sample) };
}
