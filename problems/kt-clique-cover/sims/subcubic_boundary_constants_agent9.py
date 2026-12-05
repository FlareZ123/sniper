#!/usr/bin/env python3
"""Exact scalar comparisons for the large-subcubic-core theorem."""
from fractions import Fraction as F

alpha = F(16, 17)
assert F(31, 16)**2 / 3 > F(19, 17)**2
assert F(3, 4096) > F(1, 37)**2
assert F(4, 3) * F(7, 8)**4 < alpha**4
assert F(3, 4) < alpha**4
C4 = 37**4 * F(3, 4) * F(19, 17)
assert C4 > max(1, F(4, 3) * F(17, 19))
assert F(17, 19)**132 * C4 < alpha**4
assert F(5, 4)**4 > F(4, 3)
j = 50000 // 132
assert j == 378
assert 3 * 132**2 * (j+1)**2 * 16**j < 17**j
assert F(j+2, j+1)**2 * alpha < 1
assert F(3, 2) * F(1024, 1875) < 1
assert F(8, 5) * F(1024, 1875) < 1
print("PASS: all 12 exact scalar comparisons for the large-core proof")
