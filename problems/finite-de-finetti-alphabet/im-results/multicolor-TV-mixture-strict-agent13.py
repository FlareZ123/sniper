#!/usr/bin/env python3
"""Exact certificate that a two-product mixture beats every single product."""
from fractions import Fraction as F
from math import comb

x = F(5,18)
alpha = (F(2,91)-x**3)/(F(1,8)-x**3)
assert alpha == F(289,54964) and 0 < alpha < 1

tv = F(0)
for i in range(4):
    for j in range(4-i):
        h = 3-i-j
        H = F(comb(4,i)*comb(4,j)*comb(6,h),comb(14,3))
        Q = comb(3,i)*comb(3-i,j)*(
            (1-alpha)*x**(i+j)*(1-2*x)**h
            + alpha*F(1,2)**(i+j)*0**h
        )
        tv += max(H-Q,0)
assert tv == F(1683,27482)
z = F(1401,5000)
assert F(1,4)**3 < F(2,91) < z**3
lb = F(66,91)-6*z+18*z*z-18*z**3
assert lb == F(348689934381,5687500000000)
assert lb-tv == F(8347155933,122687500000000) > 0
print("TV of two-product mixture:", tv)
print("Universal single-product lower bound:", lb)
print("Certified strict gap:", lb-tv)
