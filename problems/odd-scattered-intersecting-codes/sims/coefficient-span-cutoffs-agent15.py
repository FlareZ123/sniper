#!/usr/bin/env python3
"""Exact arithmetic checks for the coefficient-span cutoff. No search needed."""
from fractions import Fraction as F
from math import ceil
import sys

def cutoff(q):
    L=F(q**6,(q*q-1)*(q*q-q))
    T=2*ceil(F(9,5)*L+1)
    return T+1

def main():
    # log(18/5) lower bound via positive power series.
    r=F(13,23)
    assert sum(2*r**(2*k+1)/F(2*k+1) for k in range(7))>F(23,18)
    r=F(3,7) # log(5/2)
    assert sum(2*r**(2*k+1)/F(2*k+1) for k in range(3))>F(9,10)
    # Verify algebraic exponent on a representative finite box.
    for m in range(4,51):
        for t in range(2,m-1):
            for d in range(2,min(2*t,m)+1):
                e=(m-d)*(d-1)+d*(t-1)+t*(d-m)+2*(d-2)-(d-2)*(m+3)
                assert e==-(t-1)*m+t*t-(d-t)**2-d+2
                assert -(t-1)*m+t*t==-m+4-(t-2)*(m-t-2)
                assert e<=-m+4
    expected={5:121,7:215,8:271,9:337,11:487,13:667,31:3583}
    for q,m in expected.items(): assert cutoff(q)==m
    for q in range(5,1001):
        L=F(q**6,(q*q-1)*(q*q-q))
        K=cutoff(q)-2
        assert L>=q*q and K>=F(7,2)*L
        assert 6+2*q-F(23,20)*q*q < -2
    print("Exact rational logarithm bounds, exponent identities and cutoff checks: PASS")
    for q in (map(int,sys.argv[1:]) if len(sys.argv)>1 else expected): print(q,cutoff(q))

if __name__=="__main__":
    main()
