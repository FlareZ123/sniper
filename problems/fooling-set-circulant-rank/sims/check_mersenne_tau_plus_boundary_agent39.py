#!/usr/bin/env python3
"""Exact rational regression for the repaired tau=+ boundary-mean step."""
from fractions import Fraction
from math import isqrt


def is_prime(n):
    if n < 2:
        return False
    return all(n % d for d in range(2, isqrt(n) + 1))


# Enumerate the complete odd prime-power list P=p^a<128, a>=2, and
# independently evaluate the q=127 rank formula on every case.
cases = []
for p in range(3, 128, 2):
    if not is_prime(p):
        continue
    P, a = p * p, 2
    while P < 128:
        rank = 128 + 127 * P - p ** (a - 2)
        cases.append((P, p, a, rank))
        P *= p
        a += 1
expected = [
    (9, 3, 2, 1270),
    (25, 5, 2, 3302),
    (27, 3, 3, 3554),
    (49, 7, 2, 6350),
    (81, 3, 4, 10406),
    (121, 11, 2, 15494),
    (125, 5, 3, 15998),
]
assert sorted(cases) == expected, sorted(cases)

checked = 0
for h in range(3, 202, 2):
    c0 = Fraction(h - 1, 2 * h)
    for K in (4, 8, 16, 32, 64):
        A = Fraction(1, K)
        for n in range(1, h + 1):
            lam = Fraction(2) - Fraction(h - 1, n)
            gamma = 1 - lam
            x = Fraction(n, h) * (A + gamma)
            y = (Fraction(n) + Fraction(h - n) * A) / h
            assert h * x == n * (A + gamma)
            assert h * (y - 1) + (h - n) * (1 - A) == 0
            assert x + y == 2 * c0 + A
            assert not (0 < lam < Fraction(2, h)), (h, n, lam)
            checked += 1
print(f"q=127 exceptional prime-power cases checked: {len(cases)}")
for case in sorted(cases):
    print("rank case:", case)
print(f"exact rational boundary cases checked: {checked}")
