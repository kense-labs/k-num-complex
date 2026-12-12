namespace num_complex;
import std;
import math;
struct Complex { re: f32 = 0.0, im: f32 = 0.0 }
fn complex_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "nonfinite operand"; } if rc == 2 { return "overflow"; } return "inexact"; }
// A product of two finite f32 values fits exactly in f64. Recover the sum residual.
fn combine(a: f64, b: f64) -> f64, f64 {
    let s = a + b; let t = s - a; return s, (a - (s - t)) + (b - t);
}
fn complex_mul(a: Complex, b: Complex, exact: bool, out: Complex&) -> i64 {
    if !is_finite(a.re) || !is_finite(a.im) || !is_finite(b.re) || !is_finite(b.im) { return 1; }
    let x = a.re as f64; let y = a.im as f64; let u = b.re as f64; let v = b.im as f64;
    let r, dr = combine(x * u, -y * v); let i, di = combine(x * v, y * u);
    let maxval = 3.4028234663852886e38;
    if abs(r) > maxval || abs(i) > maxval || (abs(r) == maxval && r * dr > 0.0) || (abs(i) == maxval && i * di > 0.0) { return 2; }
    let real = r as f32; let imag = i as f32;
    if exact && (dr != 0.0 || di != 0.0 || real != r || imag != i) { return 3; }
    out.re = real; out.im = imag; return 0;
}
fn magnitude(a: Complex) -> f64 { return hypot(a.re as f64, a.im); }
fn conjugate(a: Complex) -> Complex { return Complex { re: a.re, im: -a.im }; }
