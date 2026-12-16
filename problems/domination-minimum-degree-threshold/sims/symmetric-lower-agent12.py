#!/usr/bin/env python3
"""Exact local checks for the symmetric soft-clause lower construction."""
from collections import Counter
from itertools import product
from fractions import Fraction


def require(c, msg):
    if not c:
        raise AssertionError(msg)


A = (0b000011, 0b000101, 0b010100, 0b111000)
B = (0b000011, 0b000101, 0b011000, 0b101001)


def miss(es, s):
    return sum(s & e == 0 for e in es)


def main():
    hs, js = [], []
    for es in (A, B):
        h = Counter(miss(es, s) for s in range(64))
        j = Counter()
        for s in range(64):
            j[miss(es, s)] += s.bit_count()
        hs.append(tuple(h[i] for i in range(5)))
        js.append(tuple(j[i] for i in range(5)))
    require(hs[0] == hs[1] == (29, 20, 10, 4, 1), 'histogram')
    require(js == [(113, 55, 19, 5, 0), (112, 56, 20, 4, 0)], 'moment histogram')
    require(Fraction(js[0][0] - js[1][0], hs[0][0]) == Fraction(1, 29), 'gap')
    # Cross clauses use disjoint copies; unhit count is the product.
    checked = 0
    for a, b in product(range(64), repeat=2):
        left = a | (b << 6)
        clauses = [e | (f << 6) for e in A for f in B]
        require(miss(clauses, left) == miss(A, a) * miss(B, b), 'cross count')
        checked += 1
    # Verify mean and variance of the uniform nonempty bit group exactly.
    for t in range(1, 12):
        k = t + 1
        values = [s.bit_count() for s in range(1, 1 << k)]
        mean = Fraction(sum(values), len(values))
        var = Fraction(sum(v*v for v in values), len(values)) - mean*mean
        require(mean == Fraction(k, 2) + Fraction(k, 2*((1<<k)-1)), 'group mean')
        require(var <= Fraction(k, 2), 'group variance')
    print('PASS equal U histogram', hs[0], 'moments', js)
    print('PASS', checked, 'cross-clause assignments; 11 exact group moments')


if __name__ == '__main__':
    main()
