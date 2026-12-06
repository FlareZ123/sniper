#!/usr/bin/env python3
"""Exact small-prime-field diagnostics for the weighted minor-product theorem."""
from itertools import combinations, permutations
import numpy as np
from rectangular_determinant_parity_agent29 import matrices


def det_batch(M, q):
    n = M.shape[-1]
    if n == 0:
        return np.ones(len(M), dtype=np.int64)
    z = np.zeros(len(M), dtype=np.int64)
    for p in permutations(range(n)):
        sign = (-1) ** sum(p[i] > p[j] for i in range(n) for j in range(i+1, n))
        z += sign * np.prod(M[:, np.arange(n), p], axis=1, dtype=np.int64)
    return z % q


def minors(X, q):
    d, r = X.shape[1:]
    yield np.ones(len(X), dtype=np.int64)
    for h in range(1, min(d, r)+1):
        for I in combinations(range(d), h):
            for J in combinations(range(r), h):
                yield det_batch(X[:, I, :][:, :, J], q)


def basis(rows, q):
    # Incremental modular row elimination; rows are codeword evaluations.
    pivots = {}
    inv = [0] + [pow(x, -1, q) for x in range(1, q)]
    for row in rows:
        v = row.copy() % q
        while np.any(v):
            i = int(np.flatnonzero(v)[0])
            if i in pivots:
                v = (v - v[i] * pivots[i]) % q
            else:
                pivots[i] = v * inv[int(v[i])] % q
                break
    return list(pivots.values())


def main():
    rng = np.random.default_rng(29120602)
    sampled = sharp = 0
    for q, d, r in [(2, 1, 3), (2, 2, 3), (2, 3, 3), (3, 1, 3), (3, 2, 2), (3, 2, 3), (5, 1, 3), (5, 2, 2), (7, 2, 2)]:
        X = matrices(q, d, r)
        T = (q-1)*(d+r-1)
        for _ in range(80):
            v = np.ones(len(X), dtype=np.int64)
            for _ in range(T-1):
                B = rng.integers(q, size=(r, d), dtype=np.int64)
                A = rng.integers(q, size=(r, r), dtype=np.int64)
                v = v * det_batch(A + B @ X, q) % q
            assert int(v.sum()) % q == 0, (q,d,r)
            sampled += 1
        v = np.ones(len(X), dtype=np.int64)
        for s in range(d+r-1):
            B = np.fromfunction(lambda j,i: j+i == s, (r,d), dtype=int).astype(np.int64)
            for a in range(1,q):
                v = v * det_batch(np.eye(r,dtype=np.int64)+a*(B@X), q) % q
        assert int(np.count_nonzero(v)) == 1 and v[0] == 1
        sharp += 1
    print(f'PASS: {sampled} weighted affine systems, {sharp} exact sharpness rectangles')
    for q,d,r in [(2,1,3),(2,2,2),(2,2,3),(2,3,3),(3,1,3),(3,2,2),(5,1,2)]:
        X = matrices(q,d,r)
        N = len(X); T=(q-1)*(d+r-1)
        C1=list(minors(X,q)); C=[C1[0]]; dims=[1]
        for j in range(1,T+1):
            C = basis((a*b for a in C for b in C1),q)
            dims.append(len(C))
        assert dims[-1]==N and dims[-2]==N-1
        if q>=3 and T>=2:
            assert dims[-3]==N-dims[1]
        print(f'q={q}, d={d}, r={r}: dimensions {dims}')


if __name__=='__main__':
    main()
