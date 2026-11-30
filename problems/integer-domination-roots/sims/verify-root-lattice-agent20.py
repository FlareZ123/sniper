#!/usr/bin/env python3
"""Verify central-vertex ordinary-domination-root certificates exactly."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import gcd
import sys

def prime_exponents(n):
    assert n>0
    exps=Counter(); p=2
    while p*p<=n:
        while n%p==0: exps[p]+=1;n//=p
        p=3 if p==2 else p+2
    if n>1: exps[n]+=1
    return exps

def rooted_messages(n,r,mask,m):
    assert 1<=n and 0<=r<n
    pairs=list(combinations(range(n),2))
    assert 0<=mask<1<<len(pairs)
    neighbors=[{i} for i in range(n)]
    for i,(u,v) in enumerate(pairs):
        if mask>>i&1: neighbors[u].add(v);neighbors[v].add(u)
    V=set(range(n)); reach={r}
    while True:
        nxt=set.union(*(neighbors[v] for v in reach))
        if nxt==reach:break
        reach=nxt
    assert reach==V
    A=B=C=0
    for k in range(n+1):
        for S in combinations(range(n),k):
            covered=set().union(*(neighbors[v] for v in S))
            if covered==V:
                if r in S:A+=(-m)**k
                else:B+=(-m)**k
            elif covered==V-{r}:C+=(-m)**k
    return A,B,C

def verify(m,filename):
    rows=[tuple(map(int,l.split())) for l in open(filename) if l.strip() and not l.startswith('#')]
    total_exps=Counter(); negative=0; order=1; edges=0; branches=0; singleton=False
    for multiplicity,a,b,n,r,mask in rows:
        assert multiplicity>0 and b>0 and a!=0 and gcd(a,b)==1
        A,B,C=rooted_messages(n,r,mask,m)
        D=A+B;T=D+C
        assert T!=0 and Fraction(D,T)==Fraction(a,b)
        if a<0:negative+=multiplicity
        for p,e in prime_exponents(abs(a)).items(): total_exps[p]+=multiplicity*e
        for p,e in prime_exponents(b).items(): total_exps[p]-=multiplicity*e
        order+=multiplicity*n; edges+=multiplicity*(mask.bit_count()+1); branches+=multiplicity
        if n==1: assert A==-m and B==0 and C==1;singleton=True
    assert singleton and negative%2==0
    assert {p:e for p,e in total_exps.items() if e}==dict(prime_exponents(m))
    print(f'm={m} order={order} edges={edges} branches={branches} rows={len(rows)} exact ratio={m} D(-m)=0')
    return order,edges,branches,len(rows)
if __name__=='__main__':
    verify(int(sys.argv[1]),sys.argv[2])
