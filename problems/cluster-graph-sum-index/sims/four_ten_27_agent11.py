#!/usr/bin/env python3
"""Exact finite witness for S(4K10) <= 27; no solver dependencies."""
from itertools import combinations

sets = (
    (4,10,14,20,24,26,30,36,40,46),
    (2,12,16,18,22,28,32,38,44,48),
    (5,9,15,19,25,29,31,35,41,51),
    (7,11,13,17,23,27,33,37,43,49),
)
expected = {14,18,20,24,28,30,34,36,38,40,44,46,48,50,
            54,56,60,62,64,66,70,72,76,80,82,86,92}
assert len(sets) == 4 and all(len(a)==len(set(a))==10 for a in sets)
assert len(set().union(*map(set,sets))) == 40
edges = [list(combinations(a,2)) for a in sets]
assert sum(map(len,edges)) == 180
palettes = [{x+y for x,y in pairs} for pairs in edges]
assert list(map(len,palettes)) == [23,26,25,26]
assert set.union(*palettes) == expected
assert len(expected)==27
print("PASS: 40 distinct labels, 180 edges, 27 sums")
