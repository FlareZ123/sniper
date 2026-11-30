#!/usr/bin/env python3
"""Independent numerical checks of the fixed-family small-deficit theorem."""
from itertools import combinations
import numpy as np

def nuc(A): return np.linalg.svd(A, compute_uv=False).sum()

def deficits(B):
    w=np.array([nuc(x) for x in B]);W=w.sum()
    n=W-nuc(np.sum(B,axis=0))
    E=sum(w[i]+w[j]-nuc(B[i]+B[j]) for i,j in combinations(range(len(B)),2))
    return W,n,E

def rhs(W,n,E,m):
    return 2*E*((m-1)*W+n)/m*(1-E/(2*(m-1)*W))

def check(B):
    W,n,E=deficits(B);m=len(B)
    if W<=0:return 0.
    assert n*n<=rhs(W,n,E,m)+1e-10*W*W,(m,W,n,E)
    return n/np.sqrt(W*E) if E>1e-12*W else 0.

def fourier(m,t):
    r=(m-1)//2;B=[]
    for j in range(m):
        u=np.r_[np.sqrt(1-t),np.sqrt(t/r)*np.exp(2j*np.pi*j*np.arange(1,r+1)/m)]
        B.append(np.outer(u,u))
    return B

def run():
    rng=np.random.default_rng(45151)
    maxima={m:0. for m in range(2,9)}
    for it in range(2100):
        m=int(rng.integers(2,9));a,b=rng.integers(1,9,size=2);B=[]
        for j in range(m):
            rank=int(rng.integers(0,min(a,b)+1))
            L=rng.normal(size=(a,rank))+1j*rng.normal(size=(a,rank))
            R=rng.normal(size=(b,rank))+1j*rng.normal(size=(b,rank))
            B.append((L@R.conj().T)*10.**rng.uniform(-4,4))
        if it%8==0:B[-1]=B[0]
        if it%9==0:B[-1]=-B[0]
        maxima[m]=max(maxima[m],check(B))
    print('2100 random families pass; maxima by m:',maxima)
    for m in [3,5,7,9]:
        for t in [.25,.025,.0025]:
            B=fourier(m,t);W,n,E=deficits(B);r=check(B)
            print('m',m,'s',t,'ratio',r,'target',np.sqrt(2*(m-1)/m),'E/W',E/W)
if __name__=='__main__':run()
