#!/usr/bin/env python3
"""Exact arithmetic checks for the m >= 47 scalar reserve."""
from fractions import Fraction
from math import factorial, prod


def p(m: int) -> int:
    # h!/(h+1-m)! at h=5m-1
    return prod(range(4 * m + 1, 5 * m))


def q(m: int) -> int:
    return 4**m * m**m


assert p(47) >= q(47)
for m in range(27, 10_001):
    assert all(Fraction(5 * m + i, 4 * m + i) >= Fraction(123, 100)
               for i in range(1, 5))
    assert 5 * m * 123**4 > 11 * (m + 1) * 100**4

for m in range(27, 201):
    den = prod(4 * m + i for i in range(1, 5))
    num = prod(5 * m + i for i in range(5))
    assert p(m + 1) * den == p(m) * num

# Literal checks of the displayed scalar maximum at the boundary h=5m-1.
for m in range(47, 61):
    h = 5 * m - 1
    s = 2 * h + 1 - m
    best = 0
    for u in range(s + 1):
        z = s - u
        for t in range(m + 1):
            value = (2**m) * min(m**t * factorial(u), m**(m-t) * factorial(z))
            best = max(best, value)
    assert best <= factorial(h)

print("PASS: exact base P_47 >= Q_47 and rational recurrence inequalities for m=27..10000")
print("PASS: literal scalar maxima at h=5m-1 for m=47..60")
