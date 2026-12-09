#!/usr/bin/env python3
"""Deterministic finite diagnostics for the character-block obstruction.
The theorem is analytic; these tests check finite matrix identities and constants.
No external dependency other than NumPy. Seed 501206.
"""
import numpy as np
from functools import lru_cache

rng = np.random.default_rng(501206)

@lru_cache(None)
def weight(n):
    n = abs(n)
    if n <= 1:
        return n
    if n % 2 == 0:
        return weight(n//2)
    return 1 + min(weight(n//2), weight(n//2+1))

for k in range(1, 257):
    h = (4**k-1)//3
    assert weight(h) == k
    assert weight(2*4**k-h) >= k-1

# Independently enumerate small representations and compare minimum weights.
reach = {0}
seen = {0:0}
for w in range(1, 6):
    reach = {x+s*(1<<j) for x in reach for j in range(9) for s in (-1,1)}
    for x in reach:
        seen.setdefault(x, w)
for n in range(256):
    assert weight(n) == seen[n]

cases = 0
for t in range(1, 6):
    q = 2**t
    H = np.array([[(-1)**((x & a).bit_count()) for a in range(q)] for x in range(q)],dtype=np.int64)
    for b in range(1, 5):
        N = b*q
        for trial in range(40):
            labels = [rng.permutation(np.tile(np.arange(q), b)) for i in range(b)]
            A = np.vstack([rng.choice([-1,1],(q,1))*H[:,a]*rng.choice([-1,1],(1,N)) for a in labels])
            n = int(rng.integers(N//2+1,N+1))
            R = np.sort(rng.choice(N,n,replace=False))
            C = np.sort(rng.choice(N,n,replace=False))
            L = np.setdiff1d(np.arange(N),C)
            X = A[np.ix_(R,C)].copy()
            Y = X.copy()
            mask = rng.random((n,n)) < rng.uniform(0,.15)
            Y[mask] *= -1
            e = mask.sum(1); E = int(e.sum())
            YY = Y@Y.T
            np.fill_diagonal(YY,0)
            twoC = max(0,int(YY.max()))
            D = [H@np.bincount(a[L], minlength=q) for a in labels]
            qM = min(int(np.abs(d).sum()) for d in D)
            abs_total = 0
            upper = 0
            for i in range(b):
                I = np.flatnonzero(R//q==i); x = R[I]%q; r = len(I)
                G = A[np.ix_(R[I],L)]@A[np.ix_(R[I],L)].T
                if r:
                    assert np.array_equal(np.abs(G),np.abs(D[i][x[:,None]^x[None,:]]))
                    assert np.array_equal(X[I]@X[I].T+G,N*np.eye(r,dtype=np.int64))
                    assert G.sum() <= N*r
                    assert np.all(G >= -twoC-2*(e[I,None]+e[None,I]))
                abs_total += int(np.abs(G).sum())
                upper += N*r+2*twoC*r*(r-1)+8*(r-1)*int(e[I].sum())
            assert (2*n-N)*qM <= abs_total <= upper
            assert upper <= N*n+2*twoC*(q-1)*n+8*(q-1)*E
            cases += 1
print(f'PASS: {cases} independent character-block trials; signed weights k=1..256; exhaustive small signed-sum comparison n=0..255')
