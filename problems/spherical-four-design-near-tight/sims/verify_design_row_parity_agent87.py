#!/usr/bin/env python3
"""Rational certificate for the row-parity obstruction, no floats."""
from fractions import Fraction as F
from math import comb, isqrt

SCALE = 10**12
M = 48


def sqrt_interval(x):
    n = isqrt(x.numerator*SCALE*SCALE//x.denominator)
    lo, hi = F(n,SCALE), F(n+1,SCALE)
    assert 0 < lo and lo*lo <= x < hi*hi
    return lo, hi


def bounds(d):
    n = d*(d+3)//2+2
    h = d+3
    b = d+2
    eps = F(4*b,d*h)
    assert 0 < eps < 1
    # Fourier coefficients at m=0 and m=1 in (1-eps*cos(theta))**(-1/2).
    c = [F(0),F(0)]
    for k in range(M+1):
        a = F(comb(2*k,k),4**k)
        c[k%2] += a*eps**k*F(comb(k,k//2),2**k)
    tail = eps**(M+1)/(1-eps)
    hlo,hhi = sqrt_interval(F(h))
    alo,ahi = sqrt_interval(F(h)/(1-eps))
    dlo,dhi = sqrt_interval(1/(1-eps))
    mu_lo = n*c[0]/hhi-ahi
    mu_hi = n*(c[0]+tail)/hlo-alo
    E_hi = F(n*b,d)/hlo*(dhi-c[0]-2*c[1])
    assert 0 <= E_hi
    return n,mu_lo,mu_hi,E_hi


def verify(d,a):
    n,lo,hi,E = bounds(d)
    assert a%2 == (n-1)%2
    # [mu,mu+E_actual] lies strictly between consecutive allowed row sums.
    assert a < lo <= hi and hi+E < a+2
    return lo,hi,E


if __name__ == '__main__':
    for d,a in [(8,9),(17,33)]:
        lo,hi,E = verify(d,a)
        print(f'd={d}: exact PASS, mu in ({float(lo):.9f},{float(hi):.9f}), E <= {float(E):.9f}; open lattice gap ({a},{a+2})')
