#!/usr/bin/env python3
"""Independent exact-rational replay of the three-peak diameter constants.

This checks scalar margins only; the geometric proof is in
three-peak-diameter-review-agent135.md.
"""
from fractions import Fraction as F

assert F(5, 2) > F(31, 20) ** 2
assert F(5, 2) > F(9, 4)
assert F(17, 200) < F(4, 45)
assert 35 * 200**2 > (6 * 200 - 17) ** 2
assert (1 - F(17, 200)) ** 2 < 10 * F(17, 200)

# The two regimes for g(T)=2*T^(3/2)/(T^2-1).
assert F(1000, 441) < F(31, 20) ** 2
assert F(16, 15) * F(200, 183) < F(31, 20)
assert F(31, 20) * F(49, 25) > 3

# Trigonometric rational weakenings.
assert 3 * 625**2 > 1054**2  # cos(pi/12) > 24/25
assert F(1) - F(1, 2) * F(11, 126) ** 2 > F(99, 100)

X = F(8, 9) * F(31, 20)
Y = F(35, 9) * F(31, 20) ** 2
assert X == F(62, 45)
assert Y == F(6727, 720)
combined = Y + (1 + F(100, 99)) * X
assert combined == F(863381, 71280)
margin = F(98, 99) - (combined - F(100, 99)) * F(17, 200)
assert margin == F(658523, 14256000) > 0

print("PASS: exact rational checks for the three-peak diameter lemma")
print(f"final separation margin = {margin}")
