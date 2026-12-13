#!/usr/bin/env python3
"""Finite diagnostics for the optimal Jordan central product (Agent 40).
Uses exact integer arrays only. The unbounded theorem is analytic.
"""
from itertools import product
from math import comb
from collections import Counter
import numpy as np


def run(p, j):
    q = p ** j
    k = np.array(list(product(range(q), repeat=p)), dtype=np.int64)
    mat = np.array([[[comb(a, i-h) if i >= h else 0
                      for h in range(p)] for i in range(p)]
                    for a in range(q)], dtype=np.int64) % q
    ident = np.eye(p, dtype=np.int64)
    ds = (mat - ident) % q
    norm = np.array([sum(mat[(a*i) % q] for i in range(q)) % q
                     for a in range(q)])
    checks = 0
    for a in range(q):
        got = (k @ norm[a].T) % q
        expect = np.zeros_like(k)
        expect[:, -1] = (q // p * pow(a, p-1, p) * k[:, 0]) % q
        assert np.array_equal(got, expect)
        checks += len(k)
        if a % p:
            assert np.count_nonzero(np.all(k @ ds[a].T % q == 0, axis=1)) == q
    for ell in (2, 3, 5, 7):
        if (p-1) % ell:
            continue
        u = next(a for a in range(2, q) if a % p != 1 and pow(a, ell, q) == 1)
        t = mat[u][:, 0].copy()
        t[0] = 0
        cols = [ident[:, 0]]
        for _ in range(1, p):
            v = np.convolve(cols[-1], t)[:p] % q
            cols.append(v)
        T = np.stack(cols, axis=1)
        assert np.array_equal(T @ mat[1] % q, mat[u] @ T % q)
        V = ident.copy()
        for _ in range(ell):
            V = V @ T % q
        assert np.array_equal(V, ident)
        assert np.array_equal(T[:, 0], ident[:, 0])

    def roots(h, r):
        ra, rb = r
        order = p ** h
        ans = []
        for a in range(ra, q, p):
            if a * order % q:
                continue
            n = sum(mat[(a*i) % q] for i in range(order)) % q
            b = k[(k[:, 0] % p == rb) & np.all(k @ n.T % q == 0, axis=1)]
            if len(b):
                ans.append((a, b))
        return ans

    def pairs(h1, h2, r1, r2):
        total = 0
        for a, ka in roots(h1, r1):
            for b, kb in roots(h2, r2):
                left = ka @ ds[b].T % q
                right = kb @ ds[a].T % q
                L = Counter(map(tuple, left))
                R = Counter(map(tuple, right))
                total += sum(v * R.get(w, 0) for w, v in L.items())
        return total

    def ppower(n):
        if n == 0:
            return False
        while n % p == 0:
            n //= p
        return n == 1

    cases = 0
    for h1, h2 in [(j,j), (max(1,j-1),j), (j,j+1), (j+1,j+1)]:
        for r1, r2 in [((0,0),(0,0)), ((0,1),(0,0)), ((0,1),(0,1)),
                       ((1,0),(0,0)), ((1,0),(1,0)), ((1,1),(1,1)),
                       ((1,0),(0,1)), ((0,0),(1,1))]:
            if (h1 < j and any(r1)) or (h2 < j and any(r2)):
                continue
            n = pairs(h1,h2,r1,r2)
            if n:
                if r1[0] or r2[0]:
                    assert ppower(n), (p,j,h1,h2,r1,r2,n)
                else:
                    for ell in (2,3,5,7):
                        if (p-1) % ell == 0:
                            assert n % ell == 1, (p,j,h1,h2,r1,r2,n)
            if h1 <= j and h2 <= j:
                allowed = (r1[0] == r2[0] == 0 or r1[1] == r2[1] == 0)
                assert bool(n) == allowed, (p,j,h1,h2,r1,r2,n)
            if r1[0]*r2[1] == r1[1]*r2[0] and (h1 > j or not any(r1)) and (h2 > j or not any(r2)):
                assert n > 0
            cases += 1
    print(f'p={p} j={j}: {checks} exact norm checks, {cases} literal fiber pair counts PASS')


if __name__ == '__main__':
    for p,j in [(3,1), (3,2), (3,3), (5,1)]:
        run(p,j)
