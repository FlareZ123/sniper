#!/usr/bin/env python3
"""Exhaustive partition-loss table for incoming multiplicity L <= 4."""
from math import comb

PARTITIONS = {
    1: [(1,)],
    2: [(1, 1), (2,)],
    3: [(1, 1, 1), (2, 1), (3,)],
    4: [(1, 1, 1, 1), (2, 1, 1), (2, 2), (3, 1), (4,)],
}
EXPECTED = {
    (1,): 0, (1, 1): 0, (2,): 1,
    (1, 1, 1): 0, (2, 1): 2, (3,): 3,
    (1, 1, 1, 1): 0, (2, 1, 1): 3, (2, 2): 4,
    (3, 1): 5, (4,): 6,
}
ALLOWED = {
    (1,), (1, 1), (2,), (1, 1, 1), (2, 1), (3,),
    (1, 1, 1, 1), (2, 1, 1), (2, 2),
}

def layer_pairs(groups):
    return sum(comb(sum(g >= j for g in groups), 2) for j in range(1, 5))

def loss(groups):
    return comb(sum(groups), 2) - layer_pairs(groups)

checked = 0
for L, parts in PARTITIONS.items():
    for groups in parts:
        assert sum(groups) == L
        assert loss(groups) == EXPECTED[groups], (groups, loss(groups))
        assert (groups in ALLOWED) == (loss(groups) <= 4), groups
        checked += 1

assert checked == 11
print(f"checked {checked} partitions; allowed={len(ALLOWED)}; max admitted loss=4")
