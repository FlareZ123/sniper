#!/usr/bin/env python3
"""Exhaustive exact arithmetic for the bounded nonunit-core inequality."""
from collections import defaultdict
from fractions import Fraction as Q
from math import prod

def words(cap, length):
    yield ()
    if length:
        for x in range(2, cap + 1):
            for tail in words(cap // x, length - 1):
                yield (x,) + tail

def bound(f, p, q):
    X = prod(f)
    U = sum(prod(f[:j]) for j in range(1, len(f) + 1))
    S = sum(prod(f[-j:]) for j in range(1, len(f) + 1))
    I = sum(prod(f[l:r]) for l in range(len(f))
            for r in range(l + 2, len(f) + 1))
    u, v = Q(U, X), Q(S, X)
    return (Q(1, 6)*(2 - 1/u - 1/v)
            + Q(I, 4*X)/max(u, v) + 1/(p*u) + 1/(q*v))

def main():
    stats = defaultdict(lambda: [0, Q(0)])
    for f in words(23, 4):
        if len(f) < 2:
            continue
        X = prod(f)
        for p in range(2, 6):
            for q in range(2, 6):
                if p*q < X + 2:
                    continue
                b = bound(f, p, q)
                assert b <= 1, (f, p, q, b)
                stats[len(f)][0] += 1
                stats[len(f)][1] = max(stats[len(f)][1], b)
    expected = {2: [152, Q(5, 6)], 3: [49, Q(29, 35)],
                4: [3, Q(343, 450)]}
    assert dict(stats) == expected, stats
    for length, (n, maximum) in sorted(stats.items()):
        print(length, n, maximum)
    print("All 204 exact bounded-core inequalities passed.")

if __name__ == "__main__":
    main()
