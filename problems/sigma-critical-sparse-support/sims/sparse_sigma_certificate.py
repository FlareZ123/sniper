#!/usr/bin/env python3
"""Exact finite certificate for Agent40's sparse sigma witness; stdlib only."""
from itertools import combinations, product, permutations

V = [(3,0,0),(0,3,3),(0,3,0),(3,0,3),(1,1,-1),(2,2,4)]
M = [[sum(a*b for a,b in zip(u,v)) for v in V] for u in V]
assert all(x >= 0 for row in M for x in row)
assert all(M[i][j] == 0 for i,j in [(0,1),(2,3),(4,5)])
assert sum(M[i][i] for i in range(6)) == 81
assert sum(map(sum,M)) == 243
assert all(sum(row) == 3*row[i] for i,row in enumerate(M))
E = {(i,j) for i,j in combinations(range(6),2) if M[i][j] > 0}
assert len(E) == 9
triangles = [t for t in combinations(range(6),3)
             if all(e in E for e in combinations(t,2))]
assert triangles == [(0,3,5),(1,2,5),(1,3,5)]
assert M[4][4] == 3 and not any(4 in t for t in triangles)
assert {j for i,j in E if i==4}|{i for i,j in E if j==4} == {0,2}
edges = list(combinations(range(6),2))
edgebit = {e:1<<i for i,e in enumerate(edges)}
def bit(i,j):
    return edgebit[tuple(sorted((i,j)))]
triangle_masks = [sum(bit(i,j) for i,j in combinations(t,2))
                  for t in combinations(range(6),3)]
# Enumerate each undirected 5-cycle once, and its homomorphism witnesses
# for a possible sixth vertex. This is only a check of the short analytic lemma.
cycles = []
for S in combinations(range(6),5):
    for tail in permutations(S[1:]):
        if tail[0] > tail[-1]:
            continue
        cyc = (S[0],)+tail
        cmask = sum(bit(cyc[i],cyc[(i+1)%5]) for i in range(5))
        x = next(i for i in range(6) if i not in S)
        cycles.append((cyc,cmask,x))
cuts = []
for colors in product((0,1), repeat=5):
    c = (0,)+colors
    cuts.append(sum(bit(i,j) for i,j in edges if c[i]!=c[j]))
tf = bip = nonbip = 0
for mask in range(1<<15):
    if any(mask & t == t for t in triangle_masks):
        continue
    tf += 1
    if any(mask & c == mask for c in cuts):
        bip += 1
        continue
    nonbip += 1
    found = False
    for cyc, cmask, x in cycles:
        if mask & cmask != cmask:
            continue
        for k in range(5):
            f = {v:i for i,v in enumerate(cyc)}
            f[x] = k
            if all(not(mask & bit(i,j)) or (f[i]-f[j])%5 in (1,4)
                   for i,j in edges):
                found = True
                break
        if found:
            break
    assert found, mask
print("PASS: integer Gram, 9 support edges, 3 triangles, c diagonal 1/27.")
print(f"PASS: {tf} triangle-free labeled 6-vertex graphs; {bip} bipartite, {nonbip} map to C5.")
