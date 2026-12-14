#!/usr/bin/env python3
"""Exact finite check of the equality incidence skeleton for e(G)=277.

This does not test graph existence or any cut condition. It enumerates the
six Q-cell excesses q_ij=e(Q_ij)-3 and four P-cell types forced by equality
in the published 277-edge lower-bound argument.
"""
from collections import Counter
from itertools import permutations, product

PAIRS = ((0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3))
PATTERN = {22: (0, 0, 0), 21: (0, 1, 1), 20: (0, 2, 2)}


def canonical(types, excess):
    matrix = [[0] * 4 for _ in range(4)]
    for value, (i, j) in zip(excess, PAIRS):
        matrix[i][j] = matrix[j][i] = value
    return min(
        (tuple(types[p[i]] for i in range(4)),
         tuple(matrix[p[i]][p[j]] for i, j in PAIRS))
        for p in permutations(range(4))
    )


def main():
    labeled = []
    for excess in product(range(3), repeat=6):
        incident = [
            tuple(excess[k] for k, pair in enumerate(PAIRS) if i in pair)
            for i in range(4)
        ]
        for types in product((22, 21, 20), repeat=4):
            if all(tuple(sorted(incident[i])) == PATTERN[types[i]]
                   for i in range(4)):
                labeled.append((types, excess))

    orbits = sorted({canonical(types, excess) for types, excess in labeled})
    type_counts = Counter(tuple(sorted(types)) for types, _ in labeled)
    expected = Counter({
        (22, 22, 22, 22): 1,
        (20, 20, 20, 22): 4,
        (21, 21, 21, 22): 4,
        (20, 20, 20, 20): 3,
        (21, 21, 21, 21): 3,
    })
    assert len(labeled) == 15
    assert type_counts == expected, (type_counts, expected)
    assert len(orbits) == 5
    for types, excess in orbits:
        print("P-types:", types, "Q-excess:", dict(zip(PAIRS, excess)))
    print("PASS: 15 labeled assignments, 5 S4-orbits")


if __name__ == "__main__":
    main()
