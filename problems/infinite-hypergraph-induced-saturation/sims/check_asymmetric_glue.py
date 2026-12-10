#!/usr/bin/env python3
"""Exhaustive crossing-type check for J, no external dependencies."""
from itertools import combinations, product

T = list(combinations(range(5), 3))
E = {(0,3,4), (1,2,3), (1,3,4), (2,3,4)}
R, N = {0,3,4}, {1,2}

def prescribed(t):
    o, n = t.count(-1), sum(x in N for x in t)
    if o and n:
        if o == 2: return 1
        if n == 2: return 0
        r = next(x for x in t if x in R)
        x = next(x for x in t if x in N)
        return int((r,x) in {(0,2),(3,1),(4,1)})
    if o: return None
    return int(len(set(t))==3 and tuple(sorted(t)) in E and set(t)!=R)

L = [f for f in product(range(-1,5), repeat=5)
     if -1 in f and any(x in N for x in f)
     and all(f.count(r)<=1 for r in R)]
sizes = [len(L)]
for t in T:
    L = [f for f in L
         if prescribed([f[i] for i in t]) in (None, int(t in E))]
    sizes.append(len(L))
assert sizes == [2490,1740,1246,918,654,488,165,76,20,2,0]
assert not L
print("PASS", sizes)
