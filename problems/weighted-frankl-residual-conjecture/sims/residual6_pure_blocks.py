#!/usr/bin/env python3
"""Exact finite certificate for the residual-six pure-block note."""
from itertools import combinations
from collections import Counter

V = (1 << 6) - 1
def masks(k):
    return [sum(1 << i for i in a) for a in combinations(range(6), k)]

E = masks(2)
U4 = masks(4)
contained = [[j for j, x in enumerate(E) if x & u == x] for u in U4]

def clique(Q):
    return sum(1 << j for j, x in enumerate(E) if x & Q == x)

negative = set()
examined = 0
for e in range(7):
    Q = (1 << e) - 1
    mandatory = clique(Q)
    optional = [j for j in range(15) if not (mandatory >> j & 1)]
    for bits in range(1 << len(optional)):
        graph = mandatory | sum(1 << j for t, j in enumerate(optional)
                                if bits >> t & 1)
        examined += 1
        d = graph.bit_count()
        if d + 2*e + 3 <= 15:
            continue
        bmin = 0
        for u, js in zip(U4, contained):
            cover = Q & u
            for j in js:
                if graph >> j & 1:
                    cover |= E[j]
            if cover == u:
                bmin += 1
        phi = 24 + 2*bmin - 2*d - 4*e
        assert phi >= -6
        if phi < 0:
            negative.add((e, graph, bmin, phi))

expected = {
    (4, clique(15), 1, -2),
    (4, clique(31), 5, -2),
    (4, clique(47), 5, -2),
    (5, clique(31), 5, -6),
}
assert negative == expected

# Generate the fully classified negative families on labeled coordinates.
families = set()
base = {0} | {1 << i for i in range(6)}
for h in range(6):
    H = 1 << h
    star = {x for x in range(64) if x & H} | base
    extras = [x for x in E if not (x & H)]
    for r in range(3):
        for P in combinations(extras, r):
            families.add(frozenset(star | set(P)))
    for a in range(6):
        if a != h:
            families.add(frozenset(star - {V ^ (1 << a)}))
for a, b in combinations(range(6), 2):
    H = (1 << a) | (1 << b)
    families.add(frozenset(base | {x for x in range(64) if x & H == H}))

hist = Counter()
for F in families:
    assert all(x & y in F for x in F for y in F)
    assert V in F
    phi = sum(6 - 2*x.bit_count() for x in F)
    assert phi < 0
    assert any(all(x.bit_count() <= 2 for x in F if not (x >> h & 1))
               for h in range(6))
    hist[phi] += 1
assert hist == {-6: 6, -4: 60, -2: 315}
assert len(families) == 381

# Cyclic (31,6,1) design: all 30 ordered differences occur once.
B = (0, 1, 3, 8, 12, 18)
assert Counter((x-y) % 31 for x in B for y in B if x != y) == {
    i: 1 for i in range(1,31)
}
blocks = [sum(1 << ((i+x) % 31) for x in B) for i in range(31)]
assert all((a & b).bit_count() == 1 for a,b in combinations(blocks,2))
G = {0} | {1 << i for i in range(31)}
for i,T in enumerate(blocks):
    h = 1 << i
    R = T ^ h
    a = R
    while True:
        G.add(a | h)
        if a == 0:
            break
        a = (a-1) & R
assert all(a & b in G for a in G for b in G)
D = [0]*31
for i,T in enumerate(blocks):
    F = [a for a in G if a & T == a]
    assert len(F) == 38
    for j in range(31):
        if T >> j & 1:
            h = len(F) - 2*sum(bool(a >> j & 1) for a in F)
            assert h == (-26 if j == i else 4)
            D[j] += h
assert D == [-6]*31
print(f"PASS: {examined} top-rank skeletons; 4 negative canonical skeletons; "
      f"{len(families)} labeled negative families; 31-point coefficient obstruction.")
