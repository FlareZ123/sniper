"""Exact rational checks for constants in Agent 109's curvature argument."""
from fractions import Fraction as F

p_lower = 8 * F(7, 8) ** 4 - F(1, 5) + F(19, 20) ** 2
A_lower = 25 * F(1, 100) ** 2 - 20 * F(1, 100) + 2
B_lower = 8 * F(7, 8) ** 4 - 1
assert p_lower > 5
assert A_lower >= F(9, 5)
assert B_lower > F(18, 5)

numerator_lower = 27 * 48 * F(7, 8) * F(9, 5) * F(18, 5)
numerator_upper = 27 * 48 * 2 * 8
assert numerator_lower ** 2 > 30 ** 2 * 9 ** 5
assert numerator_upper ** 2 < 500 ** 2 * 5 ** 5

ratio_upper = F(2718, 100) / F(59, 20) ** 3
assert ratio_upper < F(11, 10)
assert 27 * 48 * 2 * 8 < 21000
assert 3500 < 4 ** 6
assert 16880 < 4 ** 8

print("PASS: exact curvature and spacing constants")
print("p lower:", p_lower, "A lower:", A_lower, "B lower:", B_lower)
print("endpoint ratio upper:", ratio_upper)
