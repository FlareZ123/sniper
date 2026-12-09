#!/usr/bin/env python3
"""Exact grouped inclusion-exclusion triangle repair for every integer q >= 9.
No third party dependencies. Coefficients in x=q-9, low degree first."""
from collections import Counter, defaultdict
from math import comb

E = "04 08 01 03 14 12 16 26 27 36 37 38 45 58 56 67".split()
edges = [tuple(map(int, e)) for e in E]
cores = defaultdict(Counter)
for mask in range(1, 1 << len(E)):
    inds = [i for i in range(len(E)) if mask >> i & 1]
    parent, deg = list(range(9)), [0]*9
    def find(i):
        while parent[i] != i:
            i = parent[i]
        return i
    rank = 0
    for i in inds:
        a,b = edges[i]
        deg[a] += 1
        deg[b] += 1
        a,b = find(a),find(b)
        if a != b:
            parent[a] = b
            rank += 1
    if rank == len(inds):
        continue
    core = set(inds)
    while True:
        leaves = [i for i in core if any(deg[j] == 1 for j in edges[i])]
        if not leaves:
            break
        for i in leaves:
            core.remove(i)
            for j in edges[i]:
                deg[j] -= 1
    assert core
    cores[tuple(sorted(core))][8-rank] += (-1)**len(inds)
assert len(cores) == 3598

# W_C(q)=sum_{F:core C} (-1)^|F| q^(c(F)-1).
# For a repair of m moved colors, change on any core is bounded by
# m*|W_C|. On the repaired triangle itself, exact gain is -m*W_C.
bounds = defaultdict(lambda: [0]*7)
triangles = {}
for C, poly in cores.items():
    co = [0]*7
    for r,n in poly.items():
        for k in range(r+1):
            co[k] += n*comb(r,k)*9**(r-k)
    names = [E[i] for i in C]
    if len(C) == 3:
        triangles[frozenset(names)] = [-v for v in co]
    else:
        for name in names:
            for k,v in enumerate(co):
                bounds[name][k] += abs(v)
assert len(triangles) == 5
expected = {
 "12": [29739,50076,23520,5249,627,39,1],
 "37": [29739,50076,23520,5249,627,39,1],
 "27": [5942,32063,18050,4416,563,37,1],
 "14": [51630,65087,27597,5799,664,40,1],
 "38": [51630,65087,27597,5799,664,40,1],
}
for e, T in [("12","12 16 26"),("37","36 37 67"),
             ("27","26 27 67"),("14","04 01 14"),("38","08 03 38")]:
    diff = [a-b for a,b in zip(triangles[frozenset(T.split())],bounds[e])]
    assert diff == expected[e]
    assert all(v > 0 for v in diff)
    print(e, diff)
print("PASS",len(cores),"nonempty cores")
