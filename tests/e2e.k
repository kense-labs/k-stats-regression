import std;
import math;
import stats_regression from "..";

fn main() {
    let xs = [1.0, 2.0, 3.0, 4.0];
    let ys = [3.0, 5.0, 7.0, 9.0];
    let r = stats_regression::fit_line(xs[..], ys[..]);
    assert(r.ok && abs(r.slope - 2.0) < 1.0e-12 && abs(r.intercept - 1.0) < 1.0e-12 && abs(r.r2 - 1.0) < 1.0e-12);

    let cx = [2.0, 2.0, 2.0];
    let cy = [1.0, 2.0, 3.0];
    let bad = stats_regression::fit_line(cx[..], cy[..]);
    assert(!bad.ok && bad.rc == 2);
    assert(stats_regression::regression_diagnostic(bad.rc) == "zero variance in predictor x");

    let x2 = [0.0, 2.0];
    let y2 = [5.0, 1.0];
    let r2 = stats_regression::fit_line(x2[..], y2[..]);
    assert(r2.ok && abs(r2.slope + 2.0) < 1.0e-12 && abs(r2.intercept - 5.0) < 1.0e-12);

    let s1 = [1.0];
    let b1 = stats_regression::fit_line(s1[..], s1[..]);
    assert(!b1.ok && b1.rc == 1);
    assert(stats_regression::regression_diagnostic(0) == "ok");
    assert(stats_regression::regression_diagnostic(1) == "need at least 2 matching pairs");
    print("E2E OK");
}
