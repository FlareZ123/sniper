#!/usr/bin/env python3
"""Exact 531441-minor regular rank6 twelve-element 3sum basis certificate.

Binary columns are a triangle-pushout of M(K5-e), e=(3,4), and
M*(K3,3). Full component coordinate derivation in companion manuscript.
"""
from fractions import Fraction as Q
from itertools import combinations
COLUMNS=(12,4,13,5,14,6,48,16,32,49,18,35)
N=len(COLUMNS); FULL=(1<<N)-1
def rank(mask):
    piv=[0]*6
    for i,c in enumerate(COLUMNS):
        if (mask>>i)&1:
            v=c
            while v:
                j=v.bit_length()-1
                if piv[j]:v^=piv[j]
                else:piv[j]=v;break
    return sum(bool(v) for v in piv)
RANK=[rank(m) for m in range(1<<N)]
assert RANK[FULL]==6
BASES=sum(RANK[sum(1<<j for j in c)]==6
          for c in combinations(range(N),6))
assert BASES==441,BASES
g=Q(45,64);e=Q(5,16)
weights={(m,r):g**r*e**(m-r) for m in range(N+1)
         for r in range(m+1)}
best=[(Q(0),None)]*(N+1)
visited=0
for contracted in range(1<<N):
    available=FULL^contracted
    retained=available
    k0=RANK[contracted]
    while True:
        m=retained.bit_count()
        k=RANK[contracted|retained]-k0
        count=0;subset=retained
        while True:
            if subset.bit_count()==k and RANK[contracted|subset]-k0==k:
                count+=1
            if subset==0:break
            subset=(subset-1)&retained
        z=count*weights[(m,k)]
        bound=Q(1) if m==0 else g if m==1 else g*g
        assert z<=bound,(contracted,retained,count,z,bound)
        if z>best[m][0]:
            best[m]=(z,(contracted,retained,k,count))
        visited+=1
        if retained==0:break
        retained=(retained-1)&available
assert visited==3**N==531441
print("PASS: regular 12-element seed 441 bases, all 531441 minors")
for m,(z,arg) in enumerate(best):
    print(m,str(z),arg)
