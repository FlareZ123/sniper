#!/usr/bin/env python3
"""Exact small-gap regression for Sun's one-doubled-slot theorem.
This is a sanity check; the unbounded proof is in the manuscript.
"""
from itertools import combinations, product, accumulate


def weighted(A, n):
    out = set()
    for C in combinations(A, n):
        t = sum(C)
        out.update(t + b for b in C)
    return out


def test():
    count = 0
    max_gap = 3
    for n in range(3, 7):
        by_n = 0
        for m in range(n+1, min(n+4, 10)+1):
            for gaps in product(range(1, max_gap+1), repeat=m-1):
                A = (0, *accumulate(gaps))
                S = weighted(A, n)
                B = (n+1)*(m-n)+n-(m==n+1)
                assert len(S) >= B, (n, A, S, B)
                assert (len(S)==B) == (len(set(gaps))==1), (n, A, S, B)
                if m >= n+2:
                    P = weighted(A[:-1], n)
                    x = A[-n-1:]
                    t = sum(x)
                    assert max(P) == t - (x[-1]-x[-2])
                    extra = len(S-P)
                    assert extra >= n
                    if extra == n:
                        assert len(set(gaps[-n:]))==1
                        g = gaps[-1]
                        assert gaps[-n-1] >= n*g
                        old = A[:-1]
                        D = {b-a for a,b in combinations(old[-n-1:],2)}
                        assert len(D)>=2*n-1
                count += 1
                by_n += 1
        print(f'n={n}: {by_n} exact gap words', flush=True)
    print(f'PASS {count} words')


if __name__ == '__main__':
    test()
