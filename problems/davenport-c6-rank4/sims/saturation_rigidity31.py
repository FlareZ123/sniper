#!/usr/bin/env python3
"""Exact seven-factor rigidity certificate for the rectangle profile."""
from itertools import product,combinations
from math import prod
P=5

def mul(f,g):
    out={}
    for a,x in f.items():
        for b,y in g.items():
            c=tuple(i+j for i,j in zip(a,b))
            if max(c)<5:out[c]=(out.get(c,0)+x*y)%5
    return {a:x for a,x in out.items()if x}

def lin(v):return {tuple(int(i==j)for i in range(3)):x for j,x in enumerate(v)if x}
def factors(vs):
    f={(0,0,0):1}
    for v in vs:f=mul(f,lin(v))
    return f

V=[(a,b,1)for a,b in product(range(5),repeat=2)if a*b!=0 and (a+b+1)%5!=0]
assert len(V)==13
G=[factors([(1,0,0)]*a+[(0,1,0)]*b+[(0,0,1)]*c+[(1,4,1)]*d)
   for a,b,c,d in product(range(4),range(4),range(3),range(2))if a+b+c+d==5]

def good(S):
    f=factors(V[i]for i in S)
    cs={sum(v*f.get(tuple(4-a for a in m),0)for m,v in g.items())%5 for g in G}
    return len(cs)==1 and 0 not in cs

EXPECTED=(
 (0,1,2,3,7,9,12),(0,1,2,4,6,9,10),(0,1,2,5,8,11,12),(0,2,3,4,5,6,9),
 (0,2,5,6,7,8,12),(0,3,8,9,10,11,12),(0,4,7,9,10,11,12),(1,2,3,4,5,8,12),
 (1,2,4,6,7,8,9),(1,3,6,9,10,11,12),(1,5,7,9,10,11,12),(2,3,4,6,7,9,11),
 (2,3,5,7,8,10,12),(2,4,5,6,8,9,12),(2,4,6,9,10,11,12),(2,5,8,9,10,11,12),
)
if __name__=='__main__':
    goodsets=tuple(s for s in combinations(range(13),7)if good(s))
    assert goodsets==EXPECTED
    assert all(len(set(a)&set(b))!=6 for a,b in combinations(goodsets,2))
    print('PASS: 1716 seven-subsets, exactly 16 nonzero constant pairings, no one-element exchanges.')
