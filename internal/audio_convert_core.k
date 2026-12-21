namespace audio_convert_core;

import std;

inline fn u8_to_s16(v: i64) -> i64 {
    return (v - 128) * 256;
}

inline fn s16_to_u8(v: i64) -> i64 {
    return (v / 256) + 128;
}
