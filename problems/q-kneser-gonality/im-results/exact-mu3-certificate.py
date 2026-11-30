#!/usr/bin/env python3
"""Direct certificate of 20 four-spaces in F_2^8 with 13 intersecting pairs.
No external dependencies. The lower bound is proved in the accompanying note.
"""
from collections import Counter
from itertools import combinations

BASES = [
    (1, 2, 4, 128), (1, 2, 4, 192),
    (8, 16, 32, 64), (8, 16, 32, 192),
    (9, 18, 36, 64), (9, 18, 36, 128),
    (22, 34, 65, 136), (28, 39, 66, 140),
    (15, 49, 67, 151), (29, 46, 68, 142),
    (11, 17, 69, 163), (21, 47, 70, 138),
    (13, 33, 71, 148), (20, 38, 65, 136),
    (31, 35, 66, 143), (14, 55, 67, 150),
    (30, 43, 68, 139), (10, 19, 69, 162),
    (23, 42, 70, 141), (12, 37, 71, 145),
]

def span(basis):
    s = {0}
    for v in basis:
        assert 0 < v < 256 and v not in s
        s |= {x ^ v for x in s}
    assert len(s) == 16
    return frozenset(s)

spaces = [span(b) for b in BASES]
assert len(set(spaces)) == 20
hist = Counter(len(u & v) for u, v in combinations(spaces, 2))
assert hist == {1: 177, 2: 3, 4: 7, 8: 3}, hist
multiplicity = Counter(x for s in spaces for x in s if x)
assert Counter(multiplicity.values()) == {1: 210, 2: 45}
assert set(multiplicity) == set(range(1, 256))
edges = [(i, j, len(spaces[i] & spaces[j]).bit_length()-1)
         for i, j in combinations(range(20), 2)
         if len(spaces[i] & spaces[j]) > 1]
assert len(edges) == 13
print('20 distinct four-spaces; 190 pair checks; intersection sizes:', sorted(hist.items()))
print('all 255 nonzero vectors covered; 45 doubly covered; edges:', edges)
