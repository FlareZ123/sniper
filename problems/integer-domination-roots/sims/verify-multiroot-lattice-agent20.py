#!/usr/bin/env python3
"""Exact compact verification of multi-attachment domination-root certificates."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import gcd
import sys

def prime_exponents(n):
    assert n>0
    exps=Counter();p=2
    while p*p<=n:
        while n%p==0:exps[p]+=1;n//=p
        p=3 if p==2 else p+2
    if n>1:exps[n]+=1
    return exps

def messages(n,R,mask,m):
    assert n>=1 and 0<R<1<<n
    pairs=list(combinations(range(n),2));assert 0<=mask<1<<len(pairs)
    nb=[{v} for v in range(n)]
    for i,(u,v) in enumerate(pairs):
        if mask>>i&1:nb[u].add(v);nb[v].add(u)
    V=set(range(n));boundary={v for v in V if R>>v&1};required=V-boundary
    reach={0}
    while True:
        z=set.union(*(nb[v] for v in reach))
        if z==reach:break
        reach=z
    assert reach==V
    D=T=B=0
    for k in range(n+1):
        for S in combinations(range(n),k):
            c=set().union(*(nb[v] for v in S));w=(-m)**k
            if required<=c:T+=w
            if c==V:
                D+=w
                if boundary.isdisjoint(S):B+=w
    return D,T,B

def verify(m,filename):
    rows=[tuple(map(int,l.split())) for l in open(filename) if l.strip() and not l.startswith('#')]
    E=Counter();negative=0;order=1;edges=branches=0;zeroB=False
    for k,a,b,n,R,mask in rows:
        assert k>0 and b>0 and a!=0 and gcd(a,b)==1
        D,T,B=messages(n,R,mask,m)
        assert T!=0 and Fraction(D,T)==Fraction(a,b)
        zeroB |= B==0
        if a<0:negative+=k
        for p,e in prime_exponents(abs(a)).items():E[p]+=k*e
        for p,e in prime_exponents(b).items():E[p]-=k*e
        order+=k*n;edges+=k*(mask.bit_count()+R.bit_count());branches+=k
    assert zeroB and negative%2==0
    assert {p:e for p,e in E.items() if e}==dict(prime_exponents(m))
    print(f'm={m} order={order} edges={edges} branches={branches} rows={len(rows)} exact ratio={m} D(-m)=0')
    return order,edges,branches,len(rows)
if __name__=='__main__':verify(int(sys.argv[1]),sys.argv[2])
