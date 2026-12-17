#!/usr/bin/env python3
"""Finite residual-support profiles for primitive quartic coefficients.

Only necessary conditions are enumerated: cubefree degree 1 or 4,
primitive tuple, every listed branch prime occurs. Degree profiles of
actual irreducible plane curves are arbitrary positive integers.
The geometric exclusion is proved separately in the accompanying note.
"""
from itertools import product


def partitions(n, lo=1):
    if n == 0:
        yield ()
    for i in range(lo, n + 1):
        for p in partitions(n - i, i):
            yield (i,) + p


feasible = {}
for degree in range(1, 5):
    for ds in partitions(degree):
        monomials = [v for v in product(range(3), repeat=len(ds))
                     if sum(d * a for d, a in zip(ds, v)) in (1, 4)]
        count = disjoint_count = 0
        for vs in product(monomials, repeat=4):
            if any(min(col) != 0 or max(col) == 0 for col in zip(*vs)):
                continue
            count += 1
            if all(sum(a != 0 for a in col) <= 1 for col in zip(*vs[:3])):
                disjoint_count += 1
                if ds == (1, 1, 2):
                    # Each of the first three has a nonempty cubefree part;
                    # the three supports must be the three distinct primes.
                    assert sorted(v[2] for v in vs[:3]) == [0, 0, 2]
                    assert sorted(sum(v[:2]) for v in vs[:3]) == [0, 1, 1]
        if count:
            feasible[ds] = (count, disjoint_count)

assert set(feasible) == {(1,1), (1,1,1), (1,2), (1,1,1,1), (1,1,2), (2,2)}
assert feasible[(2,2)][1] == 0
for ds, counts in sorted(feasible.items(), key=lambda x: (sum(x[0]), x[0])):
    print(f"degrees={ds}: primitive ordered profiles={counts[0]}, first-three disjoint={counts[1]}")
print("all low-branch support profiles checked")
