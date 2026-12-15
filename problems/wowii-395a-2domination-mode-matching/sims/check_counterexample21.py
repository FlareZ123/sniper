#!/usr/bin/env python3
"""Independent exact regression for the 15-vertex WOWII 395a graph."""
from itertools import combinations

N = 15
r, b, c, u, v = 0, 1, 2, 3, 4
leaves = tuple(range(9, 15))
edges = {
    (0, 3), (3, 1), (0, 4), (4, 2),
    (5, 6), (6, 7), (7, 8), (8, 5),
    (1, 5), (1, 7), (2, 6), (2, 8),
    *((0, z) for z in leaves),
}
edges |= {(z, a) for a, z in edges}


def adj(a, b):
    return (a, b) in edges


def neighbors(a):
    return {b for b in range(N) if adj(a, b)}


def two_dominating(S):
    return all(len(neighbors(v) & S) >= 2 for v in range(N) if v not in S)


def matching_number(vertices):
    memo = {}

    def go(mask):
        if mask in memo:
            return memo[mask]
        if not mask:
            return 0
        a = min(mask)
        best = go(mask - {a})
        for z in mask:
            if z != a and adj(a, z):
                best = max(best, 1 + go(mask - {a, z}))
        memo[mask] = best
        return best

    return go(frozenset(vertices))


# Exact degree and structural checks.
deg = [len(neighbors(i)) for i in range(N)]
assert deg == [8, 3, 3, 2, 2, 3, 3, 3, 3, 1, 1, 1, 1, 1, 1], deg
A2 = {u, v}
NA2 = set().union(*(neighbors(z) for z in A2))
assert NA2 == {r, b, c}, NA2
assert not any(adj(a, z) for a, z in combinations(NA2, 2))

# Four disjoint edges certify mu(Q)>=4; nine core vertices give <=4.
core = set(range(9))
witness_matching = {(u, b), (v, c), (5, 6), (7, 8)}
assert len(witness_matching) == 4
assert all(adj(a, z) for a, z in witness_matching)
assert len(set().union(*(set(e) for e in witness_matching))) == 8
assert matching_number(core) == 4

# Exact enumeration of all 2^15 subsets.
minimum = N + 1
optima = []
for mask in range(1 << N):
    S = {i for i in range(N) if (mask >> i) & 1}
    if two_dominating(S):
        if len(S) < minimum:
            minimum, optima = len(S), [S]
        elif len(S) == minimum:
            optima.append(S)

witness = set(leaves) | {r, b, c, 5, 6}
assert two_dominating(witness)
assert len(witness) == 11
assert minimum == 11, minimum
assert len(optima) == 14, len(optima)
print({
    "vertices": N,
    "minimum_2_domination": minimum,
    "number_of_optima": len(optima),
    "matching_number_core": 4,
    "N_A2": sorted(NA2),
    "rhs": 10,
    "violation": 1,
})
