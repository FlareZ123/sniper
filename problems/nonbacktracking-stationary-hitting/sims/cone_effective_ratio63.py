#!/usr/bin/env python3
"""Exact rational ledger for the explicit universal cubic cutoff X >= 10^22.

Standard library only.  The manuscript proves analytic continuation,
Cauchy's estimate, and graph implications.  This verifies the constants.
"""

from fractions import Fraction as Q

r = Q(1, 1000)
r0 = Q(1, 10000)
X0 = 10 ** 22
assert 1 / (1 - 3 * r) < 2
assert (1 + 4 * r) / ((Q(1, 21) - r) * (1 - 3 * r)) < 24
assert 2 * (1 + 4 * r) / (Q(3, 8) - 4 * r) < 6
assert 1 / (1 - 3 * r) < 2       # Gi
assert 1 / (1 - 25 * r) < 2      # Go
assert 1 / (1 - 4 * r) < 2       # ci
assert 1 / (1 - 48 * r) < 2      # co
assert 1 / (1 - 26 * r) < 2      # c
assert 4 / (1 - 4 * r) < 5      # |ci-1| / |n|
assert 26 / (1 - 26 * r) < 27   # |c-1| / |n|
assert 48 / (1 - 48 * r) < 51   # |co-1| / |n|
assert (Q(23, 4) + r) / (1 - 4 * r) < 6
assert 2 + 5 + Q(5, 4) * 27 < 41
assert 2 + Q(3, 4) * 27 + 2 * (6 * 2 + Q(15, 16) * 51) < 142
assert 1 - 41 * r0 > Q(1, 2)
assert Q(1, 21) - 142 * r0 > Q(1, 42)

# A, D, U and subsequent absolute-value estimates, divided by |n|.
assert 1 / (1 - 3 * r) ** 2 < 2
assert 4 / (1 - r) < 5
assert (1 + 2 * r) * 6 / (1 - 6 * r) < 7
assert 2 + 2 + 5 * r + 7 < 12
assert (1 + 3 * r) * (3 + 12 * r / (1 - 6 * r)) < 4
assert (1 + 2 * r) / (1 - 6 * r) + 9 * r < 3
assert 2 + 12 == 14
assert 4 + 3 + 12 + 24 * r < 20
assert 20 + (1 + 2 * r) * 14 < 35
assert Q(4) / (Q(1, 42) * Q(1, 2) ** 2) == 672
assert 35 + 1344 * r0 < 36
assert (14 + Q(3, 25) * 36) * r0 < 20 * r0 < 1
print("PASS: analytic-disk denominator and absolute-value constants")

assert Q(1, 35) * Q(1, 4) / (2 * 3 ** 4) == Q(1, 22680)
assert Q(1, 35) / (4 * 3 ** 3) == Q(1, 3780)
assert Q(1, 35) * Q(1, 4) ** 2 / (4 * 3 ** 3) == Q(1, 60480)
assert Q(1, 22680) > Q(1, 100000)
assert 2 * Q(1, 60480) > Q(1, 100000)
assert Q(15, 247) - Q(3, 50) == Q(9, 12350)
leading = Q(1, 100000) * Q(9, 12350)
assert leading == Q(9, 1235000000) > Q(1, 2 * 10 ** 8)
assert Q(1, X0) < r0 / 2
tail = 2 / (r0 ** 3 * X0)
assert tail == Q(2, 10 ** 10) < Q(1, 2 * 10 ** 8)
print("PASS: positive quadratic margins dominate full Cauchy tails at X=10^22")

assert Q(140, 99) ** 2 < 2
cover_gap = 1 - Q(280, 297) * Q(2496, 2501)
assert cover_gap == Q(14639, 247599)
M = 3 * 2 ** 49 - 2
assert M == 1688849860263934
assert X0 > M
assert 10847 * X0 > 742797 * M
assert cover_gap / (1 - Q(M, X0)) < Q(3, 50)
print("PASS: explicit radius-49 weighted cover contradicts gap > 3/50")
print("Universal sufficient cutoff X0 =", X0)
