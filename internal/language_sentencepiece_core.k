namespace language_sentencepiece_core;

import std;

inline fn utf8_char_len(b: u8) -> i64 {
    if b < 128 { return 1; }
    if b < 224 { return 2; }
    if b < 240 { return 3; }
    return 4;
}
