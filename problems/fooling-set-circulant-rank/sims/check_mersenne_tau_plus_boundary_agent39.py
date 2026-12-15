#!/usr/bin/env python3
"""Exact rational regression for the repaired tau=+ boundary-mean step."""
from fractions import Fraction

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
print(f"exact rational boundary cases checked: {checked}")
