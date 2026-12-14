#!/usr/bin/env python3
"""Exact witnesses for the common-residue numeric-pairing theorem.

No nonstandard packages, search solver, floating-point arithmetic, or network.
The unbounded construction is proved in the companion mathematical note.
"""

from __future__ import annotations

from functools import lru_cache
from itertools import permutations


EXCEPTIONS = {(2, 2), (3, 0), (3, 2), (4, 0)}


def shifted(pairs, a):
    return tuple((x+a, y+a) for x, y in pairs)


def reflected(pairs, t):
    return tuple((2*t+1-x, 2*t+1-y) for x, y in pairs)


P1 = ((1, 2),)
P3 = ((1, 3), (2, 5), (4, 6))
P5 = ((1, 4), (2, 6), (3, 8), (5, 9), (7, 10))
P6 = ((1, 2), (3, 6), (4, 8), (5, 10), (7, 11), (9, 12))
P8 = ((1, 4), (2, 6), (3, 8), (5, 9),
      (7, 13), (10, 16), (11, 12), (14, 15))
P9 = ((1, 2), (3, 6), (4, 8), (5, 10), (7, 11),
      (9, 15), (12, 18), (13, 14), (16, 17))

BASES = {
    (5, 2): P5,
    (6, 0): P6,
    (6, 1): P3 + shifted(P3, 6),
    (6, 2): reflected(P6, 6),
    (7, 0): P6 + ((13, 14),),
    (8, 2): P8,
    (9, 0): P9,
    (9, 1): P3 + shifted(P3, 6) + shifted(P3, 12),
    (9, 2): reflected(P9, 9),
    (10, 0): P9 + ((19, 20),),
}


def compatible(t, c):
    return t*(2*t+1-c) % 3 == 0


def construct(t, c, a=0):
    """Partition {a+1,...,a+2t}; every pair sum has residue c.

    Return None exactly in the impossible cases of the proved theorem.
    Pair order is arbitrary. To handle arbitrary real offsets, sort the pairs
    by their sums and match them with offsets sorted in the same order.
    """
    assert isinstance(t, int) and t >= 0
    assert isinstance(c, int) and isinstance(a, int)
    c0 = (c-2*a) % 3
    if not compatible(t, c0) or (t, c0) in EXCEPTIONS:
        return None
    if t == 0:
        return ()
    if t == 1:
        return shifted(P1, a)
    if t == 3:
        return shifted(P3, a)
    assert t >= 5
    b = 5+(t-5) % 6
    blocks = (t-b)//6
    pairs = ()
    for j in range(blocks):
        pairs += shifted(BASES[(6, c0)], 12*j)
    pairs += shifted(BASES[(b, c0)], 12*blocks)
    return shifted(pairs, a)


def verify(pairs, t, c, a=0):
    assert pairs is not None
    flat = [v for pair in pairs for v in pair]
    assert len(pairs) == t
    assert sorted(flat) == list(range(a+1, a+2*t+1))
    sums = [x+y for x, y in pairs]
    assert all(s % 3 == c % 3 for s in sums)
    assert len(set(sums)) == t
    assert sum(sums) == t*(2*a+2*t+1)


def exhaustive(t, c):
    n = 2*t

    @lru_cache(None)
    def rec(mask, used):
        if not mask:
            return True
        lo = mask & -mask
        x = lo.bit_length()
        rest = mask ^ lo
        for y in range(x+1, n+1):
            bit = 1 << (y-1)
            s = x+y
            if rest & bit and s % 3 == c and not used & (1 << s):
                if rec(rest ^ bit, used | (1 << s)):
                    return True
        return False

    return rec((1 << n)-1, 0)


def check_k4():
    # Edges 01 and 23 form H; all four remaining edges are reserved.
    crossing = ((0, 2), (0, 3), (1, 2), (1, 3))
    weights = (0, 0, 1, 1)
    checked = 0
    for labels_h in ((1, 2), (2, 1)):
        for labels_c in permutations(range(3, 7)):
            sums = list(weights)
            for edge, label in zip(((0, 1), (2, 3)), labels_h):
                for v in edge:
                    sums[v] += label
            for edge, label in zip(crossing, labels_c):
                for v in edge:
                    sums[v] += label
            assert not (sums[2] % 3 == sums[3] % 3 == 0
                        and sums[2] != sums[3])
            checked += 1
    # The original weighted graph admits a completely explicit good labeling.
    edges = ((0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3))
    sums = list(weights)
    for edge, label in zip(edges, range(1, 7)):
        for v in edge:
            sums[v] += label
    assert sums == [6, 10, 13, 15]
    assert len(set(sums)) == 4
    return checked


def main():
    for (t, c), pairs in BASES.items():
        verify(pairs, t, c)
    small = 0
    for t in range(5):
        for c in range(3):
            predicted = compatible(t, c) and (t, c) not in EXCEPTIONS
            assert exhaustive(t, c) == predicted
            small += 1
    constructed = 0
    for t in range(101):
        for a in range(-4, 5):
            for c in range(3):
                pairs = construct(t, c, a)
                if pairs is not None:
                    verify(pairs, t, c, a)
                    # Several explicit integral offsets illustrate the general
                    # monotonicity proof. This finite check is not that proof.
                    offsets = sorted((17*j*j-59*j) % 103-51 for j in range(t))
                    pair_sums = sorted(x+y for x, y in pairs)
                    finals = [u+v for u, v in zip(offsets, pair_sums)]
                    assert all(x < y for x, y in zip(finals, finals[1:]))
                    constructed += 1
    print('PASS', len(BASES), 'base certificates;', small, 'small exact cases;',
          constructed, 'translated constructions;', check_k4(), 'K4 assignments')


if __name__ == '__main__':
    main()
