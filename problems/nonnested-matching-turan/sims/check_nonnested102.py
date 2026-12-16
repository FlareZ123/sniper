#!/usr/bin/env python3
"""Exact enumeration for the ordered-matching counterexamples (stdlib only)."""
from collections import Counter
from itertools import combinations
from math import comb


def patterns(n, k):
    for used in combinations(range(1, n + 1), 2 * k):
        for left in combinations(used, k):
            leftset = set(left)
            right = tuple(v for v in used if v not in leftset)
            if all(a < b for a, b in zip(left, right)):
                yield tuple(zip(left, right))


def crosses(e, f):
    return e[0] < f[0] < e[1] < f[1]


def strong(m):
    # Within an increasing-endpoint matching, crossing components are
    # cliques iff no ordered triple has consecutive crossings without
    # the outer crossing. This is equivalent to the paper's definition.
    return all(not (crosses(e, f) and crosses(f, g)) or crosses(e, g)
               for e, f, g in combinations(m, 3))


def family_missing(k):
    assert k >= 5
    return ({(1, j) for j in range(2, k)} |
            {(j, 2 * k + 1) for j in range(k + 3, 2 * k + 1)} |
            {(i, j) for i in (k - 2, k - 1) for j in (2 * k - 2, 2 * k - 1)})


def check_family(k):
    n = 2 * k + 1
    missing = family_missing(k)
    assert len(missing) == 2 * k
    assert comb(n, 2) - len(missing) == (k - 1) * n + 1
    hist = Counter(sum(e not in missing for e in m) for m in patterns(n, k))
    assert sum(hist.values()) == n * comb(2 * k, k) // (k + 1)
    assert hist[k] == 0
    return n, sum(hist.values()), sorted(hist.items())


def check_strong4():
    missing = {(1,2),(1,3),(1,5),(1,6),(2,3),(2,5),(2,6),(3,5)}
    assert comb(9, 2) - len(missing) == 28 > 3 * 9
    hist = Counter(sum(e not in missing for e in m)
                   for m in patterns(9, 4) if strong(m))
    assert sum(hist.values()) == 72 and hist[4] == 0
    ordinary = ((1,4),(2,7),(3,8),(5,9))
    assert all(e not in missing for e in ordinary) and not strong(ordinary)
    return sorted(hist.items())


if __name__ == '__main__':
    import sys
    for k in range(5, int(sys.argv[1]) + 1 if len(sys.argv) > 1 else 8):
        print(k, check_family(k), flush=True)
    print('strong4', check_strong4())
