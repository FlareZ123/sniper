#!/usr/bin/env python3
"""Exact shifted-weight identities and balanced cubic obstruction.

Requires SymPy.  Imports the exact coefficient replay for the scalar limits.
The nonnegative completion and weighted-cover implication are proved in the
companion manuscript.  No graph or finite-profile search is performed.
"""

import sympy as S
import cone_cross_cap_asymptotic63 as asym

f, B, s0, ds = S.symbols("f B s0 ds")
tau = (f - 1) * B - s0
assert S.cancel(ds * (1 + tau / B) / (s0 + f * tau)
                - ds / ((f - 1) * B)) == 0
print("PASS: exact normalized gap of the nonnegative completion")

alpha, beta = asym.alpha, asym.beta
rho0 = S.factor(asym.previous.dstar[2] / asym.previous.s0[2])
assert S.cancel(rho0 - alpha * (1 - beta) /
                (alpha ** 2 + 2 * alpha + beta)) == 0
r = S.symbols("r")
balanced0 = S.factor(rho0.subs({alpha: r, beta: r}))
balanced_low = S.factor(asym.rho_low.subs({alpha: r, beta: r}))
balanced_high = S.factor(asym.rho_high.subs({alpha: r, beta: r}))
assert S.cancel(balanced0 - (1 - r) / (r + 3)) == 0
assert S.cancel(balanced0 - S.Rational(1, 15)
                - 4 * (3 - 4 * r) / (15 * (r + 3))) == 0
assert balanced_low.subs(r, S.Rational(1, 2)) == S.Rational(1, 6)
assert S.cancel(S.diff(balanced_low, r)
                - (r - 1) * (2 * r ** 3 + 6 * r ** 2 + 3 * r + 1)
                / (4 * r ** 2 * (r + 1) ** 2)) == 0
assert S.cancel(balanced_high - S.Rational(15, 112)
                - (3 - 4 * r) * (28 * r ** 2 + 7 * r - 5)
                / (112 * (1 + r))) == 0
t = S.symbols("t")
assert all(c > 0 for c in S.Poly(
    (28 * r ** 2 + 7 * r - 5).subs(r, t + S.Rational(1, 2)), t).all_coeffs())
assert S.Rational(15, 224) > S.Rational(1, 15)
assert S.Rational(7, 5) ** 2 < 2
print("PASS: balanced cubic normalized gap >= 1/15 > 1-2sqrt(2)/3")

# A concrete radius-22 radial quotient already beats normalized gap 1/15
# before the finite-X centering loss; the proof uses the entire radial family.
m = 23
u = [j * (m - j) for j in range(1, m)]
N = sum(x * x for x in u)
adjacent = sum(x * y for x, y in zip(u, u[1:]))
assert N == 214544
assert S.Rational(2 * adjacent, N) == S.Rational(105, 53)
assert S.Rational(140, 99) ** 2 < 2
assert S.Rational(105, 53) * S.Rational(140, 99) == S.Rational(4900, 1749)
assert S.Rational(3, 1) - S.Rational(4900, 1749) == S.Rational(347, 1749)
assert S.Rational(347, 5247) < S.Rational(1, 15)
print("PASS: exact positive radial witness and rational strict margin")
