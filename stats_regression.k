namespace stats_regression;

import std;
import math;
import .internal.stats_regression_core;

struct LineFit {
    ok:        bool = false,
    rc:        i64  = 0,
    count:     i64  = 0,
    slope:     f64  = 0.0,
    intercept: f64  = 0.0,
    r2:        f64  = 0.0,
}

inline fn regression_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "need at least 2 matching pairs"; }
    return "zero variance in predictor x";
}

inline fn fit_line(xs: const f64[:], ys: const f64[:]) -> LineFit {
    let n = xs.len;
    if n < 2 || ys.len != n {
        return LineFit { ok: false, rc: 1, .. };
    }
    let mx = stats_regression_core::mean_vec(xs, n);
    let my = stats_regression_core::mean_vec(ys, n);
    var sxx = 0.0;
    var sxy = 0.0;
    var syy = 0.0;
    for i in 0..n {
        let dx = xs[i] - mx;
        let dy = ys[i] - my;
        sxx += dx * dx;
        sxy += dx * dy;
        syy += dy * dy;
    }
    if sxx <= 1.0e-14 {
        return LineFit { ok: false, rc: 2, count: n, .. };
    }
    let slope = sxy / sxx;
    let intercept = my - slope * mx;
    var sse = 0.0;
    for i in 0..n {
        let err = ys[i] - (intercept + slope * xs[i]);
        sse += err * err;
    }
    let r2 = if syy <= 1.0e-14 { 1.0 } else { 1.0 - sse / syy };
    return LineFit { ok: true, rc: 0, count: n, slope: slope, intercept: intercept, r2: r2 };
}
