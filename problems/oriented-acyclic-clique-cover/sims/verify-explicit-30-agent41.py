#!/usr/bin/env python3
"""Exact certificate for the 30-vertex oriented clique-cover counterexample."""
from itertools import product, combinations

m = 6
F = (1 << m) - 1
R = [sum(1 << j for j in range(m) if (i+j) % m in (0,1,3))
     for i in range(m)]
assert R == [11,37,50,25,44,22]
assert all((R[i] >> j & 1) == (R[j] >> i & 1)
           for i in range(m) for j in range(m))

def chain(rows):
    return all((a & b) in (a,b) for a,b in combinations(rows,2))

B = [[x for x in range(F+1) if x.bit_count() == k] for k in range(m+1)]
P = [[chain([R[j] & y for j in range(m) if x >> j & 1])
      for y in range(F+1)] for x in range(F+1)]
T = [max(y.bit_count() for x in B[k] for y in range(F+1) if P[x][y])
     for k in range(m+1)]
assert T == [6,6,5,3,2,2,1]

def triple(x,y,z):
    return chain([(~R[j]) & y for j in range(m) if x >> j & 1]
                 + [R[j] & y for j in range(m) if z >> j & 1])

counts = []
for s in product(range(m+1), repeat=5):
    if sum(s) < 15 or not all(s[(i+1)%5] <= T[s[i]] for i in range(5)):
        continue
    if s != max(s[i:]+s[:i] for i in range(5)):
        continue
    pair_count = triple_count = 0
    for x in product(*(B[k] for k in s)):
        if not all(P[x[i]][x[(i+1)%5]] for i in range(5)):
            continue
        pair_count += 1
        if not all(triple(x[(i-1)%5],x[i],x[(i+1)%5]) for i in range(5)):
            continue
        triple_count += 1
    counts.append((s,pair_count,triple_count))
    print(s,pair_count,triple_count)

assert len(counts) == 11
assert sum(c[1] for c in counts) == 1806
assert all(c[2] == 0 for c in counts)

# Direct check of lower-bound witness: underlying induced graph is a tree.
witness = [(0,x) for x in range(m)] + [(2,x) for x in range(m)] + [(3,0),(4,0)]
edges = [(u,v) for u,v in combinations(witness,2) if (u[0]-v[0])%5 in (1,4)]
seen = {witness[0]}
while True:
    new = seen | {v for u,v in edges if u in seen} | {u for u,v in edges if v in seen}
    if new == seen:
        break
    seen = new
assert len(seen) == len(witness) == 14 and len(edges) == 13
print("PASS: A(D)=14, theta(G)=15; every 15-set contains a directed 4-cycle.")
