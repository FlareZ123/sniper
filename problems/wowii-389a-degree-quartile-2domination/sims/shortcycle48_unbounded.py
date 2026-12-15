#!/usr/bin/env python3
"""Exact rational replay of Agent48's all-degree conditional-cap dual.

The unbounded d>=10 conclusion is proved by the A0/A1 ratio inductions in
protected-star-q4-agent48.md. The finite sweep below is diagnostic only.
"""
from fractions import Fraction as F

p, u, v, lam = F(3, 20), F(31, 100), F(6, 25), F(9, 100)
s = 1 - p


def f1(c):
    return 1 - s**c


def f2(c):
    return f1(c) - c * p * s ** (c - 1)


def bad(c, ell, z):
    """Probability of fewer than two successes in c+ell trials."""
    return z**c * s**ell * (1 + c * (1 - z) / z + ell * p / s)


def gain(d, c, in_P):
    cap = v if in_P else u
    if c == d:  # isolated vertex in its cut side
        return min(f2(c), cap * f2(c) / f2(c - 1))
    if c == d - 1:  # leaf of a protected star
        return min(f1(c) / 2, cap * f1(c) / f1(c - 1))
    return min(cap, f1(c) / 2)  # large-star center or leaf


def signed_cost(d, c, in_P):
    is_T = int(d == 3 and c == 2)
    z = v if is_T else u
    return (
        p + s * bad(c, d - c, z) - gain(d, c, in_P)
        - lam * (int(in_P) - 2 * is_T)
    )


def admissible_types(d):
    for c in range(d // 2 + 1, d + 1):
        for in_P in (False, True):
            # Internal degree >=2 forces membership in P.
            if in_P or d - c < 2:
                yield c, in_P


weights = [max(signed_cost(d, c, r) for c, r in admissible_types(d))
           for d in range(3, 10)]
expected = [
    F(251889, 500000),
    F(50443843, 400000000),
    F(368143279, 25000000000),
    F(-250746907037, 4000000000000),
    F(-1029622609933, 8000000000000),
    F(-257731947392417, 1600000000000000),
    F(-1309567424927269, 8000000000000000),
]
assert weights == expected
assert weights[5] <= p - u and weights[6] <= p - u
assert all(weights[i] >= p - u for i in (2, 3, 4))

q = u / s
A0 = lambda c: s * q ** (c - 2) * (u + c * (1 - u)) / (p * p * (c - 1))
A1 = lambda c: q ** (c - 2) * (s * (u + c * (1 - u)) + u * p) / p
assert q * F(3, 2) == F(93, 170) < 1
assert A0(10) == F(614934437994961, 64916860376953125) < 1
assert A1(9) == F(307508487918647, 9617312648437500) < 1
assert f2(9) > u and f1(8) > 2 * u and f1(6) / 2 > v
assert lam - (u - v) == F(1, 50)
assert s * bad(6, 0, u) == F(43315905463, 4000000000000)
assert lam - (u - v) > s * bad(6, 0, u)

# Exact recurrence checks over a diagnostic range; the symbolic bounds
# A0(c+1)/A0(c), A1(c+1)/A1(c) <= 93/170 are proved in the manuscript.
for c in range(10, 1000):
    ratio0 = q * (u + (c + 1) * (1 - u)) / (u + c * (1 - u)) * F(c - 1, c)
    ratio1 = q * (s * (u + (c + 1) * (1 - u)) + u * p) / (
        s * (u + c * (1 - u)) + u * p
    )
    assert ratio0 <= F(93, 170) and ratio1 <= F(93, 170)

# Finite diagnostic sweep, not the proof of the unbounded tail.
for d in range(10, 101):
    assert max(signed_cost(d, c, r) for c, r in admissible_types(d)) <= p - u

signed_sum = sum(weights[:5]) + 3 * (p - u)
charge = s * max(2 * v, F(3, 2) * u)
assert signed_sum == F(-214209714727, 8000000000000)
assert charge == F(51, 125)
assert signed_sum + charge * F(65, 1000) == F(-2049714727, 8000000000000) < 0
assert -signed_sum / charge == F(214209714727, 3264000000000)

print("PASS: Agent48 all-degree conditional-cap dual")
print("weights d=3..9:", weights)
print("tail cap p-u:", p - u)
print("A0(10), A1(9):", A0(10), A1(9))
print("signed degree-histogram margin:", signed_sum)
print("short-cycle charge:", charge)
print("exact K/M threshold:", -signed_sum / charge)
print("clean sufficient condition: 1000*K <= 65*M")
