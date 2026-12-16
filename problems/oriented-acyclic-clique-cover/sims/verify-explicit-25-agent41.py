#!/usr/bin/env python3
"""Exhaustive exact certificate: C5[E5] has an orientation with A(D)=12."""
from itertools import product, combinations

m = 5
F = (1 << m) - 1
R = [(3,17,24,12,6),
     (26,13,22,11,21),
     (3,17,24,12,6),
     (26,13,22,11,21),
     (3,21,24,13,6)]
C = [tuple(sum((r[j] >> k & 1) << j for j in range(m))
           for k in range(m)) for r in R]

def chain(rows):
    return all((a & b) in (a,b) for a,b in combinations(rows,2))

B = [[x for x in range(F+1) if x.bit_count() == k] for k in range(m+1)]
P = [[[chain([r[j] & y for j in range(m) if x >> j & 1])
       for y in range(F+1)] for x in range(F+1)] for r in R]
T = [[max(y.bit_count() for x in B[k] for y in range(F+1) if p[x][y])
      for k in range(m+1)] for p in P]
assert T == [[5,5,4,3,2,1]] * 5

def triple(i,x,y,z):
    return chain([(~R[(i-1)%5][j]) & y for j in range(m) if x >> j & 1]
                 + [C[i][j] & y for j in range(m) if z >> j & 1])

nprof = npair = ntriple = 0
for s in product(range(m+1), repeat=5):
    if sum(s) != 13 or not all(s[(i+1)%5] <= T[i][s[i]] for i in range(5)):
        continue
    nprof += 1
    for x in product(*(B[k] for k in s)):
        if not all(P[i][x[i]][x[(i+1)%5]] for i in range(5)):
            continue
        npair += 1
        if all(triple(i,x[(i-1)%5],x[i],x[(i+1)%5]) for i in range(5)):
            ntriple += 1
assert nprof == 86
assert ntriple == 0
print("Profiles", nprof, "pair-compatible", npair, "triple-compatible", ntriple)
print("PASS: every 13-set contains a directed 4-cycle.")
