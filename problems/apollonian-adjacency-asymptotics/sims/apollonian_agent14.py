#!/usr/bin/env python3
"""Numerical diagnostics; no floating point computation is a proof premise."""
import argparse
import numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.linalg import eigsh

def graph(m):
    n=4
    faces=[(0,1,3),(1,2,3),(2,0,3)]
    edges=[(u,v) for u in range(4) for v in range(u+1,4)]
    birth=[0]*4
    for s in range(1,m+1):
        nxt=[]
        for a,b,c in faces:
            v=n; n+=1; birth.append(s)
            edges.extend(((v,a),(v,b),(v,c)))
            nxt.extend(((a,b,v),(b,c,v),(c,a,v)))
        faces=nxt
    u,v=np.asarray(edges,dtype=np.int64).T
    A=coo_matrix((np.ones(2*len(edges)),(np.r_[u,v],np.r_[v,u])),shape=(n,n)).tocsr()
    return A,np.asarray(birth)

def diagnostic(m):
    A,birth=graph(m)
    n=A.shape[0]
    beta=np.r_[2.,2.,2.,3.,3.*2.**(-birth[4:])]
    deg=np.asarray(A.sum(axis=1)).ravel()
    assert np.array_equal(deg, beta*2**m+np.r_[np.ones(3),np.zeros(n-3)])
    assert n==(3**(m+1)+5)//2
    for v in range(4):
        F=A[:,v].toarray().ravel(); F[:4]=0
        d=F.sum()
        if d:
            f=F/np.sqrt(d)
            diag=f@(A@f)
            assert abs(diag-2*(F@(A@F)/2)/d)<1e-10
    r=7
    top=np.sort(eigsh(A,k=r,which='LA',tol=1e-10,v0=np.random.default_rng(42).standard_normal(n),return_eigenvectors=False))[::-1]
    bottom=np.sort(eigsh(A,k=r,which='SA',tol=1e-10,v0=np.random.default_rng(43).standard_normal(n),return_eigenvectors=False))
    base=np.sqrt(np.array([3.,2.,2.,2.,1.5,1.5,1.5])*2**m)
    return n, top-base, bottom+base

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--min-stage',type=int,default=4)
    p.add_argument('--max-stage',type=int,default=9)
    args=p.parse_args()
    print('m,n,top residuals (targets 2,3,1.5,1.5,2,2,2),bottom residuals (targets 2,1.5,1.5,3,2,2,2)',flush=True)
    for m in range(args.min_stage,args.max_stage+1):
        n,t,b=diagnostic(m)
        print(f'{m},{n},'+','.join(f'{v:.8f}' for v in np.r_[t,b]),flush=True)
