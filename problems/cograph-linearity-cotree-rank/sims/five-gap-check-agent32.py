#!/usr/bin/env python3
"""Independent finite cross-check: five part vertices, four outside endpoints.

The analytic matching/cover proof does not depend on this enumeration.
Gap labels are 0,...,5. The first order's part order is fixed by relabeling.
The second order's part order ranges over all 120 permutations. In order 1,
markers a,b are extremal; in order 2, c,d are extremal. Other marker gaps
are arbitrary. Only the marker coverage matters, not within-gap order.
"""
from itertools import permutations, product


def gaps(indices):
    g = [0] * 6
    for w, i in enumerate(indices):
        g[i] |= 1 << w
    return g


def allowed(g1, g2, i, j):
    s1 = g1[i] | g1[i + 1]
    s2 = g2[j] | g2[j + 1]
    return ((s1 | s2) == 15 or any((s1 | a) == 15 for a in g2)
            or any((s2 | a) == 15 for a in g1))


def main():
    tested = survivors = 0
    for p in permutations(range(5)):
        inverse = [p.index(v) for v in range(5)]
        for c1, d1, a2, b2 in product(range(6), repeat=4):
            g1 = gaps((0, 5, c1, d1))
            g2 = gaps((a2, b2, 0, 5))
            tested += 1
            if all(allowed(g1, g2, v, inverse[v]) for v in range(5)):
                survivors += 1
    assert tested == 120 * 6**4 == 155520
    assert survivors == 0
    print(f"{tested} configurations, {survivors} survivors")


if __name__ == "__main__":
    main()
