#!/usr/bin/env python3
"""Finite diagnostics for the analytic marked-run separated-gap theorem."""
from itertools import product, permutations
from math import comb
from random import Random

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def conditional(n, marks, cls):
    p=[1]; s=[0]
    for i,m in enumerate(marks,1):
        P=[0]*(i+1); S=[0]*(i+1)
        for h in range(i):
            for k in range(i+1):
                yes=h<k if cls==1 else h>=k
                w=1 if m==0 else C(h if cls==1 else k,m)*yes
                P[k]+=p[h]*w
                S[k]+=(s[h]+yes*p[h])*w
        p,s=P,S
    return sum(p),sum(s)

r=Random(1394); total=0
for cls in (1,2):
    for n in range(2,9):
        for marks in product(*(range(i) for i in range(1,n))):
            p,s=conditional(n,marks,cls)
            assert 2*s>=(n-1)*p,(cls,n,marks,p,s)
            total+=1
    for n in (12,20,30):
        for _ in range(100):
            marks=[0 if r.random()<.7 else r.randrange(i) for i in range(1,n)]
            p,s=conditional(n,marks,cls)
            assert 2*s>=(n-1)*p
            total+=1
print(total,'conditional mean comparisons PASS')

count=0
for cls in (1,2):
    for n in range(2,8):
        for p in permutations(range(1,n+1)):
            h=[sum(x<y for x in p[:i]) for i,y in enumerate(p)]
            ori=[i for i in range(n-1) if (p[i]<p[i+1])==(cls==1)]
            assert ori==[i for i in range(n-1) if (h[i]<h[i+1])==(cls==1)]
            A=len(ori); mins=[min(p[i],p[i+1]) for i in ori]
            assert len(set(mins))==A
            ds=[sum(v>j for v in mins) for j in range(n+1)]
            for k in range(1,n):
                assert sum(C(d,k) for d in ds)>=C(A+1,k+1)
            count+=1
print(count,'rank/prefix comparisons PASS')
count=0
for n in range(2,81):
    for N in range(8*(n-1)+1,8*(n-1)+31):
        L=(N-1)//2
        assert N-1>=8*(n-1)
        for k in range(2,n):
            assert C(L+1,k+1)>=(N+1)*C(n-1,k)
            count+=1
print(count,'binomial threshold comparisons PASS')

for k in range(35):
    c=2*(C(26,k)-C(14,k)+C(22,k)+C(34,k)-2*C(32,k))
    if c<0:
        assert (k,c)==(3,-320)
        print('conditional rank-pair negative coefficient',k,c)
        break
else: raise AssertionError('missing obstruction')
