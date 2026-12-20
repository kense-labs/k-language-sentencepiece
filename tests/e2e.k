import std;
import language_sentencepiece from "..";

fn main() {
    let r = language_sentencepiece::encode_text("hi 世界", 6);
    assert(r.ok && r.spaces_marked == 1 && r.total_bytes == 9 && r.pieces >= 2);

    let bad = language_sentencepiece::encode_text("hello", 2);
    assert(!bad.ok && bad.rc == 1);
    assert(language_sentencepiece::sentencepiece_diagnostic(bad.rc) == "max_piece must be in 3..32 bytes");

    let r4 = language_sentencepiece::encode_text("😀", 6);
    assert(r4.ok && r4.pieces == 1 && r4.total_bytes == 4);
    let trunc: u8[2] = [240, 159];
    let b2 = language_sentencepiece::encode_text(trunc[..], 6);
    assert(!b2.ok && b2.rc == 2);
    assert(language_sentencepiece::sentencepiece_diagnostic(0) == "ok");
    assert(language_sentencepiece::sentencepiece_diagnostic(2) == "truncated UTF-8 byte sequence");
    print("E2E OK");
}
