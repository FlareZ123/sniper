#!/usr/bin/env python3
"""Exact rank-four thirteen-color witness; no solver dependency."""
from itertools import combinations
Q=set(range(13))
VALUES=[4, 9, 9, 11, 3, 4, 3, 7, 4, 3, 5, 2, 4, 4, 9, 5, 11, 4, 2, 9, 7, 5, 3, 7, 5, 9, 2, 7, 9, 9, 6, 3, 8, 2, 3, 9, 2, 11, 3, 2, 4, 3, 5, 9, 2, 4, 11, 2, 2, 4, 6, 2, 7, 2, 2, 11, 11, 9, 5, 7, 7, 11, 9, 6, 11, 8, 11, 11, 7, 11, 9, 9, 3, 6, 11, 7, 4, 7, 8, 3, 9, 5, 11, 3, 10, 11, 11, 5, 3, 6, 7, 7, 9, 7, 11, 6, 7, 8, 9, 3, 11, 11, 2, 11, 2, 6, 7, 2, 4, 4, 2, 8, 11, 9, 7, 9, 2, 5, 9, 7, 7, 9, 11, 11, 5, 9, 2, 2, 7, 2, 2, 6, 4, 8, 2, 6, 9, 9, 11, 3, 9, 9, 11, 2, 9, 2, 11, 8, 2, 11, 8, 2, 9, 6, 2, 5, 9, 2, 11, 6, 10, 5, 2, 10, 3, 3, 7, 3, 4, 2, 4, 8, 4, 6, 2, 4, 11, 7, 6, 11, 2, 2, 7, 4, 2, 5, 2, 11, 2, 9, 3, 4, 10, 2, 7, 7, 4, 3, 7, 2, 11, 5, 6, 5, 8, 10, 4, 2, 9, 6, 2, 5, 2, 4, 6, 5, 6, 11, 8, 2]
G=dict(zip(combinations(range(1,13),3),VALUES))
assert len(G)==220==len(VALUES)
assert all(z in Q-{0}-set(S) for S,z in G.items())

def guess(d,x,S):
    z=G[tuple(sorted((pow(d,-1,13)*(a-x))%13 for a in S))]
    return (x+d*z)%13

def hits(d,x,T):
    return sum(guess(d,x,tuple(b for b in T if b!=a))==a for a in T)

pairs=checks=0
for x,y in combinations(range(13),2):
    d=min((x-y)%13,(y-x)%13)
    assert 1<=d<=6
    pairs+=1
    for T in combinations(sorted(Q-{x,y}),4):
        assert hits(d,x,T)+hits(d,y,T)==1,(x,y,d,T)
        checks+=1
print(f'PASS {len(G)} base observations, {pairs} center pairs, {checks} common 4-sets')
