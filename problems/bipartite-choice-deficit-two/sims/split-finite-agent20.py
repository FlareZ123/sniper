#!/usr/bin/env python3
"""Exact finite checks for proportional splitting/overlap companion (Agent20)."""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
import math

def uniform(s):
    return s**s-2*(s-1)**s+(s-2)**s+s*(s-2)**(s-2)
for s in range(81,300):
    assert 400*uniform(s)<161*s**s
assert F(1849,4624)+F(3,8*299)+F(1,1200)==F(20840143,51846600)<F(161,400)
t=F(1,81)
assert F(68,25)/(1-t)-2+2*t+1/(1-4*t)==F(5708849,3118500)<2
print("PASS 219 finite inequalities and both rational tail constants")

def formula(s,rows):
    a,b,h=zip(*rows)
    c=[s-a[i]-b[i]-h[i] for i in range(s)]
    n=s**s-math.prod(s-a[i]-h[i] for i in range(s))-math.prod(s-b[i]-h[i] for i in range(s))+math.prod(c)
    for i in range(s):
        num=a[i]*b[i]*math.prod(c[j] for j in range(s) if j!=i)
        if num:
            den=max(a[i],b[i],*(c[j] for j in range(s) if j!=i))
            assert num%den==0
            n+=num//den
    return n

def direct(s,rows):
    bases=[set(range(i*s,(i+1)*s)) for i in range(s)]
    A=set(); D=set()
    for B,(a,b,h) in zip(bases,rows):
        v=sorted(B); A.update(v[:a]+v[a+b:a+b+h]); D.update(v[a:a+b+h])
    L=bases+[A,D]
    mins=[]
    for k in (s,s+1,s+2):
        for T0 in combinations(range(s*s),k):
            T=set(T0)
            if all(T&B for B in L) and all(any(T&B=={x} for B in L) for x in T):
                mins.append(T)
    masks=set()
    for R0 in combinations(range(s*s),s):
        R=set(R0); m=sum(1<<i for i,T in enumerate(mins) if R<=T)
        if m:masks.add(m)
    masks=sorted(masks,key=int.bit_count,reverse=True)
    keep=[]
    for m in masks:
        if not any(m&k==m for k in keep):keep.append(m)
    by=[tuple(m for m in keep if m>>i&1) for i in range(len(mins))]
    @lru_cache(None)
    def opt(rem):
        if not rem:return 0
        idx=min((i for i in range(len(mins)) if rem>>i&1),key=lambda i:len(by[i]))
        return 1+min(opt(rem&~m) for m in by[idx])
    return opt((1<<len(mins))-1)

def patterns(s):
    types=[(a,b,h) for a in range(s+1) for b in range(s-a+1) for h in range(s-a-b+1)]
    def walk(k,r,A,D,rows):
        if A==D==0:
            yield rows+[(0,0,0)]*r
            return
        if not r:return
        for i in range(k,len(types)):
            a,b,h=types[i]
            if a+h<=A and b+h<=D:
                yield from walk(i,r-1,A-a-h,D-b-h,rows+[types[i]])
    yield from walk(1,s,s,s,[])
for s in (2,3):
    checked=0
    for rows in patterns(s):
        assert formula(s,rows)==direct(s,rows),(s,rows)
        checked+=1
    print("PASS direct exact cover",s,checked,"unlabelled row patterns")
