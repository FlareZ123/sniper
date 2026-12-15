#!/usr/bin/env python3
"""Independent orbit count for q8 full alternating 10-cycle site marks."""
from itertools import combinations, permutations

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
print("C5 x S3 x S4 automorphisms:", len(automorphisms))
print("orbits by marked-site count 0,1,2:", counts)
print("full-cycle canonical site-mark subsets:", sum(counts))
print("plus one A35-forced short-orbit case:", sum(counts) + 1)
