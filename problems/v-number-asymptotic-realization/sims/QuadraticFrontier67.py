#!/usr/bin/env python3
"""Exact certificate for the induced-pattern obstruction (no dependencies)."""
from itertools import combinations
V = set(range(18))
E = {tuple(map(int,e.split(','))) for e in '''0,1 0,4 0,10 0,17 1,2 1,11 2,3 2,15 3,4 3,14 3,17 5,6 5,9 5,10 5,17 6,7 6,16 7,8 7,14 8,9 8,10 8,11 9,14 9,15 9,16 10,13 10,14 10,15 11,13 11,14 11,15 11,16 11,17 12,14 12,15'''.split()}
def edges(S):
    return {e for e in E if set(e)<=S}
def antineighborhood(S):
    return V-S-{v for v in V if any(tuple(sorted((u,v))) in E for u in S)}
def independent(S):
    return not edges(S)
def induced_matching(k,S=V):
    for M in combinations(edges(S),k):
        U=set().union(*map(set,M))
        if len(U)==2*k and len(edges(U))==k:
            return M
    return None
assert len(E)==35
assert all(len(edges(set(T)))!=3 for T in combinations(V,3))
assert not induced_matching(4)
assert induced_matching(3)
cycles=[]
for T in combinations(V,5):
    S=set(T)
    if len(edges(S))==5 and all(sum(v in e for e in edges(S))==2 for v in S):
        cycles.append(S)
        assert not induced_matching(2,antineighborhood(S))
C,D=set(range(5)),set(range(5,10))
assert C in cycles and D in cycles and D<=antineighborhood(C)
assert all(edges(antineighborhood({u,v})) for u in C for v in D)
S={0,7,15}
assert independent(S) and independent(antineighborhood(S))
W={0,1,2,3,4,11,12,14,15}
assert W<=antineighborhood({5,6})
Z=[(0,2,12),(0,2,14),(0,3,12),(0,3,15),(0,14,15),(1,3,12),
   (1,3,15),(1,4,12),(1,4,14),(1,14,15),(2,4,12),(2,4,14)]
assert all(set(t)<=W and independent(set(t)) for t in Z)
assert len(Z)==len(set(Z))
assert all(sum(set(e)<=set(t) for t in Z)%2==0 for e in combinations(W,2))
T={0,2,14}
assert tuple(sorted(T)) in Z and all(not independent(T|{v}) for v in W-T)
print('PASS: 18 vertices, 35 edges,',len(cycles),'induced C5s; im=3, no C5+2K2; 25 fixed pairs fail; independent isolator of size 3; explicit nonbounding mod-2 2-cycle.')
