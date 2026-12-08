#!/usr/bin/env python3
"""Exact rank-four q11 three-blade strategy; stdlib only, no SAT dependency."""
from itertools import combinations
Q=set(range(11))
TABLE = [9, 6, 4, 5, 3, 7, 5, 7, 10, 9, 10, 4, 6, 6, 4, 9, 7, 2, 2, 3, 5, 7, 4, 7, 7, 7, 2, 9, 4, 4, 6, 6, 8, 4, 6, 2, 9, 4, 9, 4, 6, 5, 8, 6, 3, 10, 10, 1, 1, 8, 4, 9, 7, 1, 4, 4, 5, 9, 6, 8, 3, 4, 7, 4, 9, 5, 9, 6, 8, 2, 10, 4, 1, 10, 7, 9, 9, 4, 9, 4, 2, 1, 4, 5, 2, 9, 6, 6, 2, 8, 3, 7, 7, 8, 2, 1, 6, 6, 9, 3, 2, 10, 3, 9, 2, 6, 9, 10, 2, 2, 5, 2, 2, 5, 9, 4, 4, 9, 3, 2]
G=dict(zip(combinations(range(1,11),3), TABLE))
assert len(G)==len(TABLE)==120
for S,a in G.items():
    assert a in Q-{0}-set(S)
def base(x,S):return (x+G[tuple(sorted((b-x)%11 for b in S))])%11
def hit(x,T):return any(base(x,tuple(b for b in T if b!=a))==a for a in T)
basechecks=0
for y in [1,3]:
    for T in combinations(sorted(Q-{0,y}),4):
        assert hit(0,T) or hit(y,T)
        basechecks+=1
scales=[1,2,4]
checks=0
for x,y in combinations(range(11),2):
    found=[d for d in scales if (y-x)*pow(d,-1,11)%11 in {1,3,8,10}]
    assert found,(x,y)
    d=found[0];inv=pow(d,-1,11)
    def guess(x,S):return d*base(inv*x%11,tuple(inv*s%11 for s in S))%11
    for T in combinations(sorted(Q-{x,y}),4):
        assert any(guess(z,tuple(b for b in T if b!=a))==a for z in [x,y] for a in T)
        checks+=1
print(f'PASS {len(TABLE)} base views, {basechecks} base common four-sets, {checks} literal scaled four-sets')
