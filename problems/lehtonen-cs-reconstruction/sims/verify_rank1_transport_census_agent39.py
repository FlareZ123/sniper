#!/usr/bin/env python3
"""Exact independent check of the rank-one quaternary component-system census.

Run from the repository root:
    python3 problems/lehtonen-cs-reconstruction/sims/verify_rank1_transport_census_agent39.py

This is a finite rational-arithmetic check, not an all-k alignment proof.
"""
from collections import Counter
from fractions import Fraction

from cover_four39 import systems

SUPPORTS = ((1, 4), (1, 2, 4), (1, 3, 4), (1, 2, 3, 4))
EXPECTED = {
    (0, 0, 1, -1): 8,
    (0, 1, -1, -1): 2,
    (0, 1, -1, 0): 6,
    (0, 1, -1, 1): 2,
    (0, 1, 0, -1): 8,
    (0, 1, 1, -1): 2,
    (1, -1, -1, -1): 1,
    (1, -1, -1, 0): 2,
    (1, -1, -1, 1): 1,
    (1, -1, 0, -1): 3,
    (1, -1, 0, 0): 8,
    (1, -1, 0, 1): 3,
    (1, -1, 1, -1): 1,
    (1, -1, 1, 0): 2,
    (1, -1, 1, 1): 1,
    (1, 0, -1, -1): 3,
    (1, 0, -1, 0): 8,
    (1, 0, -1, 1): 3,
    (1, 0, 0, -1): 11,
    (1, 0, 1, -1): 3,
    (1, 1, -1, -1): 1,
    (1, 1, -1, 0): 2,
    (1, 1, -1, 1): 1,
    (1, 1, 0, -1): 3,
    (1, 1, 1, -1): 1,
}


def margin_rows(pairing):
    rows = []
    for left, right in pairing:
        row = [0, 0, 0, 0]
        for weight in left:
            row[weight - 1] += 1
        for weight in right:
            row[weight - 1] -= 1
        if any(row):
            rows.append(row)
    return rows


def rational_rank(rows):
    a = [[Fraction(x) for x in row] for row in rows]
    pivot = 0
    for col in range(4):
        p = next((i for i in range(pivot, len(a)) if a[i][col]), None)
        if p is None:
            continue
        a[pivot], a[p] = a[p], a[pivot]
        q = a[pivot][col]
        a[pivot] = [x / q for x in a[pivot]]
        for i in range(len(a)):
            if i != pivot and a[i][col]:
                q = a[i][col]
                a[i] = [x - q * y for x, y in zip(a[i], a[pivot])]
        pivot += 1
    return pivot


def primitive_direction(rows):
    # Rank one: every nonzero row is a rational multiple of the first.
    v = next(row for row in rows if any(row))
    from math import gcd
    g = 0
    for x in v:
        g = gcd(g, abs(x))
    v = tuple(x // g for x in v)
    first = next(x for x in v if x)
    return tuple(-x for x in v) if first < 0 else v


def main():
    total = 0
    ranks = Counter()
    rank_one = Counter()
    for support in SUPPORTS:
        for pairing, _unit_cycles, _nonunit_cycles in systems(support):
            total += 1
            rows = margin_rows(pairing)
            rank = rational_rank(rows)
            ranks[rank] += 1
            if rank == 1:
                rank_one[primitive_direction(rows)] += 1

    assert total == 134, total
    assert ranks == Counter({1: 86, 2: 45, 3: 3}), ranks
    assert dict(rank_one) == EXPECTED, rank_one

    print(f"canonical systems: {total}")
    print(f"rational ranks: {dict(sorted(ranks.items()))}")
    for direction, count in sorted(rank_one.items()):
        print(f"rank-one direction {direction}: {count}")
    print("PASS: exact rank-one transport census")


if __name__ == "__main__":
    main()
