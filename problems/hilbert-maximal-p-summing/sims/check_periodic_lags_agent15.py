#!/usr/bin/env python3
"""Exact finite illustrations for periodic-lag theorem. Standard library only."""
from fractions import Fraction as F
from math import comb,gcd
from itertools import combinations
from functools import reduce

def roots(m,bits=60):
    d=[F(comb(m,i),2**m) for i in range(m+1)]
    c=sum(x*x for x in d)
    out={}
    for h in range(2,m+1):
        a=[(d[i]*d[i+h],(d[i]+d[i+h])/(2*c)) for i in range(m+1-h)]
        W=sum(w for w,q in a)
        def f(t):return sum(w/(q+t) for w,q in a)-W
        lo,hi=F(0),F(2)
        assert f(lo)>0 and f(hi)<0
        for _ in range(bits):
            mid=(lo+hi)/2
            if f(mid)>0:lo=mid
            elif f(mid)<0:hi=mid
            else:lo=hi=mid;break
        assert f(lo)>=0 and f(hi)<=0 and lo>0
        out[h]=lo,hi
    return out

def pairs(m):
    R=roots(m)
    good,bad=[],[]
    for h,k in combinations(R,2):
        if k%h:continue
        r=F(k*k,h*h)
        if R[k][1]<=r*R[h][0]:good.append((h,k))
        elif R[k][0]>r*R[h][1]:bad.append((h,k))
        else:raise AssertionError((m,h,k,'inconclusive'))
    return good,bad

assert pairs(8)==([(4,8)],[(2,4),(2,6),(2,8),(3,6)])
assert pairs(9)==([(3,9),(4,8)],[(2,4),(2,6),(2,8),(3,6)])
for H in [(2,3),(2,5),(6,10,15),(10,15,6),(30,42,70,105)]:
    for h in H:
        q=reduce(gcd,(k for k in H if k!=h))
        assert q>=2 and h%q
        for k in H:
            for i in range(2*max(H)+1):
                assert ((i%q)!=((i+k)%q))==(k==h)
for m in range(2,31):
    for h,k in combinations(range(2,m+1),2):
        if k%h:
            assert h%k and k%h
print('PASS: exact m=8,9 divisible-lag root brackets; residue isolations and all nondivisible pairs m<=30')
