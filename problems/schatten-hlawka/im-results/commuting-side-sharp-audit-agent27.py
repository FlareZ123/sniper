"""Floating-point corroboration; the analytic proof is authoritative.
Requires numpy; fixed seed 20261130. Run python3 this_file.py.
"""
import numpy as np
rng = np.random.default_rng(20261130)
def unitary(d):
    z = rng.normal(size=(d,d)) + 1j*rng.normal(size=(d,d))
    q, r = np.linalg.qr(z)
    diagonal = np.diag(r)
    return q * (diagonal / np.abs(diagonal))[None, :]
def nuc(a):
    return np.linalg.svd(a, compute_uv=False).sum()
def check(weights, frames):
    mats = [w[:,None] * v.conj().T for w,v in zip(weights,frames)]
    total = sum(w.sum() for w in weights)
    n = total - nuc(sum(mats))
    E = sum(weights[i].sum()+weights[j].sum()-nuc(mats[i]+mats[j])
            for i in range(len(mats)) for j in range(i))
    d = weights.sum(axis=0)
    active = d>0
    if not active.any():
        return 0
    d = d[active]
    w = weights[:,active]
    p = w/d
    c = sum(v[:,active]*pi for v,pi in zip(frames,p))
    V = sum((wi*np.sum(np.abs(v[:,active]-c)**2,axis=0)).sum()
            for wi,v in zip(w,frames))
    H = (c.conj().T@c)*np.sqrt(d[:,None]*d[None,:])
    Delta = H - np.diag(d)
    Q = (abs(Delta)**2/(d[:,None]+d[None,:])).sum()
    tol = 1e-8*max(1,total)
    assert Q <= 4*E-.75*V+tol, (n,E,Q,V)
    assert n <= 4*E-.25*V+tol, (n,E,Q,V)
    return n/E if E>tol else 0
largest=0
for _ in range(1200):
    d = int(rng.integers(2,10)); m=int(rng.integers(2,9))
    w = 10.**rng.uniform(-5,5,(m,d)); w[rng.random(w.shape)<.5]=0
    frames=[unitary(d) for _ in range(m)]
    largest=max(largest,check(w,frames))
print('1200 complex unequal-weight/rank-deficient families passed; maximum ratio',largest)
for m in [3,5,10,50,100,1000,10000]:
    c=1/(m-1)
    n=1/(1+np.sqrt(1-1/m))
    e=2*c*c/((1+np.sqrt(1-c*c))*(2+np.sqrt(1+c)+np.sqrt(1-c)))
    E=m*(m-1)/2*e
    print(m, n/E)
