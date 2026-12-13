#!/usr/bin/env python3
"""Independent exact checker for the 40-vertex Achour counterexample."""
from itertools import combinations
from collections import deque
from math import comb

B = [(1,3),(0,7),(7,5),(2,4),(8,5),(1,6),(6,2),(8,0)]
B += [(v,9+v//3) for v in range(9)]
LOCAL = B + [(3,12)]  # virtual bridge at the port
W = [(3,1),(2,4),(0,7),(5,8),(6,11)]

def touch(e, f):
    return bool(set(e) & set(f))

def dominates_edges(choices, obligations):
    return all(any(touch(e,f) for f in choices) for e in obligations)

count = 0
for k in range(5):
    for js in combinations(range(18), k):
        count += 1
        assert not dominates_edges([LOCAL[j] for j in js], B), js
assert count == sum(comb(18,k) for k in range(5)) == 4048

def shift(edges, b):
    return [(u+12*b,v+12*b) for u,v in edges]

blocks = [shift(B,b)+[(12*b+3,37 if b<2 else 38)] for b in range(3)]
star = [(36,37),(36,38),(36,39)]
E = sum(blocks, []) + star
canon = lambda e: tuple(sorted(e))
assert len(E) == len(set(map(canon,E))) == 57
assert all(0 <= u < 40 and 0 <= v < 40 and u != v for u,v in E)

# The 17 internal obligations of each branch can be touched only by
# its own block, with the exact same incidence matrix as LOCAL.
for b, block in enumerate(blocks):
    outside = sum([z for c,z in enumerate(blocks) if c != b],[]) + star
    assert all(not touch(e,f) for e in block[:17] for f in outside)
    assert [[touch(e,f) for f in block] for e in block[:17]] == [
        [touch(e,f) for f in LOCAL] for e in B
    ]
assert all(not touch(star[2],f) for f in sum(blocks,[]))
# Each branch requires >=5 chosen edges and the central block >=1.

N = [set() for _ in range(40)]
for u,v in E:
    N[u].add(v)
    N[v].add(u)
assert max(map(len,N)) == 3
seen, q = {36}, deque([36])
while q:
    for v in N[q.popleft()] - seen:
        seen.add(v)
        q.append(v)
assert len(seen) == 40
S = {12*b+j for b in range(3) for j in (9,10,11)} | {36}
assert len(S) == 10 and all(not N[v] & S for v in S)
assert all(sum(v == s or v in N[s] for s in S) == 1 for v in range(40))
assert all(len(N[v])+1 <= 4 for v in range(40))  # every domination >=10
M = sum([shift(W,b) for b in range(3)],[]) + [(36,39)]
assert len(M) == 16 and len({v for e in M for v in e}) == 32
assert set(map(canon,M)) <= set(map(canon,E))
assert dominates_edges(M,E)
print("PASS: local subsets",count,"; n=40 m=57 Delta=3 gamma=i=10 s=16 > 15")
