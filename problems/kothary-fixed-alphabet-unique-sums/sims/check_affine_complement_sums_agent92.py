#!/usr/bin/env python3
"""Exhaustively check complementary affine-direction pairs have unique sums."""
from collections import Counter
from itertools import combinations


def span_from_mask(k, mask):
    points = {0}
    for v in range(1 << k):
        if (mask >> v) & 1:
            points |= {x ^ v for x in tuple(points)}
    return frozenset(points)


def subspaces(k):
    return {span_from_mask(k, mask) for mask in range(1 << (1 << k))}


def dot(a, b):
    return (a & b).bit_count() & 1


def check(k):
    vsize = 1 << k
    linear = subspaces(k)
    affine = {}
    for w in linear:
        for x in range(vsize):
            coset = frozenset(x ^ z for z in w)
            affine[coset] = w
    entries = []
    for coset, w in affine.items():
        x = min(coset)
        values = []
        for v in range(1, vsize):
            if all(dot(v, z) == 0 for z in w):
                values.append(1 if dot(v, x) == 0 else -1)
            else:
                values.append(0)
        entries.append((w, tuple(values)))

    multiplicity = Counter()
    for i, (_, a) in enumerate(entries):
        for _, b in entries[i:]:
            multiplicity[tuple(x + y for x, y in zip(a, b))] += 1

    complementary = 0
    for i, (w, a) in enumerate(entries):
        for z, b in entries[i + 1:]:
            if len(w) * len(z) != vsize:
                continue
            if len(w.intersection(z)) != 1:
                continue
            summed = tuple(x + y for x, y in zip(a, b))
            assert multiplicity[summed] == 1, (k, len(w), len(z), multiplicity[summed])
            complementary += 1

    lower = 1 << ((k * k) // 2 + k - 1)
    assert complementary >= lower, (k, complementary, lower)
    print(f"k={k}: affine_subspaces={len(entries)}, complementary_pairs={complementary}, lower_bound={lower}, all_sums_unique=PASS")


if __name__ == "__main__":
    for dimension in (2, 3, 4):
        check(dimension)
