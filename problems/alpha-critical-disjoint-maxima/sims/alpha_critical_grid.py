#!/usr/bin/env python3
"""Independent exact check of the column-clique/core counterexamples.
No external dependencies. n=k*k. Enumerate independent sets by general
bitmask include/exclude recursion, not the row/column formula of the proof.
For k=6,7 exploit vertex-label symmetry to test the two edge orbits.
"""
from functools import lru_cache


def graph(k):
    V = [(i, i) for i in range(k)] + [(i, j) for j in range(k) for i in range(k) if i != j]
    E = [(a, b) for a, (i, j) in enumerate(V) for b, (h, ell) in enumerate(V) if a < b and
         ((i == j and h != ell and i == h) or (i != j and h == ell and i == h)
          or (i != j and h != ell and j == ell))]
    return V, E


def alpha_and_min_core(n, E, k):
    N = [0] * n
    for a, b in E:
        N[a] |= 1 << b
        N[b] |= 1 << a
    @lru_cache(None)
    def go(S):
        if not S:
            return 0, 0
        bits = [i for i in range(n) if S >> i & 1]
        v = max(bits, key=lambda i: (N[i] & S).bit_count())
        a, b = go(S & ~(1 << v))
        c, d = go(S & ~(N[v] | (1 << v)))
        c += 1
        d += v < k
        if a == c:
            return a, min(b, d)
        return (a, b) if a > c else (c, d)
    return go((1 << n) - 1)


if __name__ == '__main__':
    for k in range(5, 8):
        V, E = graph(k)
        n = len(V)
        a, b = alpha_and_min_core(n, E, k)
        assert (n, a, b) == (k*k, 2*k-2, k-2)
        assert 2*b > k
        assert all(any(v in e for e in E) for v in range(n))
        test = E if k == 5 else [next(e for e in E if e[0] < k), next(e for e in E if e[0] >= k)]
        for e in test:
            a1, _ = alpha_and_min_core(n, [f for f in E if f != e], k)
            assert a1 == a+1, (k, e, a1)
        print(f'k={k}: n={n}, edges={len(E)}, alpha={a}, min core={b}, deletions checked={len(test)}: PASS')
