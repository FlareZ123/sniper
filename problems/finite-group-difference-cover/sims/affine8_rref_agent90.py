#!/usr/bin/env python3
"""Exhaustive affine-linear normal forms for the eight-point XOR theorem.

Every eight-element subset of F_2^d translates to {0,v1,...,v7}. The
seven vectors, up to invertible row operations, have a unique binary
reduced-row-echelon r x 7 matrix, 0<=r<=7. This program generates all
29,212 such matrices by pivot-set/submask enumeration, discards repeated
or zero vector columns, checks all 28 pairwise XOR-difference parities,
and searches for nonzero translation periods.

Python >=3.8, standard library only. Exact arbitrary-precision integers.
The SHA-256 visits each qualifying good RREF as bytes
(rank,col1,...,col7,number_of_nonzero_periods) in enumeration order.
"""
from itertools import combinations
import hashlib
import json

STATS = {r: {"matrices": 0, "admissible": 0,
             "even_difference": 0, "nonperiodic": 0}
         for r in range(8)}
DIGEST = hashlib.sha256()


def check(r, columns):
    STATS[r]["matrices"] += 1
    pts = (0,) + tuple(columns)
    if len(set(pts)) != 8:
        return
    STATS[r]["admissible"] += 1
    parity = [0] * (1 << r)
    for i, x in enumerate(pts):
        for y in pts[:i]:
            parity[x ^ y] ^= 1
    if any(parity[1:]):
        return
    STATS[r]["even_difference"] += 1
    periods = [w for w in range(1, 1 << r)
               if all((x ^ w) in pts for x in pts)]
    if not periods:
        STATS[r]["nonperiodic"] += 1
    DIGEST.update(bytes([r, *columns, len(periods)]))


def generate(pivots):
    r = len(pivots)

    def visit(column_index, columns):
        if column_index == 7:
            check(r, columns)
            return
        if column_index in pivots:
            visit(column_index + 1,
                  columns + [1 << pivots.index(column_index)])
            return
        allowed = [1 << i for i, p in enumerate(pivots)
                   if p < column_index]
        for mask in range(1 << len(allowed)):
            col = sum(bit for i, bit in enumerate(allowed)
                      if mask & (1 << i))
            visit(column_index + 1, columns + [col])

    visit(0, [])


def main():
    for r in range(8):
        for pivots in combinations(range(7), r):
            generate(pivots)
    total = sum(v["matrices"] for v in STATS.values())
    assert total == 29212
    assert all(v["nonperiodic"] == 0 for v in STATS.values())
    print(json.dumps({"stats": STATS, "matrices": total,
                      "digest": DIGEST.hexdigest()},
                     sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
