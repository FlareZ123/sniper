#!/usr/bin/env python3
"""Exact certificate for the F_2^5 affine 3-flat pairing obstruction."""
from itertools import combinations
from collections import Counter

POINTS = range(32)
linear_3spaces = set()
for a, b, c in combinations(range(1, 32), 3):
    span = tuple(sorted({0, a, b, c, a ^ b, a ^ c, b ^ c, a ^ b ^ c}))
    if len(span) == 8:
        linear_3spaces.add(span)
assert len(linear_3spaces) == 155

flats = set()
for U in linear_3spaces:
    for x in POINTS:
        flats.add(tuple(sorted(x ^ u for u in U)))
flats = sorted(flats)
assert len(flats) == 620
assert all(len(F) == 8 for F in flats)

pair_incidence = {}
for F in flats:
    for x, y in combinations(F, 2):
        pair_incidence[(x, y)] = pair_incidence.get((x, y), 0) + 1
assert len(pair_incidence) == 496
assert set(pair_incidence.values()) == {35}

matching = [
    (0, 28), (1, 26), (2, 18), (3, 23),
    (4, 13), (5, 15), (6, 7), (8, 31),
    (9, 17), (10, 25), (11, 20), (12, 14),
    (16, 30), (19, 22), (21, 24), (27, 29),
]
assert len(matching) == 16
assert len({x for e in matching for x in e}) == 32
assert {x for e in matching for x in e} == set(POINTS)
assert len({a ^ b for a, b in matching}) == 16

edge_sets = [set(e) for e in matching]
r_values = []
blocks = []
for F in flats:
    s = set(F)
    r = sum(1 for e in edge_sets if e <= s)
    r_values.append(r)
    if r == 4:
        blocks.append(tuple(i for i, e in enumerate(edge_sets) if e <= s))

histogram = {r: r_values.count(r) for r in range(5)}
assert histogram == {0: 120, 1: 480, 2: 0, 3: 0, 4: 20}
assert sum(r_values) == 16 * 35 == 560
assert sum(r * (r - 1) // 2 for r in r_values) == 120

block_pair_counts = {}
for B in blocks:
    assert len(B) == 4
    for i, j in combinations(B, 2):
        block_pair_counts[(i, j)] = block_pair_counts.get((i, j), 0) + 1
assert len(block_pair_counts) == 120
assert set(block_pair_counts.values()) == {1}
assert [sum(i in B for B in blocks) for i in range(16)] == [5] * 16

parallel_classes = [
    (0, 11, 12, 18), (1, 7, 13, 16), (2, 5, 14, 19),
    (3, 8, 9, 17), (4, 6, 10, 15),
]
for P in parallel_classes:
    assert len(P) == 4
    assert set().union(*(set(blocks[i]) for i in P)) == set(range(16))
    assert all(set(blocks[i]).isdisjoint(blocks[j]) for i, j in combinations(P, 2))
assert sorted(i for P in parallel_classes for i in P) == list(range(20))



# Exhaust all 2-switches of this particular sharp matching.  Each switch
# chooses two edges and one of the two alternate pairings of their endpoints.
switch_histogram = Counter()
for i, j in combinations(range(16), 2):
    a, b = matching[i]
    c, d = matching[j]
    for first, second in (((a, c), (b, d)), ((a, d), (b, c))):
        switched = [e for k, e in enumerate(matching) if k not in (i, j)]
        switched.extend((tuple(sorted(first)), tuple(sorted(second))))
        switched_sets = [set(e) for e in switched]
        unhit = sum(
            not any(e <= set(F) for e in switched_sets)
            for F in flats
        )
        switch_histogram[unhit] += 1
assert switch_histogram == {136: 120, 148: 120}
assert sum(switch_histogram.values()) == 240

print("linear 3-spaces:", len(linear_3spaces))
print("affine 3-flats:", len(flats))
print("flats through each point-pair:", sorted(set(pair_incidence.values())))
print("sharp matching multiplicity histogram:", histogram)
print("uncovered flats:", histogram[0])
print("four-edge blocks (matching-edge indices):")
for B in blocks:
    print(" ", B)
print("affine-plane checks: 20 blocks, 120 pairs unique, degree 5, 5 parallel classes")
print("2-switch uncovered-flat histogram:", dict(sorted(switch_histogram.items())))
