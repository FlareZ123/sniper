#!/usr/bin/env python3
"""Exact arithmetic witnesses for the dual-Steiner matroid argument."""
from fractions import Fraction
from math import factorial, prod, comb

for s in range(4,128):
    p = prod(s*j-3 for j in range(4,s+3))
    q = s**(s-1)*factorial(s-1)
    assert (s*(s+2)*(s+3))**(s-1)*q**s > 6**(s-1)*p**s, s
for s in range(4,9):
    p = prod(s*j-2 for j in range(3,s+2))
    q = s**(s-1)*factorial(s-1)
    assert (s*(s+2))**(s-1)*q**s < 2**(s-1)*p**s, s
x = Fraction(9,8)
assert sum(x**j/factorial(j) for j in range(3)) + x**3/factorial(3)/(1-x/4) == Fraction(9091,2944) < Fraction(25,8)
assert Fraction(1,8) - Fraction(9,4*9*10) - Fraction(12,5*25) > 0
assert sum(Fraction(897,500)**j/factorial(j) for j in range(8)) > 6
assert Fraction(3,250)-Fraction(6,129)+Fraction(9,260) > 0
assert factorial(8)*sum(Fraction(7)**j/factorial(j) for j in range(14)) > 9**8
for t in range(2,10):
    L = factorial(t+1)
    for a in range(2,t+2):
        for k in [1,2]:
            s=k*L
            assert comb(s+a,a-1)%a==0
print('PASS: 129 exact finite comparisons, 5 rational certificates, design congruences.')
