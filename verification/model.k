import std;
import num_complex from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
import math;
fn main() {
    let xs = [-7, -2, 0, 1, 6]; var k = 0;
    for a in xs { for b in xs { for c in xs { for d in xs {
        let x = num_complex::Complex { re: a, im: b }; let y = num_complex::Complex { re: c, im: d }; var z = num_complex::Complex { .. };
        let rc = num_complex::complex_mul(x, y, true, z); let ac = a * c; let bd = b * d;
        let imag = (a + b) * (c + d) - ac - bd;
        law(k, true, rc == 0, z.re == (ac - bd) && z.im == imag); k += 1;
    } } } }
    let bad = [INF, NAN, 3.0e38, 1.401298464324817e-45];
    for j in 4 { for flag in 2 {
        let x = if flag == 0 { num_complex::Complex { re: bad[j] as f32, .. } } else { num_complex::Complex { im: bad[j] as f32, .. } }; let y = num_complex::Complex { re: if j == 3 { 0.5 } else { 2.0 }, .. }; var z = num_complex::Complex { re: 4.0, im: 5.0 };
        let rc = num_complex::complex_mul(x, y, true, z); let want = if j < 2 { 1 } else { if j == 2 { 2 } else { 3 } };
        law(k, false, rc == 0, rc == want && z.re == 4.0 && z.im == 5.0); k += 1;
    } }
}
