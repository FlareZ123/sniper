"""Floating-point diagnostic, not a proof: general dimension augmentation.
Requires numpy. Fixed seed; no network or data files.
"""
import numpy as np
rng = np.random.default_rng(20261202)
def psqrt(A):
    l, V = np.linalg.eigh(A)
    return (V * np.sqrt(np.maximum(l, 0))) @ V.conj().T
def sp(A, p):
    return np.sum(np.linalg.svd(A, compute_uv=False)**p)**(1/p)
def objective(B, Z, effects):
    X = psqrt(B)
    return sum(np.linalg.svd(X@E@X@Z, compute_uv=False).sum() for E in effects)
for p in [1.2, 1.5, 1.8, 1.95]:
    n, m = 4, 3
    r = p/(p-1)
    C = rng.normal(size=(n,n))+1j*rng.normal(size=(n,n))
    B = C@C.conj().T+np.eye(n)
    B /= sp(B,p)
    C = rng.normal(size=(n,n))+1j*rng.normal(size=(n,n))
    Z = C@C.conj().T+np.eye(n)
    Z /= sp(Z,r)
    Ws = [rng.normal(size=(n,k))+1j*rng.normal(size=(n,k)) for k in [3,2,4]]
    W = np.column_stack(Ws)
    l,V = np.linalg.eigh(W@W.conj().T)
    L = (V/l**.5)@V.conj().T
    Ws = [L@W for W in Ws]
    effects = [W@W.conj().T for W in Ws]
    v = np.linalg.svd(Ws[1].conj().T, full_matrices=True)[2].conj().T[:,-1]
    Q = Z@psqrt(B)@Ws[1]
    z = Z@psqrt(B)@v
    delta = np.linalg.norm(z-Q@np.linalg.lstsq(Q,z,rcond=None)[0])**2
    T = objective(B,Z,effects)
    kappa = (T+1)**2/delta
    expected = np.sqrt(1+kappa*delta)-T
    print("p",p,"T",T,"predicted gain coefficient",expected)
    for y in [1e-3,1e-5,1e-7]:
        w = y**(p-1)
        s = kappa*y*w*w
        if s >= 1:
            continue
        U = np.eye(n+1,dtype=complex)
        U[:n,:n] += (np.sqrt(1-s)-1)*np.outer(v,v.conj())
        U[:n,n] = -np.sqrt(s)*v
        U[n,:n] = np.sqrt(s)*v.conj()
        U[n,n] = np.sqrt(1-s)
        b = np.zeros((n+1,n+1),complex)
        b[:n,:n],b[n,n] = B,y
        zmat = np.zeros_like(b)
        zmat[:n,:n],zmat[n,n] = Z,w
        ee = []
        for i,E in enumerate(effects):
            e = np.zeros_like(b)
            e[:n,:n],e[n,n] = E,int(i==1)
            ee.append(U@e@U.conj().T)
        R = objective(b,zmat,ee)/(1+y**p)
        print("  y",y,"observed gain coefficient",(R-T)/y**p)
