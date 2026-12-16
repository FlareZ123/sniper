#!/usr/bin/env python3
"""Exact scalar certificate for joint clique-hull lower bound alpha=6, n>=1632."""
from fractions import Fraction as F
from math import comb,isqrt

S=10**14
A={3:F(5196152,10**6),4:F(-14911689,10**6),5:F(32387016,10**6),6:F(-59859945,10**6)}

def sqrt_interval(x):
    z=isqrt(x*S*S)
    return F(z,S),F(z+(z*z<x*S*S),S)

def bound(e,c,upper):
    # Sum A_k c_k/e^(k/2), rigorously rounded outward.
    lo,hi=sqrt_interval(e)
    total=F(0)
    for k in range(3,7):
        a=A[k]*c[k]
        if k%2:
            root=lo if ((a>=0)==upper) else hi
            total+=a/(e**(k//2)*root)
        else:total+=a/e**(k//2)
    return total

# The balanced clique vectors are the extreme support points of the joint hull.
for r in range(2,7):
    e=comb(r,2);c={k:comb(r,k) for k in range(3,7)}
    assert bound(e,c,True)<=1, (r,bound(e,c,True))

# c5=n, c6=b>0, c2=b+3, c3=3n, c4=3b+1; the 5->6 AM-GM bound is n^6>=6^6*b^5.
assert 1631**6<6**6*834**5
margin=None
for b in range(1,834):
    lo,hi=0,1631
    while hi-lo>1:
        m=(lo+hi)//2
        if m**6>=6**6*b**5:hi=m
        else:lo=m
    n=hi
    assert n**6>=6**6*b**5 and (n-1)**6<6**6*b**5
    c={3:3*n,4:3*b+1,5:n,6:b}
    gap=bound(b+3,c,False)-1
    assert gap>0,(n,b,gap)
    if margin is None or gap<margin[0]:margin=gap,b,n
assert margin[0]>F(377,10**6)
print('PASS: n>=1632; 5 balanced supports; all 833 integer b cases; smallest rational margin',margin)
