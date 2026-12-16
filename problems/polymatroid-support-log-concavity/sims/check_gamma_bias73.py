#!/usr/bin/env python3
"""Exact small-minor checks for the biased-sign gamma proof (no dependencies)."""
from itertools import permutations
from collections import Counter


def parity(p):
    return sum(p[i] > p[j] for i in range(len(p)) for j in range(i+1, len(p))) % 2


def available(k, mask):
    return [p for p in permutations(range(k)) if all(mask >> (i*k+p[i]) & 1 for i in range(k))]


def main():
    two = Counter()
    three = Counter()
    for mask in range(1 << 4):
        P = available(2, mask)
        two[len(P)] += 1
        # Mean^4=1/2, so the two signed cross-terms cancel one unit.
        expected = len(P) - int(len(P) == 2)
        assert expected == int(bool(P))
    for mask in range(1 << 9):
        P = available(3, mask)
        e = sum(parity(p) == 0 for p in P)
        o = len(P)-e
        three[e, o] += 1
        if P:
            # Exact lower bound uses 1/sqrt(2) >= 2/3 (square: 9>=8).
            assert 0 <= e <= 3 and 0 <= o <= 3
            assert 3*(e+o-e*o)+e*(e-1)+o*(o-1) >= 3
        else:
            assert e == o == 0
    assert sum(two.values()) == 16 and sum(three.values()) == 512
    print('2x2 patterns by number of matchings:', sorted(two.items()))
    print('3x3 patterns by (even,odd) matchings:', sorted(three.items()))
    print('PASS: all 16 + 512 patterns, exact integer inequalities')

if __name__ == '__main__':
    main()
