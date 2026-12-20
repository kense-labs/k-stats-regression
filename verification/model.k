import std;
import math;
import stats_regression from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for n in 1..4 {
        for const_x in 0..2 {
            for sl in -1..2 {
                var xs: f64[>..] = [];
                var ys: f64[>..] = [];
                for i in 0..n {
                    let x = if const_x == 1 { 1.0 } else { i * 1.0 };
                    xs.push(x);
                    ys.push((sl * 1.0) * x + 3.0);
                }
                let res = stats_regression::fit_line(xs[..], ys[..]);
                let exp = n >= 2 && const_x == 0;
                let post = if exp {
                    res.rc == 0 && abs(res.slope - (sl * 1.0)) < 1.0e-11 && abs(res.intercept - 3.0) < 1.0e-11 && abs(res.r2 - 1.0) < 1.0e-11
                } else {
                    res.rc > 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
