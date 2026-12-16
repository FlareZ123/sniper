#!/usr/bin/env python3
"""Exact rainbow-edge count for the split maximum-coordinate construction."""
from fractions import Fraction
from itertools import permutations
from math import factorial
import sys

def level(v):
    d = len(v)
    i = v.index(max(v))
    return d if i == 0 and v[1] != max(v[1:]) else d - 1 - i

def check(d):
    assert d >= 3
    base = extra = actual = 0
    for w in permutations(range(d + 1)):
        baseline = 0 < w.index(d) < d
        selected = level(w[:-1]) < level(w[1:])
        assert not baseline or selected
        assert selected == (baseline or
                            (w[0] == d and w[1] == d-1 and w[2] != d-2))
        base += baseline
        extra += selected and not baseline
        actual += selected
    n = factorial(d + 1)
    assert Fraction(base, n) == Fraction(d-1, d+1)
    assert Fraction(extra, n) == Fraction(d-2, (d-1)*d*(d+1))
    print(d, base, extra, actual, Fraction(actual, n))

if __name__ == "__main__":
    for d in range(3, int(sys.argv[1]) + 1 if len(sys.argv)>1 else 9):
        check(d)
