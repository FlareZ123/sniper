#!/usr/bin/env python3
"""Exact rational regression for the general determinant/cap balance barrier.

The analytic two-case proof is in im-results/cutoff-balance-agent50.md.
This finite test checks x^(-alpha)+x^beta >= 1 on a rational grid.
"""
from fractions import Fraction

cases = 0
for alpha in range(1, 9):
    for beta in range(1, 9):
        for numerator in range(1, 51):
            for denominator in range(1, 51):
                x = Fraction(numerator, denominator)
                assert x ** (-alpha) + x**beta >= 1, (alpha, beta, x)
                cases += 1

# Exact scaling exponent: B ~ (M r^2)^(-1) contributes r^(-2 alpha/(alpha+beta)).
# The endpoint r^(-1) is reached precisely when alpha >= beta.
for alpha in range(1, 21):
    for beta in range(1, 21):
        assert (2 * alpha >= alpha + beta) == (alpha >= beta)
        cases += 1

print(f"PASS: {cases} exact rational generalized cutoff checks")
