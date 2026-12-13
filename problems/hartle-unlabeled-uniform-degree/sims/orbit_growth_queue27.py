#!/usr/bin/env python3
"""Exact arithmetic for A27 full-orbit UUA growth bounds (no floats)."""
from collections import defaultdict
from fractions import Fraction as F
from math import factorial

# Rooted orbit enumerator supersolution, Section 2.
x, y = F(4, 5), F(59, 250)
cs = [F(k, 1000) for k in (257, 145, 110, 92, 82)]
for m, C in enumerate(cs, 2):
    z = x**m
    s = C*z*z/(1-z*z)
    assert 0 <= s < 3
    K = 1+s/(2*(1-s/3))
    assert y*y/(1-z)+K*C*y*z*(1+z*y/(1-z))/(1-z*z) < C
R = sum(C*x**(2*m) for m,C in enumerate(cs[:-1], 2)) + cs[-1]*x**12/(1-x*x)
b = x*y*(1+x*y/(1-x))
v = 1-x*y+R
assert 0 < v < 11
upper_exp = sum(v**i/factorial(i) for i in range(10)) + v**10/factorial(10)/(1-v/11)
assert b*upper_exp < 1
assert (2*x)**40*y**13 > 1

# Entirely analytic 3/4 queue estimate, Section 3.
assert F(7549,1000)**2 < 57
assert (77-7*F(7549,1000))/24-F(192,25289)<1
assert F(4,7)**3-F(4,7)**2+2*F(4,7)-1 == F(1,343)

# Exact forward count of the rate-four uniformized tandem queue.
L, p, q = 50, 89, 125
d = {(2,0):1, (0,1):1}
D = []
for n in range(L):
    assert sum(d.values()) == 2*4**n
    assert all(j+Q <= n+2 for j,Q in d)
    D.append(sum(a for (j,Q),a in d.items() if Q>0))
    nxt = defaultdict(int)
    for (j,Q),a in d.items():
        nxt[j+1,Q] += a
        nxt[(j-1,Q+1) if j else (j,Q)] += a
        nxt[j,max(0,Q-1)] += 2*a
    d = nxt
r = 4*q+p
numerator = p*sum(a*q**(n+1)*r**(L-n-1) for n,a in enumerate(D)) + 2*q*(4*q)**L
denominator = p*r**L
assert numerator < denominator
print('D_n:', D)
print('queue numerator:', numerator)
print('queue denominator:', denominator)
print('strict queue margin:', denominator-numerator)
print('All exact upper/lower-growth arithmetic checks passed.')
