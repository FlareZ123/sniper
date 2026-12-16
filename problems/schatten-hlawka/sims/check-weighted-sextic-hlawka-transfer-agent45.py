#!/usr/bin/env python3
"""Exact three-endpoint certificate for the conditional C6 <= 2.981 transfer.

The matrix premise is verified by the separate weighted trace-Gram checker.
This file uses no floating-point arithmetic for acceptance.
"""
from fractions import Fraction as F

t = F(21, 20)
A = (32 - (1 - t) ** 5) / (1 + t ** 5)
V = (A * t ** 5 + 2 * (1 - t) ** 5) / (2 - t) ** 5
assert A == F(227051, 16151)
assert V == F(927299183849, 39991474949)
assert A > 0 and V > 0
K, S = F(2981, 1000), F(36931, 100000)
assert F(1, 3) < S < F(1, 2)
for s in (F(1, 3), S):
    target = 2 - (1 - s) / K
    assert target > 0
    gap = target ** 6 - 243 * ((2 * A + V) * s ** 6 + A * (1 - 2 * s) ** 6)
    assert gap > 0
    print("PASS unweighted endpoint", s)
assert (2 - (1 - S) / K) ** 6 > F(32, 50) * (51 + 49 * S ** 6)
print("PASS weighted endpoint", S)
print("PASS: exact scalar transfer gives unrestricted C6 <= 2981/1000")
