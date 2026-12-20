namespace audio_convert_core;

import std;

fn u8_to_s16(v: i64) -> i64 {
    return (v - 128) * 256;
}

fn s16_to_u8(v: i64) -> i64 {
    return (v / 256) + 128;
}
