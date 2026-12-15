#!/usr/bin/env python3
"""Independent orbit count for q8 full alternating 10-cycle site marks."""
from itertools import combinations, permutations
from collections import Counter

cycle_order = (0, 9, 1, 10, 2, 11, 3, 12, 4, 13)
cycle_residual = (0, 1, 2, 3, 4)
cycle_regular = (9, 10, 11, 12, 13)
noncycle_residual = (5, 6, 7)
external = (14, 15, 16, 17)
labels = cycle_residual + cycle_regular + noncycle_residual + external

automorphisms = []
for rotation in range(5):
    cycle_map = {
        cycle_order[i]: cycle_order[(i + 2 * rotation) % 10]
        for i in range(10)
    }
    for nr_perm in permutations(noncycle_residual):
        for ext_perm in permutations(external):
            p = dict(cycle_map)
            p.update(zip(noncycle_residual, nr_perm))
            p.update(zip(external, ext_perm))
            automorphisms.append(p)

assert len(automorphisms) == 5 * 6 * 24 == 720

def orbit(mark):
    return {
        tuple(sorted(p[x] for x in mark))
        for p in automorphisms
    }

def orbit_representatives(size):
    unseen = set(combinations(labels, size))
    reps = []
    while unseen:
        representative = min(unseen)
        reps.append(representative)
        unseen -= orbit(representative)
    return reps

counts = [len(orbit_representatives(k)) for k in range(3)]
assert counts == [1, 4, 16], counts
assert sum(counts) == 21

def category(vertex):
    if vertex in cycle_residual:
        return "CR"
    if vertex in cycle_regular:
        return "CG"
    if vertex in noncycle_residual:
        return "NR"
    return "X"

pair_reps = orbit_representatives(2)
pair_classes = Counter(tuple(sorted((category(a), category(b)))) for a, b in pair_reps)
expected_pair_classes = {
    ("CR", "CR"): 2,
    ("CG", "CG"): 2,
    ("CR", "CG"): 5,
    ("CR", "NR"): 1,
    ("CG", "NR"): 1,
    ("CR", "X"): 1,
    ("CG", "X"): 1,
    ("NR", "NR"): 1,
    ("NR", "X"): 1,
    ("X", "X"): 1,
}
assert pair_classes == expected_pair_classes, pair_classes
print("C5 x S3 x S4 automorphisms:", len(automorphisms))
print("orbits by marked-site count 0,1,2:", counts)
print("full-cycle canonical site-mark subsets:", sum(counts))
print("pair-orbit classes:", dict(sorted(pair_classes.items())))
print("plus one A35-forced short-orbit case:", sum(counts) + 1)
