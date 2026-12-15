#!/usr/bin/env python3
"""Exact return census and fourth-moment certificate for a nine-mode support.

Uses only Python's standard library. The finite census is exact; the
Riccati/Floquet implications are proved in the accompanying manuscript.
"""
from itertools import combinations_with_replacement

FREQUENCIES = (52, 54, 55, 58, 60, 71, 82, 86, -259)
A = (52, 54, 71, 82, -259)
B = (55, 58, 60, 86, -259)


def compositions(total, width, prefix=()):
    if width == 1:
        yield prefix + (total,)
        return
    for first in range(total + 1):
        yield from compositions(total - first, width - 1, prefix + (first,))


def returns(length):
    return [m for m in compositions(length, len(FREQUENCIES))
            if sum(a * s for a, s in zip(m, FREQUENCIES)) == 0]


def multiplicity(values):
    return tuple(values.count(s) for s in FREQUENCIES)


def main():
    assert sum(A[:-1]) == sum(B[:-1]) == 259
    assert sum(x*x for x in A[:-1]) == sum(x*x for x in B[:-1]) == 17385
    assert sum(x**4 for x in A[:-1]) == 86438529
    assert sum(x**4 for x in B[:-1]) == 88127937

    expected = {multiplicity(A), multiplicity(B)}
    census = {length: returns(length) for length in range(1, 8)}
    assert all(not census[n] for n in (1, 2, 3, 4, 6, 7)), census
    assert set(census[5]) == expected, census[5]
    assert len(census[5]) == 2

    positive = FREQUENCIES[:-1]
    reps = {tuple(sorted(t)) for t in combinations_with_replacement(positive, 4)
            if sum(t) == 259}
    assert reps == {tuple(sorted(A[:-1])), tuple(sorted(B[:-1]))}, reps

    q2 = 17385 + 259**2
    q4_a = 86438529 + 259**4
    q4_b = 88127937 + 259**4
    assert (q2, q4_a, q4_b) == (84466, 4586299090, 4587988498)
    g_a = -7*q2*q2 + 2*q4_a
    g_b = -7*q2*q2 + 2*q4_b
    assert (g_a, g_b, g_a-g_b) == (-40768937912, -40765559096, -3378816)

    # H_9 = -1680 (X+Y). H_13 = 462 (g_a X + g_b Y).
    # If H_9=0, then Y=-X, so H_13=-1,561,012,992 X != 0.
    assert 462 * (g_a - g_b) == -1561012992
    assert 14 * 120 == 1680
    assert 924 * 120 // (5*4) == 5544

    print("PASS: no returns of lengths 1-4, 6, 7")
    print("PASS: exactly two length-five returns:", A, "and", B)
    print("PASS: common Q2=84466; Q4 values:", q4_a, q4_b)
    print("PASS: if H9 cancels, H13 coefficient is -1561012992 times a nonzero monomial")


if __name__ == "__main__":
    main()
