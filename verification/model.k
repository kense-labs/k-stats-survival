import std;
import math;
import stats_survival from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for n0 in 2..5 {
        for e0 in 0..3 {
            for e1 in 0..3 {
                let ev = [e0, e1];
                let ce = [1, 0];
                let res = stats_survival::survival_curve(n0, ev[..], ce[..]);
                let exp = (e0 + 1 <= n0) && (e1 <= n0 - e0 - 1);
                let post = if exp {
                    res.rc == 0 && res.s[0] >= res.s[1] && res.s[1] >= 0.0 && res.s[0] <= 1.0
                } else {
                    res.rc == 2
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
