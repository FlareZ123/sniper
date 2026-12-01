#!/usr/bin/env python3
"""Exact rational replay of the finite inequalities in the large-threshold proof."""
from fractions import Fraction as F
from math import factorial

lo, hi = F(693147, 10**6), F(693148, 10**6)
lower_log = sum(2 * F(1, 3)**(2*h+1)/(2*h+1) for h in range(8))
upper_log = lower_log + 2 * F(1, 3)**17/17/(1-F(1,9))
assert lo < lower_log < upper_log < hi
v = [F(1)]
for n in range(1, 8):
    v.append(sum(v[n-r]/factorial(r) for r in range(1, n+1)))
b = [sum(v[r]*v[n-r] for r in range(n+1)) for n in range(8)]
assert b == [F(1), F(2), F(4), F(22,3), F(77,6), F(653,30), F(6497,180), F(74141,1260)]
for n in range(8):
    d = lo**n*b[n] - (hi**(n-1)*b[n-1] if n else 0)
    assert d > F(1,4)
assert 9*F(2,3)**9 < F(1,4)
print("8 exact coefficient inequalities and analytic tail bound: PASS")
