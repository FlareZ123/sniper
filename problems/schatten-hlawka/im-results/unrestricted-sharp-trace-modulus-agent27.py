#!/usr/bin/env python3
"""Numerical corroboration of the sharp universal square-root trace modulus."""
import numpy as np

def nuc(B):
    return np.linalg.svd(B, compute_uv=False).sum()

def deficits(B):
    w = np.array([nuc(b) for b in B])
    W = w.sum()
    n = W - nuc(sum(B))
    E = sum(w[i] + w[j] - nuc(B[i] + B[j])
            for i in range(len(B)) for j in range(i))
    return W, n, E

def random_check():
    rng = np.random.default_rng(20261130)
    highest = 0.
    for _ in range(1200):
        d, k, m = rng.integers(1, 8, size=3)
        m = max(m, 2)
        B = []
        for i in range(m):
            r = rng.integers(0, min(d,k)+1)
            L = rng.normal(size=(d,r)) + 1j*rng.normal(size=(d,r))
            R = rng.normal(size=(k,r)) + 1j*rng.normal(size=(k,r))
            B.append((L @ R.conj().T) * 10.**rng.uniform(-4, 4))
        W, n, E = deficits(B)
        if W == 0:
            continue
        assert n*n <= 2*W*max(E,0) + 1e-10*W*W, (W,n,E)
        if E > 1e-13*W:
            highest = max(highest,n/(W*E)**.5)
    print('1200 random complex rectangular families pass; max observed ratio', highest)

def fourier(m, s):
    r = (m-1)//2
    phases = np.exp(2j*np.pi*np.arange(m)[:,None]*np.arange(1,r+1)[None,:]/m)
    A = phases @ phases.conj().T
    z = (s/r)*A.imag[np.triu_indices(m,1)]
    E = np.sum(2*z*z/(1+np.sqrt(1-z*z)))
    W, n = m, m*s
    assert abs(np.sum(A.imag[np.triu_indices(m,1)]**2) - m*m*r/4) < 1e-8*m*m*r
    if m <= 11:
        u = np.column_stack((np.full(m,np.sqrt(1-s)),np.sqrt(s/r)*phases))
        mats = [np.outer(a,a) for a in u]
        W0,n0,E0 = deficits(mats)
        assert abs(W-W0) < 1e-10*m and abs(n-n0) < 1e-10*m
        assert abs(E-E0) < 1e-10*m*m
    return n/(W*E)**.5, np.sqrt(2*(1-1/m))

if __name__ == '__main__':
    random_check()
    for m in [3,5,11,101,501]:
        ratio,lim=fourier(m,1e-3)
        print(f'm={m:3} ratio={ratio:.12f} limit_s0={lim:.12f}')
