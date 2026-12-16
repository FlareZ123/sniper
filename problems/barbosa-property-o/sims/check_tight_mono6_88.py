#!/usr/bin/env python3
# Exact majority-monochromaticity bound for two triples of edges through a
# common vertex, corresponding to tetrahedron blocks sharing one triple.
from itertools import permutations
P=list(permutations(range(6)))
A=[(0,i,j,4) for i,j in [(1,2),(1,3),(2,3)]]
B=[(0,i,j,5) for i,j in [(1,2),(1,3),(2,3)]]
ALL=(1<<len(P))-1
ranks=[{v:i for i,v in enumerate(p)} for p in P]
def orient_masks(s):
 return list({sum((sum(r[a]>r[b] for a,b in zip(e,e[1:]))<=1)<<i for i,r in enumerate(ranks)) for e in permutations(s)})
def mono_masks(S):
 L=[orient_masks(s) for s in S]; assert all(len(x)==24 for x in L)
 return {(a&b&c)|((ALL^a)&(ALL^b)&(ALL^c)) for a in L[0] for b in L[1] for c in L[2]}
X=mono_masks(A);Y=mono_masks(B)
assert len(X)==len(Y)==6499
assert max(x.bit_count() for x in X)==max(y.bit_count() for y in Y)==420
mx=max((x&y).bit_count() for x in X for y in Y)
print('joint max',mx,'/',len(P));assert mx==352 and mx<420
