#!/usr/bin/env python3
"""Independent exact-rational checks of Agent109's curvature constants."""
from fractions import Fraction as F

for H in (10, 11, 17, 50, 100, 1000, 10**9):
    e = F(1, H * H)
    for j in range(101):
        v = F(7, 8) + F(j, 800)
        p = 8*v**4 - 20*e*v**2 + (1-5*e)**2
        A = 25*e**2 - 20*e + 2
        B = 8*v**4 - (1-5*e)**2
        assert 5 < p <= 9
        assert F(9, 5) < A <= 2
        assert F(18, 5) < B <= 8
        numerator = 27*48*v*A*B
        assert 30**2*p**5 < numerator**2 < 500**2*p**5
        if j == 100:
            dp = 32*v**3 - 40*e*v
            ddp = 96*v**2 - 40*e
            g2 = -176 + 27*(2*p*ddp-dp**2)/(4*(3-5*e)**3)
            target = -100*e*(27+18*e-85*e**2)/(3-5*e)**3
            assert g2 == target and -110*e <= g2 < 0

    # All-angle region: for actual centers B>0; the remaining factors
    # are uniformly positive and give the 21000/H derivative envelope.
    for j in range(101):
        v = F(1, 2) + F(j, 200)
        p = 8*v**4 - 20*e*v**2 + (1-5*e)**2
        A = 25*e**2 - 20*e + 2
        B = 8*v**4 - (1-5*e)**2
        assert p > 1 and 0 < A <= 2 and B <= 8
        if B > 0:
            numerator = 27*48*v*A*B
            assert 0 < numerator**2 < 21000**2*p**5

assert F(16880, 4**8) < 1
assert F(3500, 4**6) < 1
print("PASS: exact rational curvature bounds and determinant constants")
