#!/usr/bin/env python3
"""Literal exact certificate for N(6,7) >= 52; no external dependencies."""
from itertools import combinations

BASES = [
    770817485477, 776798120357, 796293186794, 796472347027,
    816366114214, 914235223601, 914704873814, 917174922342,
    917620595339, 934988559068, 1936338508454, 1936901954666,
    1938940912843, 1945193878264, 1947962412133, 1985102113099,
    3868912932266,
]
FIXED = 3889415152357
P = [1, 2, 0, 4, 5, 3, 6]


def cell(m, i, j):
    return (m >> (6*j+i)) & 1


def rotate(m):
    return sum(cell(m, i, j) << (6*P[j]+P[i])
               for i in range(6) for j in range(7))


def footprints(m):
    return {(i, k, j, l, c)
            for i, k in combinations(range(6), 2)
            for j, l in combinations(range(7), 2)
            for c in (0, 1)
            if cell(m, i, j) == cell(m, i, l) ==
               cell(m, k, j) == cell(m, k, l) == c}


def check():
    layers = []
    for m in BASES:
        assert rotate(rotate(rotate(m))) == m
        layers += [m, rotate(m), rotate(rotate(m))]
    assert rotate(FIXED) == FIXED
    layers.append(FIXED)
    assert len(layers) == len(set(layers)) == 52
    seen = set()
    for m in layers:
        assert 0 <= m < 2**42
        assert all(sum(cell(m, i, j) for i in range(6)) == 3
                   for j in range(7))
        slots = footprints(m)
        assert len(slots) == 12
        assert not seen.intersection(slots)
        seen.update(slots)
    all_slots = {(i, k, j, l, c)
                 for i, k in combinations(range(6), 2)
                 for j, l in combinations(range(7), 2)
                 for c in (0, 1)}
    assert len(seen) == 624
    assert all_slots - seen == {
        (0,4,0,6,0), (0,4,2,6,1),
        (1,5,0,6,1), (1,5,1,6,0),
        (2,3,1,6,1), (2,3,2,6,0),
    }
    print("PASS: 52 distinct minimum layers, 624 distinct footprints, 6 omissions")


if __name__ == "__main__":
    check()
