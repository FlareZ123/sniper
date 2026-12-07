#!/usr/bin/env python3
"""Exact rational certificate for the strengthened isolated-prefix bound."""
from fractions import Fraction as F
from math import sqrt

ell = F(29, 100)
u = F(19, 25)
c = F(4, 25)
R = F(49, 100) * F(181, 200) ** 2
delta = F(63, 100) * R - c
tau = ell * delta
b0 = F(19469, 20000)
x_minus = F(58, 79)
x_plus = F(76, 63)
Aminus_100 = (2 - x_minus) ** -50 * x_minus ** -29
Aplus_100 = (2 - x_plus) ** -50 * x_plus ** -76
E4 = 1 + tau + tau**2 / 2 + tau**3 / 6 + tau**4 / 24
sqrt2_lower = F(707, 500)
B_lower = 1 - F(3, 80) / sqrt2_lower
B = 1 - 3 / (80 * sqrt(2))

assert R == F(1605289, 4000000)
assert delta == F(37133207, 400000000)
assert tau == F(1076863003, 40000000000)
assert Aminus_100 < b0**100
assert Aplus_100 < b0**100
assert E4 > 1 / b0
assert sqrt2_lower**2 < 2
assert B_lower > b0
assert F(65, 24) > F(100, 37)
assert F(3, 80) > F(15, 448)

print("R =", R, float(R))
print("delta =", delta, float(delta))
print("tau =", tau, float(tau))
print("A_minus =", float(Aminus_100) ** 0.01)
print("A_plus =", float(Aplus_100) ** 0.01)
print("b0 =", b0, float(b0))
print("B lower bound =", B_lower, float(B_lower))
print("B exact (numeric) =", float(B))
print("E4 - 1/b0 =", float(E4 - 1 / b0))
print("A_minus^100 < b0^100: PASS")
print("A_plus^100 < b0^100: PASS")
print("exp(-tau) < b0 < B: PASS")
print("e > 100/37 and old-to-new strict comparison: PASS")
print("limsup bound =", 2 * float(B) ** (1 / 16))
