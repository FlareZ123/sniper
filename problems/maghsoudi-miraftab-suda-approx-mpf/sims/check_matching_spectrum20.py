#!/usr/bin/env python3
"""Exhaustive exact tournament spectrum for one prescribed matching factor.

For m<=3 enumerate all 2^(m(2m-1)) tournaments, compare their
fixed-matching optimum formula to the claimed binomial histogram.
For m<=2 also brute-force all C graphs and verify the literal minimum.
"""
from collections import Counter
from itertools import combinations, product
from math import comb


def verify(m):
    n = 2*m
    edges = list(combinations(range(n), 2))
    matching = [[0]*n for _ in range(n)]
    for a in range(m):
        matching[2*a][2*a+1] = matching[2*a+1][2*a] = 1
    hist = Counter()
    for bits in product((0, 1), repeat=len(edges)):
        T = [[0]*n for _ in range(n)]
        for (u, v), t in zip(edges, bits):
            T[u][v] = t
            T[v][u] = 1-t
        q = sum(T[u^1][v] != T[v^1][u]
                for u,v in edges if u//2 != v//2)
        assert q % 2 == 0
        predicted = m+q
        hist[q//2] += 1
        if m <= 2:
            actual = n*n+1
            for values in product((0, 1), repeat=len(edges)):
                C = [[0]*n for _ in range(n)]
                for (u,v),value in zip(edges,values):
                    C[u][v] = C[v][u] = value
                err = sum(C[u^1][v] != T[u][v]
                          for u in range(n) for v in range(n))
                actual = min(actual, err)
            assert predicted == actual, (m, bits, predicted, actual)
    expected = {r: 2**(m*m)*comb(m*(m-1),r)
                for r in range(m*(m-1)+1)}
    assert hist == expected, (m, hist, expected)
    print(f"PASS m={m}, tournaments={2**len(edges)}, "
          f"spectrum={dict(sorted(hist.items()))}")


if __name__ == "__main__":
    for m in (1, 2, 3):
        verify(m)
