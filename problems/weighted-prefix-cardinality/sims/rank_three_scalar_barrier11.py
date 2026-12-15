#!/usr/bin/env python3
"""Exact arithmetic for Agent 11's all-bias scalar rank-three obstruction."""
from collections import Counter
from fractions import Fraction as F
from math import comb

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return c

P=mul([4,-12,9],[2,8,7,6,5,4,3,2,1])
assert P==[8,8,-50,12,11,10,9,8,7,6,9]
p=F(2,3)

def check(K):
    d=[1]+[0]*(K-2)+[K-1]
    v=[s-(P[s-9] if 9<=s<=19 else 0) for s in range(K-1)]
    assert v[9:20]==[1,2,61,0,2,4,6,8,10,12,10]
    assert all(0<=x<=s+1 for s,x in enumerate(d))
    assert all(0<=x<=comb(s+2,2) for s,x in enumerate(v))
    # coefficientwise identity, with exact integer coefficients
    lhs=Counter({0:1})
    for i,x in enumerate(mul([1,-1],d)): lhs[i]-=x
    for i,x in enumerate(mul([1,-2,1],v)): lhs[i]-=x
    rhs=Counter({K:1})
    for i,x in enumerate(mul([1,-2,1],P)): rhs[i+9]+=x
    assert dict((i,x) for i,x in lhs.items() if x)==dict((i,x) for i,x in rhs.items() if x)
    c=Counter()
    for s,x in enumerate(d):c[s+1]+=2*x
    for s,x in enumerate(v):c[s+2]+=x
    R=F(4)
    for k in range(1,12): R=3*R/2-c[k]
    assert R==32 and c[12]==2
    assert R-4-2*10==8 and 2*c[12]==4
    assert p**K < p**12/24
    assert sum(F(x,4)*p**k for k,x in c.items())==1-p**K
    if K>=49: assert p**K < 8*p**9/68024448

if __name__=="__main__":
    for K in range(21,101):check(K)
    for K in (128,256,512):check(K)
    assert p**48>=8*p**9/68024448>p**49
    print("PASS: 83 scalar profiles; exact polynomial identity, direct cap-three impossibility, A59 threshold K=49")
