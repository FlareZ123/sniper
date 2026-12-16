#!/usr/bin/env python3
"""Exact rank-four q12 four-blade strategy; stdlib only, no SAT dependency."""
from itertools import combinations
Q=set(range(12))
TABLE = [5, 6, 7, 5, 6, 6, 10, 11, 6, 8, 9, 2, 6, 10, 10, 2, 6, 11, 8, 8, 2, 11, 8, 2, 9, 4, 3, 2, 2, 9, 4, 11, 4, 4, 10, 6, 3, 2, 3, 5, 5, 7, 4, 10, 4, 5, 11, 5, 1, 5, 10, 8, 7, 6, 7, 10, 5, 3, 9, 8, 9, 6, 1, 10, 8, 8, 9, 7, 1, 7, 8, 1, 11, 11, 8, 4, 1, 9, 7, 10, 8, 9, 1, 10, 10, 8, 2, 7, 10, 4, 4, 8, 2, 7, 10, 4, 7, 4, 7, 4, 4, 11, 8, 6, 9, 4, 4, 5, 9, 11, 10, 7, 1, 2, 2, 5, 2, 8, 8, 2, 6, 2, 1, 2, 7, 11, 7, 8, 8, 6, 10, 3, 10, 1, 2, 10, 1, 3, 1, 11, 6, 10, 1, 6, 7, 9, 5, 4, 5, 2, 3, 3, 3, 4, 5, 1, 2, 9, 6, 3, 1, 6, 10, 6, 6]
PERMS = [[0, 3, 8, 4, 1, 7, 9, 6, 10, 5, 11, 2], [4, 0, 11, 2, 1, 7, 3, 6, 5, 10, 8, 9], [6, 0, 7, 4, 5, 2, 11, 10, 8, 3, 9, 1], [4, 3, 5, 1, 11, 8, 10, 0, 6, 2, 9, 7]]
G=dict(zip(combinations(range(1,12),3), TABLE))
assert len(G)==len(TABLE)==165
for S,a in G.items():
    assert a in Q-{0}-set(S)
def base(x,S):
    return (x+G[tuple(sorted((b-x)%12 for b in S))])%12
def hit(x,T):
    return any(base(x,tuple(b for b in T if b!=a))==a for a in T)
basechecks=0
for y in [1,3]:
    for T in combinations(sorted(Q-{0,y}),4):
        assert hit(0,T) or hit(y,T)
        basechecks+=1
assert len(PERMS)==4 and all(set(p)==Q for p in PERMS)
checks=0
for x,y in combinations(range(12),2):
    found=[]
    for p in PERMS:
        X=p.index(x);Y=p.index(y)
        if (Y-X)%12 not in {1,3,9,11}:continue
        found.append(p)
    assert found,(x,y)
    p=found[0]
    inv={a:i for i,a in enumerate(p)}
    def guess(x,S):return p[base(inv[x],tuple(inv[s] for s in S))]
    for T in combinations(sorted(Q-{x,y}),4):
        assert any(guess(z,tuple(b for b in T if b!=a))==a for z in [x,y] for a in T)
        checks+=1
print(f'PASS {len(TABLE)} base views, {basechecks} base common four-sets, {checks} literal relabeled four-sets')
