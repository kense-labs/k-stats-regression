namespace stats_regression_core;

import std;

inline fn mean_vec(v: const f64[:], n: i64) -> f64 {
    var s = 0.0;
    for i in 0..n { s += v[i]; }
    return s / (n * 1.0);
}
