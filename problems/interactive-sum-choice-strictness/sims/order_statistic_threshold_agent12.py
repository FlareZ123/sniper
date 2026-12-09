#!/usr/bin/env python3
"""Exact arithmetic for the order-statistic ordinary lower bound and
sufficient interactive-strictness threshold in the accompanying proof."""
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt

@lru_cache(None)
def harmonic(p):
    return sum((F(1,i) for i in range(1,p+1)),F(0))

def ceil(x):
    return -(-x.numerator//x.denominator)

def blocks(k,d):
    a,r=divmod(d,k)
    return (k-r)*a*a+r*(a+1)*(a+1)

@lru_cache(None)
def dmin(k,b):
    lo,hi=2,max(2,isqrt(k*b)+k+1)
    while lo<hi:
        m=(lo+hi)//2
        if blocks(k,m)>b: hi=m
        else: lo=m+1
    return lo

def order_lower(p,q):
    assert p>=2 and q>=1
    return min(3*q+2*p-2,3*q+min(
        2+sum(dmin(i.bit_length()-1,b) for i in range(2,p+1))-b
        for b in range(q+1)))

def sufficient(p,q):
    assert p>=2
    H=harmonic(p)
    if q<p*p*H:return False
    for k in range(1,p.bit_length()):
        K=F(k) if k<=4 else F(4*k-1,4)
        z=(p-(1<<k)+1)**2*K
        # sqrt(q)+sqrt(z)>=2*p*sqrt(H), compared without floats.
        r=4*p*p*H-q-z
        if r<=0 or 4*q*z>=r*r:return True
    return False

def threshold(p):
    H=harmonic(p);lo=ceil(p*p*H);hi=ceil(4*p*p*H)
    assert sufficient(p,hi)
    while lo<hi:
        m=(lo+hi)//2
        if sufficient(p,m):hi=m
        else:lo=m+1
    return lo

def main():
    for p in (6,8,16,32,64,128,256,1024,4096):
        q=threshold(p)
        print(p,q,ceil(4*p*p*harmonic(p)),float(F(q)/(p*p*harmonic(p))))
        assert sufficient(p,q) and not sufficient(p,q-1)
    for p in range(6,16):
        assert 4*F((p-1)**2,p*p)>=harmonic(p)
    print('finite harmonic checks PASS')
if __name__=='__main__':main()
