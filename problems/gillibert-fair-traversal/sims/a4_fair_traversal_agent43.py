#!/usr/bin/env python3
"""Exact replay of a fair Hamilton-path multiset in one A4 Cayley graph."""
from collections import Counter
from itertools import permutations

def compose(p, q):
    return tuple(p[q[i]] for i in range(4))

def inverse(p):
    out = [0] * 4
    for i, j in enumerate(p):
        out[j] = i
    return tuple(out)

def even(p):
    return sum(p[i] > p[j] for i in range(4) for j in range(i + 1, 4)) % 2 == 0

G = [p for p in permutations(range(4)) if even(p)]
assert len(G) == 12 and len(set(G)) == 12
index = {g: i for i, g in enumerate(G)}
assert all(compose(g, h) in index for g in G for h in G)
assert all(compose(compose(g, h), k) == compose(g, compose(h, k))
           for g in G for h in G for k in G)

identity = (0, 1, 2, 3)
a = (1, 0, 3, 2)
b = (1, 2, 0, 3)
binv = inverse(b)
assert index[identity] == 0 and index[a] == 3 and index[b] == 4 and index[binv] == 6
assert compose(a, a) == identity
assert compose(b, binv) == compose(binv, b) == identity

P = [0, 4, 6, 1, 8, 9, 2, 3, 10, 5, 11, 7]
R = [0, 3, 2, 9, 8, 1, 6, 4, 7, 11, 5, 10]
base_paths = [P, P, R]

def edge_type(x, y):
    step = compose(inverse(x), y)
    if step == a:
        return "a"
    assert step in (b, binv), (x, y, step)
    return "b"

for path in base_paths:
    vertices = [G[i] for i in path]
    assert len(vertices) == 12 and len(set(vertices)) == 12
    types = Counter(edge_type(x, y) for x, y in zip(vertices, vertices[1:]))
    if path == P:
        assert types == {"a": 3, "b": 8}
    else:
        assert types == {"a": 5, "b": 6}

edges, a_orbit, b_orbit = set(), set(), set()
for g in G:
    for s, orbit in ((a, a_orbit), (b, b_orbit)):
        edge = tuple(sorted((index[g], index[compose(g, s)])))
        edges.add(edge)
        orbit.add(edge)
assert len(a_orbit) == 6 and len(b_orbit) == 12
assert a_orbit.isdisjoint(b_orbit) and a_orbit | b_orbit == edges
assert len(edges) == 18

multiplicity = Counter()
for g in G:
    for path in base_paths:
        translated = [compose(g, G[i]) for i in path]
        assert len(set(translated)) == 12
        for x, y in zip(translated, translated[1:]):
            edge = tuple(sorted((index[x], index[y])))
            assert edge in edges
            multiplicity[edge] += 1
assert set(multiplicity) == edges
assert set(multiplicity.values()) == {22}
print("PASS: A4 Cayley graph has 12 vertices, 18 edges, edge-orbits 6+12.")
print("PASS: 36 Hamilton paths; each of 18 edges occurs exactly 22 times.")
print("Base-path orbit counts: P=(3 a, 8 b), P=(3 a, 8 b), R=(5 a, 6 b).")
