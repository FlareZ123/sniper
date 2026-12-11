#!/usr/bin/env python3
"""Exact small-field checks of the common and heterogeneous affine-coset laws.
Uses the direct unordered edge profile, independently of the derived formulas.
"""
from collections import Counter
from fractions import Fraction
from itertools import product
from functools import reduce
from operator import xor
from check_bilinear_parity5 import matrices, rank, mul, direct_profile


def xsum(xs):
    return reduce(xor, xs, 0)


def span(xs):
    out = {0}
    for x in xs:
        out |= {y ^ x for y in out}
    return tuple(sorted(out))


def dot(x, y):
    return (x & y).bit_count() & 1


def subspaces(d):
    out = {(0,)}
    for x in range(1, 1 << d):
        out |= {span(list(s) + [x]) for s in out}
    return sorted(out, key=lambda s: (len(s), s))


def common(rows, L, offsets):
    m = len(offsets)
    q = 1 << len(rows)
    table = [[dot(mul(rows, x), y) for y in range(q)] for x in range(q)]
    R = tuple(x for x in L if all(not table[x][y] for y in L))
    r = (len(L) // len(R)).bit_length() - 1
    # Find one linear complement to the radical, without assuming alternating B.
    N = next(N for N in subspaces(len(rows)) if len(N) == 1 << r and
             set(N) <= set(L) and set(N) & set(R) == {0})
    ys = tuple(next(y ^ n for n in N if all(not table[y ^ n][v] for v in N)) for y in offsets)
    gs = [sum(table[y][v] << j for j, v in enumerate(R)) for y in ys]
    total = xsum(gs)
    t = rank(gs)
    code = {sum(table[y][v] << j for j, y in enumerate(ys)) for v in R}
    assert len(code) == 1 << t
    d0 = direct_profile(ys, table)
    hist = Counter(direct_profile(tuple(y ^ x for y, x in zip(offsets, xs)), table)
                   for xs in product(L, repeat=m))
    den = len(L) ** m
    for d in range(1 << m):
        if d.bit_count() & 1:
            assert hist[d] == 0
        else:
            if total:
                p = Fraction(1, 1 << (m - 1))
            else:
                p = Fraction((1 << r) - 1, 1 << (r + m - 1))
                p += Fraction(int(d ^ d0 in code), 1 << (r + t))
            assert Fraction(hist[d], den) == p, (rows, L, offsets, d, hist[d], p)
    return 1 << m


def heterogeneous(rows, Ls, offsets):
    m = len(offsets)
    q = 1 << len(rows)
    table = [[dot(mul(rows, x), y) for y in range(q)] for x in range(q)]
    hist = Counter(direct_profile(tuple(y ^ x for y, x in zip(offsets, xs)), table)
                   for xs in product(*Ls))
    den = sum(hist.values())
    for A in range(1, 1 << (m - 1)):
        # A is one representative of an unordered nontrivial cut.
        sa = span(x for i, L in enumerate(Ls) if (A >> i) & 1 for x in L)
        sb = span(x for i, L in enumerate(Ls) if not ((A >> i) & 1) for x in L)
        ya = xsum(y for i, y in enumerate(offsets) if (A >> i) & 1)
        yb = xsum(y for i, y in enumerate(offsets) if not ((A >> i) & 1))
        # Compute cross pairing rank and both radical tests directly.
        right = [v for v in sb if all(not table[u][v] for u in sa)]
        left = [u for u in sa if all(not table[u][v] for v in sb)]
        r = (len(sa) // len(left)).bit_length() - 1
        assert len(sb) // len(right) == 1 << r
        if any(table[ya][v] for v in right) or any(table[u][yb] for u in left):
            predicted = 0
        else:
            u = next(u for u in sa if all(not table[ya ^ u][v] for v in sb))
            v = next(v for v in sb if all(not table[u2][yb ^ v] for u2 in sa))
            predicted = Fraction((-1) ** table[ya ^ u][yb ^ v], 1 << r)
        measured = Fraction(sum(n * (-1) ** ((A & d).bit_count() & 1) for d, n in hist.items()), den)
        assert predicted == measured, (rows, Ls, offsets, A, predicted, measured)
    return (1 << (m - 1)) - 1


if __name__ == '__main__':
    c = h = 0
    # Exhaustive common-coset laws through d=2, m=4; d=3 all m<=2.
    for d, maxm in [(0, 4), (1, 4), (2, 4), (3, 2)]:
        for rows in matrices(d):
            for L in subspaces(d):
                for m in range(1, maxm+1):
                    for offsets in product(range(1 << d), repeat=m):
                        c += common(rows, L, offsets)
    # All heterogeneous affine cosets d<=2, m<=3, quotient representatives only.
    for d, maxm in [(0, 3), (1, 4), (2, 3)]:
        affine = []
        for L in subspaces(d):
            affine.extend((L, y) for y in range(1 << d) if y == min(y ^ x for x in L))
        for rows in matrices(d):
            for m in range(1, maxm+1):
                for labels in product(affine, repeat=m):
                    Ls, ys = zip(*labels)
                    h += heterogeneous(rows, Ls, ys)
    print(f'PASS: {c} common-coset profile entries and {h} heterogeneous-coset Fourier coefficients')
