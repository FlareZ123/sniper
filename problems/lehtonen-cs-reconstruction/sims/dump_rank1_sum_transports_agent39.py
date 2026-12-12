#!/usr/bin/env python3
"""Dump the four selected rank-one sum-transport systems in the quaternary cover."""
from fractions import Fraction
from cover_four39 import systems

SUPPORTS = ((1, 4), (1, 2, 4), (1, 3, 4), (1, 2, 3, 4))
TARGETS = {(1, 1, -1, 0), (0, 1, 1, -1)}


def rows_of(pairing):
    rows = []
    for left, right in pairing:
        row = [0, 0, 0, 0]
        for x in left:
            row[x - 1] += 1
        for x in right:
            row[x - 1] -= 1
        if any(row):
            rows.append(row)
    return rows


def rank(rows):
    a = [[Fraction(x) for x in row] for row in rows]
    r = 0
    for c in range(4):
        p = next((i for i in range(r, len(a)) if a[i][c]), None)
        if p is None:
            continue
        a[r], a[p] = a[p], a[r]
        q = a[r][c]
        a[r] = [x / q for x in a[r]]
        for i in range(len(a)):
            if i != r and a[i][c]:
                q = a[i][c]
                a[i] = [x - q * y for x, y in zip(a[i], a[r])]
        r += 1
    return r


def direction(rows):
    from math import gcd
    v = next(row for row in rows if any(row))
    g = 0
    for x in v:
        g = gcd(g, abs(x))
    v = tuple(x // g for x in v)
    return tuple(-x for x in v) if next(x for x in v if x) < 0 else v


def main():
    found = 0
    for support in SUPPORTS:
        for pairing, unit_cycles, nonunit_cycles in systems(support):
            rows = rows_of(pairing)
            if rank(rows) == 1 and direction(rows) in TARGETS:
                found += 1
                print(f"support={support}")
                print(f"  relation={direction(rows)}")
                print(f"  pairing={pairing}")
                print(f"  unit_cycles={unit_cycles}")
                print(f"  nonunit_cycles={nonunit_cycles}")
    assert found == 4, found
    print("PASS: exactly four selected rank-one sum-transport systems")


if __name__ == "__main__":
    main()
