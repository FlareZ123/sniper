#!/usr/bin/env python3
"""Exact rational regression of the weighted-difference bound for quadratic curves.

This checks the local algebra, not the analytic interpolation or the entire
Gaussian lattice Bernstein theorem. Requires only Python >= 3.9.
"""
from fractions import Fraction
from itertools import product

cases = 0
for B in range(1, 13):
    n = 20
    step = Fraction(1, 16 * B * n)
    for g0, g1 in product(range(1, B + 1), repeat=2):
        t = [Fraction(0), g0 * step, (g0 + g1) * step]
        y0, y1, y2 = (z * z for z in t)
        weighted = g0 * (y2 - y1) - g1 * (y1 - y0)
        exact = g0 * g1 * (g0 + g1) * step * step
        assert weighted == exact
        assert weighted <= Fraction(B, 32 * n * n)
        cases += 1
assert cases == 650
print(f"PASS: {cases} exact rational gap pairs, B=1..12")
