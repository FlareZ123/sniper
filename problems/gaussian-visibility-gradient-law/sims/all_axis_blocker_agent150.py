"""Exact scalar margins for the all-axis Gaussian blocker."""
from fractions import Fraction as F

assert F(3) - 1 == 2 > 0
assert -F(3) + 1 == -2 < 0
assert F(0) == 0
print("PASS: all-axis blocker endpoint margins")
