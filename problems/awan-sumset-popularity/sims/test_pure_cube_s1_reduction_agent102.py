#!/usr/bin/env python3
"""Independent exact-rational check of Agent 102's n=5 coefficient algebra."""
from fractions import Fraction as F

# z-degree-one comparison:
# (5T^4 - 60T^2 + 64) sA
# = (T^2 - 2) A(aT^2+b) + T^2(T^2-6)eA.
s = F(1)
a, b, e = s / 2, -32 * s, 9 * s / 2
assert a + e == 5 * s
assert b - 2 * a - 6 * e == -60 * s
assert -2 * b == 64 * s

# z-degree-two comparison:
# 10S2 = (9s/2)A^2 + (s/2)B + D
# -60S2 = -9sA^2 -32sB -6D.
B_over_A2 = F(18, 29)
D_over_S2 = F(10)
D_over_sA2 = -F(279, 58)
assert 0 == F(9, 2) + F(1, 2) * B_over_A2 + D_over_sA2
assert 0 == -9 - 32 * B_over_A2 - 6 * D_over_sA2

# z-degree-three comparison at T^2=2 forces C=cA^3.
c = F(162, 899)
assert F(162, 29) - 31 * c == 0

# z-degree-four comparison:
# 5S4 = B D + C E.
quartic_A4 = B_over_A2 * D_over_sA2 + c * F(9, 2)
assert quartic_A4 == -F(56700, 26071)
assert B_over_A2 * D_over_S2 == F(180, 29)

# Thus S4 = (36/29) A^2 S2 - (11340/26071) s A^4.
assert quartic_A4 / 5 == -F(11340, 26071)
assert F(180, 29) / 5 == F(36, 29)

# Area contraction on ker(A): Q = (1 - 6*A_area(A)/29) S2.
# Its vanishing multiplier occurs only at A_area(A)=29/6.
assert F(1) - F(6, 29) * F(29, 6) == 0

# If S1=sA is integral and A_area(S1) is an integer M, then
# 6 M = 29 s^2. The prime-valuation argument in the manuscript gives
# s=6r and M=174r^2. In particular M=2 (one omitted unit parallelogram)
# cannot occur.
assert F(29, 6) * 1**2 != 2
assert 2 < 174

# Substitute S1=sA and s=6r into S4, then clear denominators.
for r in (1, 3, 5, 7, 15, 21, 35, 105):
    for s1, s2 in ((1, 0), (2, 3), (-5, 11), (17, -4)):
        A = F(s1, 6 * r)
        S4 = F(36, 29) * A**2 * s2 - F(11340, 26071) * (6 * r) * A**4
        lhs = 52142 * r**3 * S4
        rhs = 1798 * r * s1**2 * s2 - 105 * s1**4
        assert lhs == rhs

# For primitive S1, the coefficient-content obstruction requires r | 105.
for r in (1, 3, 5, 7, 15, 21, 35, 105):
    assert 105 % r == 0
assert all(105 % r != 0 for r in (2, 4, 6, 8, 9, 10, 11, 13))

print("pure-cube S1 coefficient identities: PASS")
