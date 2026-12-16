#!/usr/bin/env python3
"""Exact rectangle certificate for the cubic class-order ratio obstruction.

Requires SymPy; all computations are exact rational algebra.  No finite
profile or graph enumeration is performed.
"""

import sympy as S

k, b, u, v = S.symbols("k b u v", positive=True)
rho = k * (1 - b) / (k ** 2 * b + 2 * k + 1)
assert S.cancel(S.diff(rho, b) + k * (k + 1) ** 2 /
                (k ** 2 * b + 2 * k + 1) ** 2) == 0
assert S.cancel(S.diff(rho, k) - (1 - b) * (1 - k ** 2 * b) /
                (k ** 2 * b + 2 * k + 1) ** 2) == 0
assert rho.subs({k: S.Rational(3, 5), b: S.Rational(3, 4)}) == S.Rational(15, 247)
assert rho.subs({k: S.Rational(5, 3), b: S.Rational(3, 4)}) == S.Rational(5, 77)
assert S.Rational(5, 77) > S.Rational(15, 247)

low = k * (1 + 2 * k * b) * (1 - b) ** 2 / (b * (k + 1) ** 2 * (1 + k * b))
log_derivative = k / ((1 + 2 * k * b) * (1 + k * b)) - 2 / (1 - b) - 1 / b
assert S.cancel(S.diff(low, b) / low - log_derivative) == 0
boundary = k / ((k + 1) * (k + 2))
assert S.cancel(low.subs(b, S.Rational(1, 2)) - boundary) == 0
assert S.cancel(S.diff(boundary, k) - (2 - k ** 2) /
                ((k + 1) ** 2 * (k + 2) ** 2)) == 0
assert boundary.subs(k, S.Rational(3, 5)) == S.Rational(15, 104)
assert boundary.subs(k, S.Rational(5, 3)) == S.Rational(15, 88)
assert S.Rational(15, 208) > S.Rational(15, 247)

high = k * b * (1 + 2 * k * b) * (1 - b) / ((k + 1) * (1 + k * b) * (1 + (k - 1) * b))
substitution = {k: (S.Rational(3, 5) + S.Rational(5, 3) * u) / (1 + u),
                b: (S.Rational(1, 2) + S.Rational(3, 4) * v) / (1 + v)}
denominator = (288 * (5 * u + 3) * (v + 1)
               * (45 * u * v + 40 * u + 21 * v + 24)
               * (135 * u * v + 110 * u + 87 * v + 78))
terms = {
    (3, 2): 770625, (3, 1): 996250, (3, 0): 310000,
    (2, 3): 203850, (2, 2): 1881825, (2, 1): 2179650, (2, 0): 646800,
    (1, 3): 139140, (1, 2): 1068975, (1, 1): 1195830, (1, 0): 337680,
    (0, 3): 15930, (0, 2): 145935, (0, 1): 155790, (0, 0): 36720,
}
numerator = sum(c * u ** i * v ** j for (i, j), c in terms.items())
assert len(terms) == 15 and all(c > 0 for c in terms.values())
assert S.cancel((high - S.Rational(35, 288)).subs(substitution)
                - numerator / denominator) == 0
assert high.subs({k: S.Rational(5, 3), b: S.Rational(3, 4)}) == S.Rational(35, 288)
assert S.Rational(35, 576) > S.Rational(15, 247)
assert 2 - S.Rational(348, 247) ** 2 == S.Rational(914, 61009) > 0
print("PASS: rho0 >= 15/247 throughout the order-ratio rectangle")
print("PASS: low-density Phi/2 >= 15/208")
print("PASS: 15-term exact high-density certificate Phi/2 >= 35/576")
print("PASS: uniform shifted gap >= 15/247 > 1-2sqrt(2)/3")
