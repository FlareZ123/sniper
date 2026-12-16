#!/usr/bin/env python3
"""Exact piecewise cross-cap asymptotics; requires SymPy.

Imports the preceding exact truncated-series replay rather than assuming
its dstar/s1 coefficients.  No numerical evaluation is used for the proof.
"""

import sympy as S
import cone_signed_asymptotic63 as previous

alpha, beta = previous.alpha, previous.beta
one, n = previous.one, previous.n
add, sub, mul = previous.add, previous.sub, previous.mul
scale, inv, div = previous.scale, previous.inv, previous.div
times_n, scalar = previous.times_n, previous.scalar

Go = inv(sub(sub(one, previous.t), previous.v))
co = inv(sub(one, scale(previous.v, 2)))
nv0 = div(mul(add(scalar(alpha), n), add(scalar(beta), n)), previous.u)
nomega = add(add(times_n(Go), scale(previous.c, beta)), scale(mul(nv0, co), 2))
scaled_K = div(mul(previous.c, previous.c),
               mul(nomega, mul(previous.nL, previous.nL)))
K0 = S.factor(scaled_K[0])
assert S.cancel(K0 - 1 / (beta * (1 + 2 * alpha) * (1 + alpha) ** 2)) == 0

H_low = alpha * (1 - 2 * beta)
H_high = alpha * (1 - beta) * (2 * beta - 1) / beta
s2_low = S.factor(previous.s1[2] - K0 * H_low)
s2_high = S.factor(previous.s1[2] - K0 * H_high)
assert S.cancel(s2_low - alpha * (alpha + beta) /
                (beta * (1 + 2 * alpha) * (1 + alpha) ** 3)) == 0
assert S.cancel(s2_high - alpha * (1 - beta) * (1 + alpha - beta) /
                (beta ** 2 * (1 + 2 * alpha) * (1 + alpha) ** 3)) == 0

rho_low = S.factor(previous.dstar[2] / s2_low)
rho_high = S.factor(previous.dstar[2] / s2_high)
assert S.cancel(rho_low - alpha * (1 + 2 * alpha) * (1 - beta) ** 2 /
                ((alpha + beta) ** 2 * (1 + alpha))) == 0
assert S.cancel(rho_high - alpha * beta * (1 + 2 * alpha) * (1 - beta) /
                ((alpha + beta) * (1 + alpha) * (1 + alpha - beta))) == 0
assert S.cancel((rho_low - rho_high).subs(beta, S.Rational(1, 2))) == 0

r = S.symbols("r")
balanced = S.factor(rho_low.subs({alpha: r, beta: r}))
assert balanced == (r - 1) ** 2 * (2 * r + 1) / (4 * r * (r + 1))
assert S.cancel(S.diff(balanced, r) -
                (r - 1) * (2 * r ** 3 + 6 * r ** 2 + 3 * r + 1) /
                (4 * r ** 2 * (r + 1) ** 2)) == 0
assert balanced.subs(r, S.Rational(2, 5)) == S.Rational(81, 280)

# Rational isolating bracket for the balanced cubic threshold.  These tests
# compare squared positive rationals and do not call floating-point sqrt.
gap = lambda x: 3 - balanced.subs(r, x)
lower, upper = S.Rational(4948697884, 10**10), S.Rational(4948697885, 10**10)
assert gap(lower) > 0 and gap(upper) > 0
assert gap(lower) ** 2 < 8 < gap(upper) ** 2
print("PASS: exact cross-cap n^3 K and both n^2 s2 coefficients")
print("PASS: piecewise limiting spectral bound and continuity at beta=1/2")
print("PASS: balanced derivative and threshold bracket", lower, upper)
