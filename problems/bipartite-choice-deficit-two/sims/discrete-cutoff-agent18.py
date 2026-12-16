#!/usr/bin/env python3
"""Exact rational constants for the discrete splitting proof at s >= 81."""
from fractions import Fraction as F
from math import factorial

e_lo = sum((F(1, factorial(n)) for n in range(12)), F())
e_hi = e_lo + F(1, factorial(12)) / (1 - F(1, 13))
assert F(367, 1000) < 1 / e_hi < 1 / e_lo < F(368, 1000)
assert F(135, 1000) < 1 / e_hi**2 < 1 / e_lo**2 < F(136, 1000)
t0 = F(1, 81)
a, A, b, B = F(367, 1000), F(368, 1000), F(135, 1000), F(136, 1000)
upper = A / (1-t0) - 2*b*(1-t0) + B/(1-4*t0)
assert upper == F(287593,1155000) < F(1,4)
assert t0/(a-B) < F(6,25)**2
assert F(1,4)/b == F(50,27) < 2

def kappa(m, z=F(0)):
    ell = m/(2*(1-m))
    return a*(1-ell)-B/(1-z-m)*(1+3*ell)

assert kappa(F(6,25), t0) == F(73688,1797875) > F(1,25)
assert kappa(F(6,25)) == F(2046,45125) > F(1,25)
G = 2*B/(1-4*t0)
assert G == F(2754,9625) < F(29,100)
assert 2*G/F(1,25) < 16
assert kappa(6*t0) == F(14673,78125) > F(9,50)
assert 2*F(9,50) > G
assert kappa(3*t0) == F(142341,676000) > F(1,5)
ext = b*(1-3*t0/(1-3*t0))*(1-5*t0)
assert ext == F(19,156) > F(3,25)
assert F(1,5)+ext > G
assert 1-4*t0 > 0

def U(s):
    return s**s - 2*(s-1)**s + (s-2)**s + s*(s-2)**(s-2)
for s in range(81,300):
    assert 400*U(s)<161*s**s
assert F(1849,4624)+F(3,8*299)+F(1,1200)<F(161,400)
print('PASS: e-bounds; exact splitting constants; overlap exclusion; D <= 14 -> D <= 2; exterior exclusion; 219 structural-gap comparisons and tail.')
