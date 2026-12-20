import std;
import font_variable from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for w_i in 0..6 {
        for d_i in 0..4 {
            let w = if w_i == 0 { 50 } else if w_i == 1 { 100 } else if w_i == 2 { 400 } else if w_i == 3 { 650 } else if w_i == 4 { 900 } else { 1000 };
            let d = if d_i == 0 { 25 } else if d_i == 1 { 50 } else if d_i == 2 { 100 } else { 200 };
            let exp = w >= 100 && w <= 900 && d >= 50 && d <= 200;
            let r = font_variable::set_axes(w, d);
            let post = if exp {
                r.rc == 0 && r.norm_wght >= -1000 && r.norm_wght <= 1000 && r.norm_wdth >= -1000 && r.norm_wdth <= 1000 && (w != 400 || r.norm_wght == 0)
            } else {
                r.rc == 1 && r.norm_wght == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
