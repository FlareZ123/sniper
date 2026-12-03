#!/usr/bin/env python3
"""Exact exhaustive certificate for the seven-color counterexample."""
from fractions import Fraction
from itertools import combinations

U = frozenset(range(3, 7))
D = frozenset(range(3))
A = tuple(map(frozenset, (
    (0, 3, 5), (0, 4, 6), (1, 3, 6), (1, 4, 5), (2, 3, 4), (2, 5, 6),
    (3, 4, 5), (3, 4, 6), (3, 5, 6), (4, 5, 6),
)))


def minimal_transversals(edges):
    result = []
    for size in range(8):
        for subset in combinations(range(7), size):
            t = frozenset(subset)
            if all(t & e for e in edges) and not any(r <= t for r in result):
                result.append(t)
    return frozenset(result)


def weight(ts):
    return sum((Fraction(1, 3 ** len(t)) for t in ts), Fraction(0))


def main():
    assert len(A) == len(set(A)) == 10 and all(len(e) == 3 for e in A)
    assert len(D) == 3 and D not in A
    before = minimal_transversals(A)
    after = minimal_transversals(A + (D,))
    assert before == frozenset(A)
    assert after == frozenset(e for e in A if e & D)
    assert len(before) == 10 and len(after) == 6
    w0, w1 = weight(before), weight(after)
    assert (w0, w1, w1 / w0) == (Fraction(10, 27), Fraction(2, 9), Fraction(3, 5))
    print(f"PASS: 128 subsets per family; W={w0}, W'={w1}, ratio={w1/w0}")


if __name__ == '__main__':
    main()
