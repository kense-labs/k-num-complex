import std;
import num_complex from "..";
import math;
fn main() {
    let x = num_complex::Complex { re: 3.0, im: 4.0 }; var out = num_complex::Complex { .. };
    assert(num_complex::magnitude(x) == 5.0 && num_complex::complex_mul(x, num_complex::conjugate(x), true, out) == 0 && out.re == 25.0 && out.im == 0.0);
    let scale = num_complex::Complex { re: 1.5, .. }; let v = num_complex::Complex { re: 16777215.0, .. };
    assert(num_complex::complex_diagnostic(num_complex::complex_mul(v, scale, true, out)) == "inexact" && out.re == 25.0);
    assert(num_complex::complex_mul(v, scale, false, out) == 0 && out.re == 25165822.0);
    let huge = num_complex::Complex { re: 3.0e38, .. }; assert(num_complex::complex_mul(huge, scale, false, out) == 2 && out.re == 25165822.0);
    let tiny = num_complex::Complex { re: 1.401298464324817e-45, .. };
    assert(num_complex::complex_mul(tiny, tiny, true, out) == 3);
    var replay = num_complex::Complex { .. }; assert(num_complex::complex_mul(x, num_complex::conjugate(x), true, replay) == 0 && replay.re == 25.0);
    print("E2E OK");
}
