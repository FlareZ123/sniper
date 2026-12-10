#!/usr/bin/env python3
"""Exact arithmetic supporting the analytic star-root proof."""
from fractions import Fraction as Q
from math import comb, factorial
def poly(m):
    c=[Q(0)]*(m+2)
    for k in range(m,-1,-1):
        c[k+1]=(Q(int(k==m))-sum(c[j]*comb(j,k)*(-1)**(j-k+1)
                    for j in range(k+2,m+2)))/(k+1)
    return c
def ev(p,x):
    y=Q(0)
    for c in reversed(p): y=y*x+c
    return y
def check():
    for m in range(1,33):
        p=poly(m)
        for t in range(m+3): assert ev(p,Q(t))==sum(j**m for j in range(1,t+1))
    assert poly(4)==[0,Q(-1,30),0,Q(1,3),Q(1,2),Q(1,5)]
    assert ev(poly(10),Q(3,5))==Q(-50188,48828125)<0
    assert Q(2*factorial(6)*2**6*53,6**7*48)<1
    assert Q(25,48)<1
    assert Q(5*6*7*8,4**4)*Q(43,53)>1
    assert Q(6*7*8*9,7**4)*Q(48,53)>1
    assert Q(11*12*13*14,7**4)*Q(43,53)>1
    print('PASS: exact 32-polynomial finite-difference checks and all scalar base bounds')
    print('S_10(3/5)=',ev(poly(10),Q(3,5)))
if __name__=='__main__': check()
