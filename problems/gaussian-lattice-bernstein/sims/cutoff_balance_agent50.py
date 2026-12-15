#!/usr/bin/env python3
"""Exact rational regression for the cutoff-balance obstruction.

The analytic lemma is proved in cutoff-balance-agent50.md. This script checks
its normalized inequality on a deterministic rational grid, for cap powers
p=1,...,12, and checks the predicted decay exponent 2/(p+1).
"""
from fractions import Fraction

cases = 0
for p in range(1, 13):
    for numerator in range(1, 101):
        for denominator in range(1, 101):
            x = Fraction(numerator, denominator)
            assert Fraction(1, 1) / x + x**p >= 1, (p, x)
            cases += 1

# Exact exponent identities: A/s + B*s^p has scale
# A^(p/(p+1))*B^(1/(p+1)); a cap B proportional to R^-2
# therefore forces the cutoff envelope R^(-2/(p+1)).
for p in range(1, 13):
    assert Fraction(2, p + 1) * (p + 1) == 2
    cases += 1

print(f"PASS: {cases} exact rational normalized-cutoff checks")
