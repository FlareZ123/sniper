#!/usr/bin/env python3
"""Exact constant inequalities in the fixed-rank Hermite-rate proof."""
from fractions import Fraction as F
from math import comb

alpha = F(999,1000)
assert alpha**2*4*F(11,10)>F(439,100)
assert alpha**2*5>F(49,10)
for b in (F(439,100),F(49,10)):
    n=100
    upper=sum((F(comb(2*j,j), j*(j+1))/b**j for j in range(1,n+1)), F(0))
    upper+=(4/b)**(n+1)/((n+1)*(1-4/b))
    assert upper<F(1,3)
    print("negative semicircle log upper at b =",b,":",float(upper))
assert F(2,999)+F(1,3)+F(1,50)<F(3,8)
assert F(1,8)<F(2,9)
assert 3*(F(1,3)-F(1,3)**2/2)>F(7,9)
assert 4*F(11,4)*F(4,5)**4/5<1
assert 4*(F(1,3)+F(1,81))>F(11,8)
print("PASS: exact rational rate separation, ranks >=4")
