#!/usr/bin/env python3
"""Exact finite check for the four-point, doubled-triple obstruction."""
from itertools import combinations

W = [("w", i) for i in range(4)]
R = [("r", i, j) for i in range(4) for j in range(2)]
V = W + R
N = {v: set() for v in V}

# Each outside group has two twins and misses one W-vertex.
for i in range(4):
    for j in range(2):
        r = ("r", i, j)
        for a in range(4):
            if a != i:
                w = ("w", a)
                N[r].add(w)
                N[w].add(r)


def dominates(S):
    S = set(S)
    return all(v in S or bool(N[v] & S) for v in V)


def satisfies_outside_threshold(S, t):
    S = set(S)
    outside = set(V) - S
    return all(len(N[v] & S) >= t for v in outside)


assert sorted(len(N[v]) for v in W) == [6, 6, 6, 6]
assert sorted(len(N[v]) for v in R) == [3] * 8
assert not any(dominates(S) for S in combinations(V, 2))
assert any(dominates(S) for S in combinations(V, 3))
assert not any(satisfies_outside_threshold(S, 2)
               for S in combinations(V, 3))
assert satisfies_outside_threshold(W, 3)

print("PASS: |V(F0)|=12; degrees A=6, B=3; gamma(F0)=3")
print("PASS: no 3-set satisfies the outside 2-neighbour condition")
print("PASS: A is a t=3 witness; the tetrahedral core is verified")
