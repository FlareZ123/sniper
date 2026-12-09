#!/usr/bin/env python3
"""Literal certificate for the exact height N(5,8)=46."""
from itertools import combinations

MOVING = [
    402164291274, 337798633941, 125198231373,
    385357541671, 114278417654, 124166875821,
    329407877806,
]
FIXED = [267016316298, 266910444974]
ROWS = (1, 2, 0, 3, 4)
COLS = (1, 2, 0, 4, 5, 3, 6, 7)
FULL = (1 << 40) - 1

def transform(m):
    return sum(((m >> (5*j+i)) & 1) << (5*COLS[j]+ROWS[i])
               for i in range(5) for j in range(8))

def footprints(m):
    result = set()
    for i, j in combinations(range(5), 2):
        for k, l in combinations(range(8), 2):
            b = [(m >> (5*c+r)) & 1 for c in (k, l) for r in (i, j)]
            if b[0] == b[1] == b[2] == b[3]:
                result.add((i, j, k, l, b[0]))
    return result

def main():
    layers = []
    for base in MOVING:
        m = base
        for _ in range(3):
            layers.extend((m, FULL ^ m))
            m = transform(m)
        assert m == base
    for m in FIXED:
        assert transform(m) == m
        layers.extend((m, FULL ^ m))
    assert len(layers) == len(set(layers)) == 46
    used = set()
    for m in layers:
        assert 0 <= m <= FULL
        fs = footprints(m)
        assert len(fs) == 12
        assert used.isdisjoint(fs)
        used.update(fs)
    assert len(used) == 552
    universe = {(i,j,k,l,c) for i,j in combinations(range(5),2)
                for k,l in combinations(range(8),2) for c in range(2)}
    assert universe - used == {(3,4,i,j,c)
        for i,j in ((0,4),(1,5),(2,3),(6,7)) for c in range(2)}
    print("PASS: 46 distinct layers, 552 distinct colored footprints")
    print("Unused footprints:", sorted(universe-used))

if __name__ == "__main__":
    main()
