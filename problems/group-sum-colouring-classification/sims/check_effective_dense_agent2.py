#!/usr/bin/env python3
"""Exact rational certificate for the finite cross-order spectral gaps.
Only Python's standard library. Machin's identity + alternating series.
No floating point used for any assertion.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import factorial


def atan_bounds(x, n=16):
    s = sum(((-1)**k * x**(2*k+1) / (2*k+1) for k in range(n)), Q(0))
    t = (-1)**n * x**(2*n+1) / (2*n+1)
    return min(s, s+t), max(s, s+t)


def sin_bounds(x, n=12):
    assert 0 < x < 1
    s = sum(((-1)**k * x**(2*k+1) / factorial(2*k+1) for k in range(n)), Q(0))
    t = (-1)**n * x**(2*n+1) / factorial(2*n+1)
    return min(s, s+t), max(s, s+t)


a, b = atan_bounds(Q(1,5)), atan_bounds(Q(1,239))
pi_lo, pi_hi = 16*a[0]-4*b[1], 16*a[1]-4*b[0]
assert Q(3) < pi_lo < pi_hi < Q(22,7)


def radius_intervals(h,d):
    assert d >= 3 and h % d == 0
    q = h//d
    lo = sin_bounds(pi_lo/(2*d))[0]
    hi = sin_bounds(pi_hi/(2*d))[1]
    assert 0 < lo < hi
    x, y = Q(q*q,4)/hi**2, Q(q*q,4)/lo**2
    c = 1 if q==1 else q-1
    return (x,y), (x-c,y-c)


def floor_scaled(x,s=1000000):
    return (s*x.numerator)//x.denominator


comparisons = 0
for h in (9,25,27,49,81,121):
    divs = [d for d in range(3,h+1,2) if h%d==0]
    ints = {d: radius_intervals(h,d) for d in divs}
    gap = Q(h*h)
    for d,e in combinations(divs,2):
        for (a,b) in ints[d]:
            for (c,f) in ints[e]:
                g = max(a-f,c-b)
                assert g > Q(1,200), (h,d,e,g)
                comparisons += 1
                gap = min(gap,g)
    print(h, divs, 'minimum gap >', floor_scaled(gap), '/1000000')
assert comparisons == 52
# Matveev coefficient majorant and uniform threshold arithmetic.
assert 3*30**6*3**6*8*6**4 < 2*10**16
assert 4*10**16*19+5 < 10**21//200
print('PASS',comparisons,'cross-order gaps and two integer majorants')
