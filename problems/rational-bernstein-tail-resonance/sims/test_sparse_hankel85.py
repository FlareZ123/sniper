#!/usr/bin/env python3
"""Finite diagnostics: blockwise Schur rank, wrap rank, sample singular tail.
These are not proofs of Gevrey or analytic estimates."""
import numpy as np

rng = np.random.default_rng(20261212)
count = 0
max_rank = 0
max_tail_violation = 0.0

for blocks in (2, 4, 6):
    m = 8
    N = blocks*m
    for n in (1, 2, 3):
        for terms in (1, 2, 3):
            X = rng.normal(size=(N,n))+1j*rng.normal(size=(N,n))
            Y = rng.normal(size=(N,n))+1j*rng.normal(size=(N,n))
            K = X @ Y.T
            transformed = np.zeros_like(K)
            for k in range(terms):
                left = rng.normal(size=N)+1j*rng.normal(size=N)
                right = rng.normal(size=N)+1j*rng.normal(size=N)
                transformed += left[:,None]*K*right[None,:]
            rank = np.linalg.matrix_rank(transformed, tol=1e-8)
            assert rank <= n*terms
            max_rank = max(max_rank,rank)
            # Simultaneous compression/shift on every block, then summation.
            idx = [np.concatenate([np.arange(j*m+t,j*m+t+4) for j in range(blocks)])
                   for t in (0,2,4)]
            wrapped = sum(transformed[np.ix_(i,i)] for i in idx)
            assert np.linalg.matrix_rank(wrapped,tol=1e-8) <= 3*n*terms
            count += 1

# Direct sum of periodic Hankel blocks: singular values are absolute DFT samples.
for blocks in (2,4,8):
    for m in (8,12,16):
        size=blocks*m
        data=[rng.normal(size=m)+1j*rng.normal(size=m) for _ in range(blocks)]
        H=np.zeros((size,size),complex)
        idx=np.arange(m)
        for j,h in enumerate(data):
            H[j*m:(j+1)*m,j*m:(j+1)*m] = h[(idx[:,None]+idx[None,:])%m]
        samples=np.sort(np.concatenate([abs(np.fft.fft(h)) for h in data]))[::-1]
        sv=np.linalg.svd(H,compute_uv=False)
        assert np.allclose(samples,sv,atol=1e-10)
        for R in (1,3,7):
            L=(rng.normal(size=(size,R))+1j*rng.normal(size=(size,R))) @ rng.normal(size=(R,size))
            err=np.linalg.svd(H-L,compute_uv=False)
            violation=np.max(sv[R:]-err[:size-R])
            max_tail_violation=max(max_tail_violation,float(violation))
            assert violation<1e-9
            for q in (0.25,0.5,1.0):
                assert np.sum(samples[R:]**q)<=np.sum(err**q)+1e-8
                count += 1

print('PASS:',count,'blockwise-rank/wrap and singular-sample-tail checks; max rank',max_rank,
      '; max singular tail violation',max_tail_violation)
