#!/usr/bin/env python3
"""Exact 22-vertex characteristic-three witness; Python standard library only."""
from itertools import combinations

A = [
    411952, 68356, 7786, 13524, 157065, 1099845, 32940, 98648,
    67731, 2163718, 2228764, 266535, 796684, 1593368, 1056817,
    3211488, 2130818, 2360337, 2758657, 3420160, 2678816, 2065920,
]
n = len(A)
N = [{j for j in range(n) if a >> j & 1} for a in A]
assert all(a >> n == 0 for a in A)
assert all(i not in N[i] for i in range(n))
assert all((j in N[i]) == (i in N[j]) for i, j in combinations(range(n), 2))
E = [(i, j) for i, j in combinations(range(n), 2) if j in N[i]]
F = [(i, j, k) for i, j, k in combinations(range(n), 3)
     if j in N[i] and k in N[i] and k in N[j]]
for i, j in combinations(range(n), 2):
    common = N[i] & N[j]
    if j in N[i]:
        assert all(y not in N[x] for x, y in combinations(common, 2)), "K4"
    else:
        assert all(y in N[x] for x, y in combinations(common, 2)), "induced C4"
assert (n, len(E), len(F)) == (22, 68, 47)
assert any(j not in N[i] and k not in N[i] and k not in N[j]
           for i, j, k in combinations(range(n), 3)), "nonzero connected-triple ideal"
ix = {a: i for i, a in enumerate(E)}
rows = [{} for _ in E]
for j, (a, b, c) in enumerate(F):
    for edge, sign in (((b, c), 1), ((a, c), -1), ((a, b), 1)):
        rows[ix[edge]][j] = sign

active = set(range(len(E)))
columns = set(range(len(F)))
pivots = 0
while True:
    candidates = [(len(rows[i]), i, j, a) for i in active
                  for j, a in rows[i].items() if abs(a) == 1]
    if not candidates:
        break
    _, i, j, d = min(candidates)
    active.remove(i)
    columns.remove(j)
    pivots += 1
    for k in active:
        if j not in rows[k]:
            continue
        factor = rows[k][j] * d
        for ell, b in rows[i].items():
            c = rows[k].get(ell, 0) - factor * b
            if c:
                rows[k][ell] = c
            else:
                rows[k].pop(ell, None)
residue = [(i, rows[i]) for i in sorted(active) if rows[i]]
assert pivots == 46 and columns == {46}
assert residue == [(41, {46: -3}), (42, {46: 3}), (49, {46: -3}),
                   (60, {46: 3}), (64, {46: -3})]
print("PASS: 22 vertices, 68 edges, 47 triangles; flag/no-square")
print("PASS: 46 integral unit pivots; final residual column", residue)
print("Top boundary rank 46 in characteristic 3, 47 otherwise.")
