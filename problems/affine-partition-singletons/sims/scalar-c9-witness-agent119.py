#!/usr/bin/env python3
"""Exact GF(17^2) graph-line witness for a scalar C9 maximal partial spread.
All lines disjoint from the retained line at infinity are graphs of F-linear
maps x -> a*x+b*x^17. Pairwise graph disjointness iff N(a-c)!=N(b-d).
Every projective extension must be disjoint from infinity, so this is exhaustive.
"""
from itertools import combinations
p=17; K=range(p*p)
def add(a,b): return (a%p+b%p)%p+p*((a//p+b//p)%p)
def sub(a,b): return (a%p-b%p)%p+p*((a//p-b//p)%p)
def mul(a,b): return (a%p*(b%p)+3*(a//p)*(b//p))%p+p*((a%p*(b//p)+a//p*(b%p))%p)
def norm(a): return ((a%p)**2-3*(a//p)**2)%p
def powk(a,n):
    z=1
    while n:
        if n&1: z=mul(z,a)
        a=mul(a,a); n//=2
    return z
U=[t for t in K if norm(t)==1]
U2=[t for t in U if powk(t,9)==1]
C=set(U); D={add(1,t) for t in U}
assert len(U)==18 and len(U2)==9 and C&D=={43,264}
lines=[(a,b) for a in (0,1) for b in U2]+[(a,0) for a in K if a not in C|D]
assert len(lines)==273
N=[[norm(sub(a,b)) for b in K] for a in K]
def disjoint(L,M): return N[L[0]][M[0]]!=N[L[1]][M[1]]
assert all(disjoint(L,M) for L,M in combinations(lines,2))
S=set(lines)
num=0
for a in K:
    for b in K:
        if (a,b) in S: continue
        num+=1
        assert not all(disjoint((a,b),L) for L in lines), (a,b)
print('PASS: 274 lines including infinity; 16 deficiency; all',num,'unselected graph lines blocked')
print('U2',U2,'intersection',sorted(C&D))
