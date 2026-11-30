#!/usr/bin/env python3
"""Independent corroboration; analytic proof is in unrestricted-midpoint-review-agent45.md."""
import numpy as np
from itertools import combinations

def nuc(x):
    return float(np.linalg.svd(x, compute_uv=False).sum())

def data(B):
    w=np.array([nuc(x) for x in B]); W=float(w.sum())
    n=W-nuc(np.sum(B,axis=0))
    E=sum(w[i]+w[j]-nuc(B[i]+B[j]) for i,j in combinations(range(len(B)),2))
    return W,n,E

def check(B):
    W,n,E=data(B); m=len(B)
    if W==0 or m<2: return 0.
    bound=2*W*E-E*E/(m-1); tol=2e-10*W*W
    assert n*n<=bound+tol,(W,n,E,m)
    L=[];R=[]
    for x in B:
        u,s,vh=np.linalg.svd(x,full_matrices=False)
        L.append(u*np.sqrt(s));R.append(vh.conj().T*np.sqrt(s))
    l=np.concatenate(L,axis=1);r=np.concatenate(R,axis=1)
    q=nuc(l.conj().T@l-r.conj().T@r)/2
    assert n<=q+2e-10*W and q*q<=bound+tol,(W,n,E,q,m)
    return n*n/bound if E>1e-10*W else 0.

def random_checks():
    rng=np.random.default_rng(450151); mx=0.
    for k in range(1500):
        a,b=rng.integers(1,9,size=2);m=int(rng.integers(2,10));B=[]
        for i in range(m):
            rank=int(rng.integers(0,min(a,b)+1))
            X=rng.normal(size=(a,rank));Y=rng.normal(size=(b,rank))
            if k%2:
                X=X+1j*rng.normal(size=X.shape);Y=Y+1j*rng.normal(size=Y.shape)
            B.append((X@Y.conj().T)*10.**rng.uniform(-5,5))
        if k%5==0:B[-1]=B[0].copy()
        if k%7==0:B[-1]=np.zeros_like(B[0])
        if k%11==0:B[-1]=-B[0]
        mx=max(mx,check(B))
    print('1500 independent real/complex rectangular families passed; maximum refined ratio squared',mx)
    A=np.array([[1.,0.,0.],[0.,0.,0.]])
    for B in [[A],[A,A],[A,-A],[A,0*A,A],[0*A,0*A]]:check(B)
    assert np.isclose(check([A,-A]),1.)

def fourier(m,s):
    r=(m-1)//2
    z=np.array([s/r*sum(np.sin(2*np.pi*k*d/m) for k in range(1,r+1)) for d in range(1,m)])
    assert np.isclose(np.sum(z*z),s*s*m/(2*r),rtol=1e-10)
    E=m/2*np.sum(2*z*z/(1+np.sqrt(1-z*z)))
    if m<=13:
        B=[]
        for i in range(m):
            u=np.array([np.sqrt(1-s)]+[np.sqrt(s/r)*np.exp(2j*np.pi*i*k/m) for k in range(1,r+1)])
            B.append(np.outer(u,u))
        W,n,E0=data(B)
        assert abs(W-m)<1e-10 and abs(n-m*s)<1e-10 and abs(E-E0)<1e-10*m
        check(B)
    return m*s/np.sqrt(m*E)

def real_example(t):
    a=np.sqrt(1-t*t);h=t*t/(1+a);b=np.sqrt(1+t*t)
    n=2*h/(2+np.sqrt(2+2*a))
    delta=2*t**4/((1+np.sqrt(1-t**4))*(2+a+b))
    E=2*delta/(2+np.sqrt(2+a+b))
    w=np.array([1.,1.])/np.sqrt(2)
    B=[np.array([[1.,0.,0.],[0.,0.,0.]]),np.array([[0.,0.,0.],[0.,1.,0.]]),np.outer(w,np.r_[a*w,t])]
    W,n0,E0=data(B)
    assert abs(n-n0)<1e-12 and abs(E-E0)<1e-12
    check(B)
    print('real t=',t,'n/t^2=',n/t**2,'E/t^4=',E/t**4,'t^2*n/E=',t*t*n/E)

if __name__=='__main__':
    random_checks()
    for m in [3,5,13,101,1001]:
        print('Fourier m=',m,'ratio=',fourier(m,0.001),'limit=',np.sqrt(2*(1-1/m)))
    for t in [0.2,0.02,0.002]:real_example(t)
