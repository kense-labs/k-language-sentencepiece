import std;
import language_sentencepiece from "..";

fn main() {
    let r = language_sentencepiece::encode_text("hi 世界", 6);
    assert(r.ok && r.spaces_marked == 1 && r.total_bytes == 9 && r.pieces >= 2);

    let bad = language_sentencepiece::encode_text("hello", 2);
    assert(!bad.ok && bad.rc == 1);
    assert(language_sentencepiece::sentencepiece_diagnostic(bad.rc) == "max_piece must be in 3..32 bytes");
    print("E2E OK");
}
