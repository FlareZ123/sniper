#!/usr/bin/env python3
"""Exact arithmetic used in full-orbit-localization-and-degree-separation-agent27.md."""
from fractions import Fraction as F
assert F(2, 5) < F(9, 14)**2
assert F(1, 1000)/(1-F(99, 500)) < F(1, 500)
assert 7**51 < 2**151
assert 100**4900 * 1000**49 * 7**5100 < 99**4900 * 2**15100
# Uniform washout probability and lower count, valid for m>=100.
assert F(1, 2)*F(49, 10000)*F(1, 100) >= F(1, 50000)
assert F(1)/(2+F(1,100)+F(1,50)) >= F(49,100)
f = lambda c: c**3-c**2+2*c-1
assert f(F(1,2)) < 0 < f(F(4,7))
# Closed form of the dyadic second moment tail by telescoping.
for k in range(1, 100):
    C = lambda j: F(2)**(2-j)*(j*j+2*j+3)
    assert C(k)-C(k+1)==k*k*F(2)**(1-k)
print("All exact rational/integer comparisons pass.")
