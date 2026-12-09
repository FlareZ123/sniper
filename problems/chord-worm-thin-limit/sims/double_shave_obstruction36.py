#!/usr/bin/env python3
"""Exact rational obstruction to the proposed symmetric double-shave roof."""
from fractions import Fraction as Q

H = Q(5671, 20000)
h = Q(549, 2000)
alpha = Q(43, 500)
heights = [H + (Q(1, 2) - H) * Q(i, 16) for i in range(17)]

def ell(a, x):
    return a * (1 - x) + x / (4 * a)

def ell_new(x):
    slope = Q(1, 4) / H - H + (H - h) / alpha
    return h + slope * x

x = Q(1, 4)
base_lines = [ell(a, x) for a in heights]
reflected_base_lines = [ell(a, 1 - x) for a in heights]
base_value = min(base_lines + reflected_base_lines)
assert base_value == ell(heights[0], x)
assert base_lines.index(base_value) == 0
assert all(ell(heights[i], 1 - x) >= base_value for i in range(17))
assert ell_new(x) > base_value
assert ell_new(1 - x) > base_value
W_quarter = min(base_value, ell_new(x), ell_new(1 - x))
assert W_quarter == Q(196480723, 453680000)
assert W_quarter == base_value

# T=(0,1/4,3/4), S=(1/4,3/4,1); interval lengths are 1/4,1/2,1/4.
kT = [Q(2, 3), Q(-1, 3), Q(0)]
kS = [Q(0), Q(1, 3), Q(-2, 3)]
fprime = [Q(1), Q(-1), Q(1)]
lengths = [Q(1, 4), Q(1, 2), Q(1, 4)]
inner = lambda a, b: sum(t * u * v for t, u, v in zip(lengths, a, b))

energy = inner(fprime, fprime)
dT = inner(kT, fprime)
dS = inner(kS, fprime)
difference = [a - b for a, b in zip(kT, kS)]
difference_norm_sq = inner(difference, difference)
assert energy == 1
assert dT == Q(1, 3)
assert dS == Q(-1, 3)
assert difference_norm_sq == Q(4, 9)

LT = (2 * h + W_quarter) / 3
LS = (W_quarter + 2 * h) / 3
pair_norm = Q(2, 3)
pair_threshold_sum = LT + LS
assert LT == LS == Q(445551043, 1361040000)
assert pair_norm - pair_threshold_sum == Q(8128957, 680520000)
assert difference_norm_sq - pair_threshold_sum**2 == Q(
    2436603493870717, 154369156800000000)
assert dT > LT and dS < -LS

# Exact area of the A98 33-line tangent polygon and the proposed two-end shave.
knots = [Q(0)]
for i in range(16):
    a, b = heights[i], heights[i + 1]
    knots.append(4 * a * b / (1 + 4 * a * b))
knots.append(Q(1, 2))
A0 = 2 * sum(
    heights[i] * (knots[i + 1] - knots[i])
    + (Q(1, 4) / heights[i] - heights[i])
      * (knots[i + 1]**2 - knots[i]**2) / 2
    for i in range(17)
)
saved = (H - h) * alpha
W_area = A0 - saved
assert saved == Q(7783, 10000000)
assert W_area < Q(418069, 1000000)

# The A36 one-end roof has only one of the two opposite thresholds below 1/3.
h36 = Q(277, 1000)
a36_left = (2 * h36 + W_quarter) / 3
a36_right = (2 * H + W_quarter) / 3
assert a36_left == Q(447819443, 1361040000)
assert a36_right == Q(151254217, 453680000)
assert a36_left < Q(1, 3) < a36_right
assert a36_left + a36_right < pair_norm

right_floor = (1 - W_quarter) / 2
assert right_floor == Q(257199277, 907360000)
assert H - right_floor == Q(82651, 907360000)

print("base U0(1/4) =", W_quarter, float(W_quarter))
print("new line at 1/4, 3/4 =", ell_new(x), ell_new(1 - x))
print("D_T f, D_S f, ||f'||^2 =", dT, dS, energy)
print("L_T = L_S =", LT, float(LT))
print("pair gap =", pair_norm - pair_threshold_sum)
print("squared pair gap =", difference_norm_sq - pair_threshold_sum**2)
print("A0 =", float(A0))
print("double-shave area =", float(W_area))
print("symmetric-class lower-bound gap =", float(Q(418069, 1000000) - W_area))
print("A36 one-end thresholds =", a36_left, a36_right)
print("right endpoint floor =", right_floor, "remaining height =", H - right_floor)
print("PASS exact central-pair obstruction")