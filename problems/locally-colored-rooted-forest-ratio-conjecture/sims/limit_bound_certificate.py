#!/usr/bin/env python3
"""Exact rational checks used in asymptotic-limit-below-three.md."""
from fractions import Fraction as Q
from math import comb

# Published m=3 initial forest coefficients f_0,...,f_4.
b2 = sum((Q(1), Q(1, 16), Q(2, 16**2), Q(5, 16**3), Q(14, 16**4)))
b3 = sum((Q(1), Q(1, 64), Q(2, 64**2), Q(5, 64**3), Q(14, 64**4)))
tail = sum((Q(1, 4**k) / k for k in range(2, 6)), Q(0))
assert b2 == Q(35119, 32768) and b2 > Q(107, 100)
assert b3 == Q(8518943, 8388608) and b3 > Q(203, 200)
assert tail == Q(289, 7680) and tail > Q(3, 80)

# Bernstein coefficients of P(1+z), where
# P(y)=y^7/24 +107*y^3/800 +293*y/2400 - y^2 +1.
bernstein = [
    Q(293, 2400), Q(151, 1200), Q(241, 1600), Q(163, 960),
    Q(229, 1200), Q(7, 32), Q(83, 300), Q(461, 1200),
]
assert all(x > 0 for x in bernstein)

# Verify the exact Bernstein expansion against the power basis in z.
power = [Q(0)] * 8
for j in range(8):
    power[j] += Q(comb(7, j), 24)
for j in range(4):
    power[j] += Q(107 * comb(3, j), 800)
power[0] += Q(293, 2400) + 1 - 1
power[1] += Q(293, 2400)
for j in range(3):
    power[j] -= Q(comb(2, j))

expanded = [Q(0)] * 8
for k, value in enumerate(bernstein):
    for j in range(k, 8):
        expanded[j] += (
            value * comb(7, k) * comb(7 - k, j - k) * (-1) ** (j - k)
        )
assert expanded == power

# Elementary logarithm bounds used in the proof.
ln2_lower = Q(7, 12)  # strict lower Riemann sum on [1,3/2] and [3/2,2]
ln3_lower = 1 + Q(1, 12) + Q(1, 80) + Q(1, 448)
assert ln2_lower > Q(3, 20)
assert ln3_lower > Q(35, 32)

# (1-x)^(-2)-1 <= 9x/4 on [0,1/16]:
# 1-14x+9x^2 decreases there and has minimum 41/256.
assert Q(1) - Q(14, 16) + Q(9, 16**2) == Q(41, 256) > 0

print("PASS: all rational constants, Bernstein coefficients, and polynomial identity verified.")
