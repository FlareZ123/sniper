#!/usr/bin/env python3
"""Exact certificate of a finite two-sided induced-saturated graph for D_5.
Only Python standard library is needed. No search heuristic is trusted.
"""
from itertools import combinations, product

N = 61
M = 5
DISTANCES = frozenset((1,2,3,8,10,11,12,13,14,15,18,19,21,22,26,27,28,29))
S = DISTANCES | {N - d for d in DISTANCES}
V = range(N)
NEIGHBORS = tuple(frozenset(v for v in V if (v-u)%N in S) for u in V)
assert 0 not in S and S == {(-d)%N for d in S}

# Translation takes any vertex of the first clique to zero. Enumerate all
# increasing four-element subsets of its neighborhood, including exactly
# those that form a clique. Each matching partner must lie in its unique
# private slot, and all five partners must form a clique.
cliques = empty = pair_incompatible = remaining = tested = 0
for aa in combinations(sorted(NEIGHBORS[0]), M-1):
    if not all(v in NEIGHBORS[u] for u,v in combinations(aa,2)):
        continue
    A = (0,) + aa
    cliques += 1
    slots = [NEIGHBORS[u].difference(A).difference(*(NEIGHBORS[v] for v in A if v != u)) for u in A]
    if any(not s for s in slots):
        empty += 1
        continue
    if any(not any(v in NEIGHBORS[u] for u in slots[i] for v in slots[j]) for i,j in combinations(range(M),2)):
        pair_incompatible += 1
        continue
    remaining += 1
    for B in product(*slots):
        tested += 1
        assert not all(v in NEIGHBORS[u] for u,v in combinations(B,2)), (A,B)
assert (cliques,empty,pair_incompatible,remaining) == (2745,2445,180,120)

# A witness gives vertices in the first clique followed by the corresponding
# vertices in the second clique. The cross matching pairs have equal index.
# Directly check all 45 unordered pairs after toggling {0,d}.
WITNESSES = {
    1: (0, 3, 18, 21, 53, 12, 1, 44, 9, 41),
    2: (0, 11, 14, 40, 43, 34, 23, 2, 5, 31),
    3: (0, 13, 26, 48, 60, 43, 3, 4, 30, 17),
    4: (0, 10, 11, 13, 59, 4, 7, 54, 5, 6),
    5: (0, 1, 14, 28, 29, 5, 23, 24, 38, 37),
    6: (0, 15, 26, 47, 58, 6, 17, 38, 20, 9),
    7: (0, 7, 8, 19, 29, 12, 25, 23, 52, 44),
    8: (0, 1, 11, 13, 14, 18, 20, 8, 5, 6),
    9: (0, 13, 14, 26, 40, 9, 31, 17, 44, 30),
    10: (0, 1, 2, 3, 15, 8, 9, 10, 56, 7),
    11: (0, 1, 2, 15, 48, 39, 11, 24, 25, 38),
    12: (0, 3, 35, 43, 46, 26, 52, 23, 41, 12),
    13: (0, 15, 18, 29, 50, 59, 13, 45, 56, 24),
    14: (0, 8, 10, 29, 50, 33, 6, 25, 14, 4),
    15: (0, 3, 21, 32, 53, 12, 15, 23, 44, 41),
    16: (0, 2, 16, 29, 51, 46, 20, 6, 7, 54),
    17: (0, 1, 11, 22, 33, 17, 16, 38, 56, 5),
    18: (0, 1, 14, 27, 40, 10, 44, 57, 45, 18),
    19: (0, 1, 2, 14, 60, 8, 19, 5, 6, 7),
    20: (0, 2, 20, 48, 49, 43, 44, 54, 56, 57),
    21: (0, 1, 2, 14, 15, 8, 9, 21, 6, 7),
    22: (0, 13, 14, 28, 47, 51, 23, 22, 9, 37),
    23: (0, 19, 27, 29, 48, 23, 4, 25, 44, 36),
    24: (0, 3, 13, 24, 46, 8, 30, 41, 9, 20),
    25: (0, 11, 25, 26, 53, 49, 30, 17, 16, 31),
    26: (0, 10, 21, 32, 60, 15, 37, 55, 4, 26),
    27: (0, 2, 10, 21, 42, 46, 17, 25, 6, 27),
    28: (0, 11, 13, 32, 53, 49, 9, 28, 17, 7),
    29: (0, 10, 12, 13, 60, 19, 29, 30, 16, 17),
    30: (0, 1, 19, 27, 30, 10, 36, 7, 25, 57),
}
assert set(WITNESSES) == set(range(1,31))
for d,w in WITNESSES.items():
    assert len(w) == 2*M and len(set(w)) == 2*M and set(w) <= set(V)
    assert {0,d} <= set(w)
    for i,j in combinations(range(2*M),2):
        u,v=w[i],w[j]
        got = (v in NEIGHBORS[u]) ^ ({u,v} == {0,d})
        expected = (i//M == j//M) or (i%M == j%M)
        assert got == expected, (d,i,j,u,v)
print(f"D5 excluded: {cliques} anchored cliques; {empty} empty-slot, {pair_incompatible} pair-incompatible, {remaining} remaining; {tested} final tuples checked.")
print("All 30 unoriented distance classes verified: every edge deletion and nonedge addition creates an induced D5.")
