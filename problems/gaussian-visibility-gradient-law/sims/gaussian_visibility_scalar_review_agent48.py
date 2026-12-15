#!/usr/bin/env python3
"""Exact scalar regression for the full-rank Gaussian visibility proof."""
from fractions import Fraction as F

# Alternating Taylor enclosures used in Agent 5's manuscript.
s1_lo = F(1) - F(1, 6) + F(1, 120) - F(1, 5040)
s1_hi = s1_lo + F(1, 362880)
s2_lo = F(2) - F(8, 6) + F(32, 120) - F(128, 5040) + F(512, 362880) - F(2048, 39916800)
s2_hi = s2_lo + F(8192, 6227020800)
assert F(8414, 10000) < s1_lo < s1_hi < F(8416, 10000)
assert F(9092, 10000) < s2_lo < s2_hi < F(9094, 10000)

# Covariance entries b=3 sin(1), c=3 sin(2)/2 and determinant.
b_lo, b_hi = 3 * s1_lo, 3 * s1_hi
c_lo, c_hi = F(3, 2) * s2_lo, F(3, 2) * s2_hi
assert F(25242, 10000) < b_lo < b_hi < F(25248, 10000)
assert F(13638, 10000) < c_lo < c_hi < F(13641, 10000)

def det(b, c):
    return 27 - 6*b*b + 2*b*b*c - 3*c*c

# On the enclosing rectangle, d_b=4b(c-3)<0 and d_c=2b^2-6c>0.
assert b_lo > 0 and c_hi < 3
assert 2*b_lo*b_lo - 6*c_hi > 0
# Thus d is minimized at (b_hi,c_lo).
d_lower = det(b_hi, c_lo)
assert d_lower > F(11, 20)

# Positive eigenvalues sum to 9, so each is <=9 and
# lambda_min = det/(lambda_2 lambda_3) > (11/20)/81 = 11/1620.
assert F(11, 1620) < d_lower / 81
# AM-GM gives det(Sigma)<= (9/3)^3 = 27.

# Event cube: eps=min(1/4,a/2), a>0. For every point in the
# open cube around (0,a+1,0), x1-x0-a>0 and x2-x0-2a<0.
for a in [F(1, 1000), F(1, 10), F(1), F(10), F(1000)]:
    eps = min(F(1, 4), a / 2)
    assert 1 - 2*eps > 0
    assert 2*eps - 2*a < 0

# Spectral density (3/2)1[-1,1] has mass 3 and derivative variance 1.
assert F(3, 2) * 2 == 3
assert F(3, 2) * F(2, 3) == 1

print("PASS: exact sine enclosures, covariance determinant, eigenvalue bound, event cube, spectral normalization")
print(f"det lower bound = {d_lower} > 11/20")
print(f"lambda_min lower bound = {d_lower/81} > 11/1620")
