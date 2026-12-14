#!/usr/bin/env python3
"""Exact verification of the ten-vertex minimal-order counterexample."""
from fractions import Fraction
from itertools import combinations, product

B=[tuple(range(1+3*i,4+3*i)) for i in range(3)]
E=set(combinations([b[0] for b in B],2))
for b in B:
    E.update(combinations(b,2))
    E.update((0,u) for u in b[:2])
x=[6]+[0]*9
best=Fraction(1000);tight=[];count=0
for q in range(1,6):
    for S in combinations(range(10),q):
        c=sum((u in S)!=(v in S) for u,v in E)
        mass=sum(x[u] for u in S)
        assert mass<=c,(S,mass,c)
        if mass==c:tight.append(S)
        best=min(best,Fraction(c,q));count+=1
assert best==Fraction(4,3)
assert set().union(*map(set,tight))==set(range(10))
assert sum(x)==6<5*best
print('n',10,'edges',len(E),'cuts',count,'h',best,'M',sum(x),'gap',5*best-sum(x),'tight',tight)
pop=int.bit_count
def profile(hub,lobes):
    p=[pop(l) for l in lobes];A=sum(bool(l&1) for l in lobes);B=sum(bool(l&2) for l in lobes)
    q=sum(p)+hub
    c=sum(t*(3-t) for t in p)+A*(3-A)+(6-A-B if hub else A+B)
    return q,c
for hub in [0,1]:
    mins={}
    for lobes in product(range(8),repeat=3):
        q,c=profile(hub,lobes)
        if 1<=q<=5:
            assert c>=6*hub and 3*c>=4*q
            mins[q]=min(mins.get(q,1000),c)
    print('hub',hub,'min by q',mins)
