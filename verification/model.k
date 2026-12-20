import std;
import language_sentencepiece from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let mps = [2, 3, 6, 32, 33];
    for mi in 0..5 {
        let mp = mps[mi];
        for ti in 0..3 {
            let txt = if ti == 0 { "" } else if ti == 1 { "a b" } else { "中文ok" };
            let res = language_sentencepiece::encode_text(txt, mp);
            let expected = mp >= 3 && mp <= 32;
            let post = if expected {
                res.rc == 0 && res.total_bytes == txt.len && (txt.len == 0 && res.pieces == 0 || txt.len > 0 && res.pieces >= 1)
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
