#!/usr/bin/env python3
"""Exact rational certificate excluding p=137,139 via 3 Fourier modes.

The analytic Weil + variance implication is in the companion manuscript.
All numerical inequalities here use fractions, no floating point.
"""
from fractions import Fraction as F
from math import factorial

A=F(6125,100000); B=F(63,1000); C=F(192,100000); D=F(255,1000000)
PI_LO=F(314159,100000); PI_HI=F(314160,100000)
M=F(20,39)

def atan_bounds(q):
    z=F(1,q)
    terms=[(-1)**j*z**(2*j+1)/ (2*j+1) for j in range(10)]
    lo=sum(terms)
    hi=lo+z**21/21
    return lo,hi

def verify_pi():
    # Machin's identity, and alternating arctan series on (0,1).
    l5,u5=atan_bounds(5); l239,u239=atan_bounds(239)
    assert PI_LO < 16*l5-4*u239
    assert 16*u5-4*l239 < PI_HI

def cos_bounds(p,k,r):
    q=(k*r)%p
    q=min(q,p-q)
    # Reduce argument to [0,pi]; cosine is decreasing there. The lower
    # Taylor bound at the upper endpoint and upper at the lower endpoint
    # remain valid since both angles are <= PI_HI < sqrt(12).
    lo=2*PI_LO*q/p; hi=2*PI_HI*q/p
    lower=sum((-1)**j*hi**(2*j)/factorial(2*j) for j in range(12))
    upper=sum((-1)**j*lo**(2*j)/factorial(2*j) for j in range(13))
    return lower,upper

def main():
    verify_pi()
    assert (F(117,10))**2 < 137
    assert A-M*(B+C+D) > F(1,36)
    for p in (137,139):
        min_gap=None
        for r in range((p+1)//2):
            c1,_=cos_bounds(p,1,r)
            _,c3=cos_bounds(p,3,r)
            c5,_=cos_bounds(p,5,r)
            gap=F(r*r,p*p)-A+B*c1-C*c3+D*c5
            assert gap>0,(p,r,gap)
            if min_gap is None or gap<min_gap[0]:min_gap=(gap,r)
        # Print a conservative rational lower bound and worst residue.
        assert min_gap[0]>F(1,100000)
        print(p,'minimum gap > 1/100000; worst residue',min_gap[1])
    print('rational variance lower bound',A-M*(B+C+D),'> 1/36')
if __name__=='__main__':main()
