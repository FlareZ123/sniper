#!/usr/bin/env python3
"""Exact symbolic replay of A140 Family 2's Q1=0, m=2 residual formulas."""
import sympy as sp

A, X, Y, W, k = sp.symbols("A X Y W k")
u, v, t, z = sp.symbols("u v t z")
a, x, y = sp.symbols("a x y")

# Root mask (1,1,0): verify the binary quartic after the stated linear change.
W = (k + 1) * X - k * A
F1 = A**4 + Y**4 - (X + Y)**4 - (W + Y)**4
A1 = (u + v) / 2
Y1 = (u - v) / 2
X1 = t - Y1
F1_uvt = sp.expand(8 * F1.subs({A: A1, Y: Y1, X: X1}))
F1_expected = v**4 + 6 * u**2 * v**2 + u**4 - 8 * t**4 - 8 * ((k + 1) * t - k * u) ** 4
assert sp.factor(F1_uvt - F1_expected) == 0

# Root mask (1,0,1): verify depressed quartic and all three negative line values.
F2 = (a - y) ** 4 + (x - y) ** 4 + y**4 - a**4 - x**4 - ((k + 1) * x - k * a) ** 4
a1 = (u + v) / 2
x1 = (u - v) / 2
y1 = z + u / 3
F2_uzv = sp.expand(F2.subs({a: a1, x: x1, y: y1}))
assert sp.factor(F2_uzv.coeff(z, 4) - 3) == 0
assert sp.factor(F2_uzv.coeff(z, 3)) == 0
assert sp.factor(F2_uzv.coeff(z, 2) - (u**2 + 3 * v**2)) == 0
assert sp.factor(F2_uzv.coeff(z, 1) - u * (u - 3 * v) * (u + 3 * v) / 9) == 0
C = sp.expand(F2_uzv.coeff(z, 0))
assert sp.factor(F2_uzv - (3 * z**4 + (u**2 + 3 * v**2) * z**2 + u * (u - 3 * v) * (u + 3 * v) * z / 9 + C)) == 0
assert sp.factor(C.subs(u, 0) / v**4 + (2 * k + 1) ** 4 / 16) == 0
assert sp.factor(C.subs(u, 3 * v) / v**4 + (k - 1) ** 4 + 15) == 0
assert sp.factor(C.subs(u, -3 * v) / v**4 + (k + 2) ** 4 + 15) == 0

# For integer k>=1, the three line constants are strictly negative.
for kval in range(1, 100):
    vals = [
        sp.Rational(-(2 * kval + 1) ** 4, 16),
        -(kval - 1) ** 4 - 15,
        -(kval + 2) ** 4 - 15,
    ]
    assert all(value < 0 for value in vals)


# Verify the centering identity used in the nonsquare lemma.
A0, B0, lam, C0, s = sp.symbols("A0 B0 lam C0 s")
shift = B0 * lam / (A0 + B0)
binary = C0 * u**4 + A0 * t**4 + B0 * (t - lam * u) ** 4
centered = sp.expand(binary.subs(t, s + shift * u))
assert sp.factor(centered.coeff(s, 3)) == 0
expected_su3 = 4 * A0 * B0 * (B0 - A0) * lam**3 / (A0 + B0) ** 2
assert sp.factor(centered.coeff(s, 1) - expected_su3 * u**3) == 0

print("PASS: quartic transformations, line constants, and nonsquare centering identity are exact")
