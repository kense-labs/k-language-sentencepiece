namespace language_sentencepiece;

import std;
import .internal.language_sentencepiece_core;

struct SpEncode {
    ok:            bool = false,
    rc:            i64  = 0,
    pieces:        i64  = 0,
    spaces_marked: i64  = 0,
    total_bytes:   i64  = 0,
}

inline fn sentencepiece_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "max_piece must be in 3..32 bytes"; }
    return "truncated UTF-8 byte sequence";
}

inline fn encode_text(text: const u8[:], max_piece: i64) -> SpEncode {
    if max_piece < 3 || max_piece > 32 {
        return SpEncode { ok: false, rc: 1, .. };
    }
    var i:       i64 = 0;
    var pieces:  i64 = 0;
    var cur_len: i64 = 0;
    var spaces:  i64 = 0;
    while i >= 0 && i < text.len {
        let ch = text[i];
        let cl = language_sentencepiece_core::utf8_char_len(ch);
        if i + cl > text.len {
            return SpEncode { ok: false, rc: 2, .. };
        }
        if ch == 32 {
            spaces += 1;
            if cur_len > 0 { pieces += 1; cur_len = 0; }
            cur_len = 1;
        } else {
            if cur_len + cl > max_piece {
                pieces += 1;
                cur_len = cl;
            } else {
                cur_len += cl;
            }
        }
        i += cl;
    }
    if cur_len > 0 { pieces += 1; }
    return SpEncode { ok: true, rc: 0, pieces: pieces, spaces_marked: spaces, total_bytes: text.len };
}
