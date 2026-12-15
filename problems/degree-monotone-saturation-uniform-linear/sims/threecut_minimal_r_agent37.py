#!/usr/bin/env python3
"""Exhaustive check of the finite Boolean obstruction in the manuscript."""
from itertools import product

PAIRS = ((0, 1), (0, 2), (1, 2))
INDICES = (0, 1, 2)


def pair(values, i, j):
    return values[tuple(sorted((i, j)))]


def third(i, j):
    assert i in INDICES and j in INDICES and i != j
    return 3 - i - j


def has_cross_witness(fa, fb, da, db, p, q):
    """The one-cut witness alternatives after excluding a two-cut extension."""
    r = third(p, q)
    return (pair(fa, r, p) and db[q]) or (da[p] and pair(fb, r, q))


def has_hamilton_path_from_two_cut(fa, fb, da, db):
    """D_A(i)+F_B(i,j), or D_B(i)+F_A(i,j), joins to a Hamilton path."""
    for i in INDICES:
        for j in INDICES:
            if i == j:
                continue
            if da[i] and pair(fb, i, j):
                return True
            if db[i] and pair(fa, i, j):
                return True
    return False


def main():
    checked = 0
    survivors = []
    for bits in product((False, True), repeat=12):
        fa = dict(zip(PAIRS, bits[0:3]))
        fb = dict(zip(PAIRS, bits[3:6]))
        da = dict(zip(INDICES, bits[6:9]))
        db = dict(zip(INDICES, bits[9:12]))
        checked += 1
        if not all(has_cross_witness(fa, fb, da, db, p, q)
                   for p in INDICES for q in INDICES if p != q):
            continue
        if has_hamilton_path_from_two_cut(fa, fb, da, db):
            continue
        survivors.append((fa, fb, da, db))

    assert checked == 4096, checked
    assert not survivors, survivors
    print(f"PASS: checked {checked} Boolean profiles; no minimal-R 3-cut profile survives.")


if __name__ == "__main__":
    main()
