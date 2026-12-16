#!/usr/bin/env python3
"""Exact arithmetic checks for weighted-subcubic-agent70.md."""
from fractions import Fraction as F

D = F(4, 3) * F(7, 8)**4
assert F(3, 4) < D < 1
assert D**33 < F(81, 100)**37
assert F(7, 8)**33 * 3**4 < 1
assert F(3, 4) * F(1875, 1024) > 1
assert F(3, 2) / (1 - F(81, 100)) < 8
assert F(28, 27) * F(3, 4)**2 == F(7, 12)
m = 1267
assert (8*(m+1))**74 * 7**m < 12**m
assert F(m+2, m+1)**74 * F(7, 12) < 1
assert F(3, 2) * F(1024, 1875) < 1
assert F(4, 5)**12 * 3**4 * F(1024, 1875)**3 < 1
print("PASS: weighted maximal-independent-set cutoff 1267 and negative-offset bound")
