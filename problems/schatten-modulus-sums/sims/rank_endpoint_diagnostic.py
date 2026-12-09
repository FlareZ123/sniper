"""Floating-point checks for the rank-preserving endpoint construction.
The theorem is analytic; these tests check matrix identities and asymptotic rates.
"""
import numpy as np
from scipy.linalg import solve_sylvester

rng = np.random.default_rng(20261204)

def herm(a):
    return (a+a.conj().T)/2

def fun(a, f):
    l, u = np.linalg.eigh(herm(a))
    return (u*f(l)) @ u.conj().T

def sqrt(a): return fun(a, lambda x: np.sqrt(np.maximum(x,0)))
def invsqrt(a): return fun(a, lambda x: 1/np.sqrt(x))

def spectral(x):
    l, u = np.linalg.eigh(herm(x))
    pos = l > 1e-12
    lp, up = l[pos], u[:,pos]
    L = (up*np.log(lp)) @ up.conj().T
    return lp, up, L

def phi(x, sizes):
    lp,up,L = spectral(x)
    J = x@L
    B = np.zeros_like(x)
    off = 0
    for k in sizes:
        sl = slice(off, off+k); off += k
        D = x[sl,sl]
        if k:
            B[sl,sl] = solve_sylvester(D, D, 2*J[sl,sl])
    K = herm(L-B)
    return np.trace(x@K@K).real/(2*np.trace(x).real), K, lp, up

def make(x, sizes, s):
    val,K,lp,up = phi(x,sizes)
    n = len(x)
    h = np.eye(n)+s*K
    y0 = herm(h@x@h)
    R = np.zeros_like(x)
    off = 0
    for k in sizes:
        sl=slice(off,off+k); off+=k
        d=x[sl,sl]; ds=y0[sl,sl]
        if k:
            rt=sqrt(d)
            R[sl,sl]=rt@invsqrt(rt@ds@rt)@rt
    y = herm(R@y0@R)
    v = np.diag(np.sqrt(lp))@up.conj().T
    ly,uy=np.linalg.eigh(y); pos=ly>1e-12
    u=np.diag(np.sqrt(ly[pos]))@uy[:,pos].conj().T
    assert u.shape==v.shape
    off=0; As=[]; mods=[]
    for k in sizes:
        sl=slice(off,off+k); off+=k
        Ai=u[:,sl]@v[:,sl].conj().T
        Mi=v[:,sl]@v[:,sl].conj().T
        assert np.linalg.norm(Ai.conj().T@Ai-Mi@Mi)<1e-9
        As.append(Ai); mods.append(Mi)
    p=1+s
    nv=np.linalg.svd(sum(As),compute_uv=False)
    dv=np.linalg.eigvalsh(herm(sum(mods)))
    logratio=(np.log(sum(nv**p))-np.log(sum(np.maximum(dv,0)**p)))/p
    return val, logratio/s**2

count=0; maxerr=0
for _ in range(80):
    n=int(rng.integers(2,7)); m=int(rng.integers(2,5))
    sizes=list(rng.integers(1,n+1,size=m))
    # Ensure full block support, global rank at most n, and often singular globally.
    r=min(n,sum(sizes))
    sizes=[min(r,k) for k in sizes]
    N=sum(sizes)
    r=min(r,N)
    A=rng.normal(size=(r,N))+1j*rng.normal(size=(r,N))
    x=herm(A.conj().T@A); x/=np.trace(x).real
    # Avoid numerical ill-conditioning in diagnostics, not the proof.
    off=0; good=True
    for k in sizes:
        sl=slice(off,off+k); off+=k
        if np.linalg.eigvalsh(x[sl,sl])[0]<1e-5:good=False
    if not good: continue
    a,b=make(x,sizes,1e-4)
    err=abs(a-b)
    assert err<3e-4,(a,b,err,sizes,r)
    maxerr=max(maxerr,err);count+=1

# Strict rank-one kernel lift for singular matrices with positive block diagonals.
lift_checks=0
for _ in range(30):
    A=rng.normal(size=(3,5))+1j*rng.normal(size=(3,5))
    x=herm(A.conj().T@A); x/=np.trace(x).real
    a,*_=phi(x,[2,3]); l,u=np.linalg.eigh(x)
    e=1e-8; xx=x+e*np.outer(u[:,0],u[:,0].conj())
    b,*_=phi(xx,[2,3]);
    assert b>a,(a,b)
    lift_checks+=1
print(f'PASS: {count} rank-preserving Gram pairs; max coefficient error {maxerr:.3g}; {lift_checks} strict kernel lifts.')
