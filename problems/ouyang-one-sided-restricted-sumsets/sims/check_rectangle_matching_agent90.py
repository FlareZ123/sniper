#!/usr/bin/env python3
"""Explicit graph matching obstruction; no numerical LP or search required."""
from math import comb
from itertools import combinations
R={(i,j) for i in range(8) for j in range(2)}
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def sn(a):return a if a>(0,0) else tuple(-x for x in a)
D={sn(sub(a,b)) for a,b in combinations(R,2)}
assert len(D)==22
pairs=[((4,0),(2,-1)),((4,1),(3,0)),((5,0),(1,1)),
       ((5,1),(2,0)),((6,0),(1,-1)),((6,1),(1,0)),
       ((7,0),(0,1))]
assert len({d for p in pairs for d in p})==14
for d,h in pairs:
    assert d in D and h in D
    q=next(q for q in sorted(R) if add(q,d) in R and add(q,h) in R and add(add(q,d),h) in R)
    print("EDGE",d,h,"base",q)
for m in range(16,25):
    KA=comb(m,2)-22*(m-14)
    KX=comb(m+12,2)-22*(m-2)
    if m<=21: assert KA+KX<168
    else: assert KA<19*(m-17)
S={q for q in R if add(q,(1,0)) in R}
neighbors={sn(sub(a,b)) for a,b in combinations(S,2)}
assert len(S)==14 and len(neighbors)==19 and neighbors<=D
print("RECTANGLE PASS seven disjoint edges, nineteen neighbors, m=16..24")
