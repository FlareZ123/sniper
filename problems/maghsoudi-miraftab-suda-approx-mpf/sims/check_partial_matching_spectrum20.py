#!/usr/bin/env python3
"""Exhaustive exact distribution and fixed-B optimization for matching + isolates.

Uses integer arithmetic only; no external dependencies.
m matched edges, s isolates, n=2m+s.
"""
from collections import Counter
from itertools import combinations, product
from math import comb


def verify(m, s):
    n = 2*m+s
    edges = list(combinations(range(n), 2))
    hist = Counter()
    for bits in product((0, 1), repeat=len(edges)):
        T = [[0]*n for _ in range(n)]
        for (u,v), t in zip(edges,bits):
            T[u][v] = t
            T[v][u] = 1-t
        q = sum(T[u^1][v] != T[v^1][u]
                for u,v in edges
                if u < 2*m and v < 2*m and u//2 != v//2)
        isolated_outdegree = sum(T[x][y] for x in range(2*m,n)
                                 for y in range(n))
        predicted = m+isolated_outdegree+q
        hist[predicted] += 1
        if n <= 4:
            best = n*n+1
            for values in product((0, 1), repeat=len(edges)):
                C = [[0]*n for _ in range(n)]
                for (u,v),value in zip(edges,values):
                    C[u][v] = C[v][u] = value
                err = sum((C[u^1][v] if u < 2*m else 0) != T[u][v]
                          for u in range(n) for v in range(n))
                best = min(best,err)
            assert best == predicted, (m,s,bits,predicted,best)
    expected = Counter()
    for y in range(2*m*s+1):
        for x in range(m*(m-1)+1):
            err = m+s*(s-1)//2+y+2*x
            expected[err] += (2**(m*m+s*(s-1)//2)
                              *comb(2*m*s,y)*comb(m*(m-1),x))
    assert hist == expected,(m,s,hist,expected)
    print(f"PASS m={m}, s={s}, n={n}, tournaments={2**len(edges)}")


if __name__ == "__main__":
    for m,s in ((0,2),(1,0),(1,1),(1,2),(2,0),(2,1)):
        verify(m,s)
