#!/usr/bin/env python3
"""Exact CRT count of the congruence certificate embedded in SunDensityCritic.lean.

No third-party packages, no primality assumption, no discovery search.
Optional --segmented performs a second, literal period census using NumPy.
"""
from collections import Counter
from functools import lru_cache
from math import gcd, prod
from pathlib import Path
import argparse
import re

P = 6983776800
Q = (32, 27, 25, 7, 11, 13, 17, 19)
EXPECTED = (5457548818, 6667179270, 6879028632, 5245699456)


def load_certificate():
    text = Path(__file__).with_name('SunDensityCritic.lean').read_text(encoding='utf-8')
    body = text.split('def rows : List Row := [', 1)[1].split(']', 1)[0]
    rows = [tuple(map(int, x)) for x in re.findall(r'⟨(\d+),(\d+),(\d+),(\d+),(\d+)⟩', body)]
    assert len(rows) == 379
    assert prod(Q) == P and all(gcd(q, r) == 1 for i, q in enumerate(Q) for r in Q[i+1:])
    A, B = set(), set()
    for p, d, a, b, c in rows:
        assert 1 < p <= 3000000 and 0 < d and P % d == 0
        assert pow(2, d, p) == 1 and all(0 <= x <= d for x in (a, b, c))
        if a < d:
            assert (3 * pow(2, a, p) + 1) % p == 0
            A.add((d, a))
        if b < d:
            assert (2 * pow(2, b, p) - 3) % p == 0
            B.add((d, b))
        if c < d:
            assert (4 * pow(2, c, p) - 5) % p == 0
            B.add((d, c))
    assert (len(A), len(B), len(A | B)) == (289, 533, 820)
    return A, B


def count_union(classes):
    """Count the union of k = r (mod d) over one full period by CRT.

    At depth i the active mask records exactly the congruences compatible
    with the fixed prefix of CRT coordinates. A class with all remaining
    moduli 1 covers the entire remaining product. Otherwise the choices
    of the next coordinate are disjoint, and their counts add. Grouping
    equal masks is just multiplication by the number of such choices.
    """
    classes = sorted(classes)
    divisors = [[gcd(d, q) for q in Q] for d, _ in classes]
    masks = [[sum(1 << j for j, (d, r) in enumerate(classes)
                  if x % divisors[j][i] == r % divisors[j][i])
              for x in range(q)] for i, q in enumerate(Q)]
    finish = [sum(1 << j for j in range(len(classes))
                  if all(g == 1 for g in divisors[j][i:]))
              for i in range(len(Q)+1)]
    sizes = [prod(Q[i:]) for i in range(len(Q)+1)]

    @lru_cache(None)
    def go(i, active):
        if active == 0:
            return 0
        if active & finish[i]:
            return sizes[i]
        assert i < len(Q)
        grouped = Counter(active & mask for mask in masks[i])
        return sum(mult * go(i+1, mask) for mask, mult in grouped.items())

    value = go(0, (1 << len(classes))-1)
    print(f'classes={len(classes)} union={value} states={go.cache_info().currsize}')
    return value


def segmented_union(classes, chunk=10000000):
    """Independent literal census; optional NumPy vectorized count."""
    import numpy as np
    total = 0
    for lo in range(0, P, chunk):
        size = min(chunk, P-lo)
        covered = np.zeros(size, dtype=bool)
        for d, r in classes:
            covered[(r-lo) % d::d] = True
        total += int(np.count_nonzero(covered))
    return total


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--segmented', action='store_true')
    args = parser.parse_args()
    A, B = load_certificate()
    a, b, u = map(count_union, (A, B, A | B))
    both = a + b - u
    assert (a, b, u, both) == EXPECTED
    assert 4*both > 3*P
    print(f'PASS: intersection={both}/{P}; greater than 3/4 by {4*both-3*P}/(4P)')
    if args.segmented:
        a2, b2, u2 = map(segmented_union, (A, B, A | B))
        assert (a2, b2, u2) == (a, b, u)
        print('PASS: independent literal segmented census agrees')


if __name__ == '__main__':
    main()
