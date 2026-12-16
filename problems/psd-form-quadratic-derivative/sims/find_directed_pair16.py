#!/usr/bin/env python3
"""Numerical discovery only; every accepted certificate is checked exactly.
Requires NumPy and SciPy. Set OPENBLAS_NUM_THREADS=1 for reproducibility.
"""
import numpy as np
import scipy.linalg as la
from itertools import combinations
import time

def affine(V):
 d,n=V.shape;pairs=list(combinations(range(n),2));m=len(pairs);size=7*m+2*n
 A=np.zeros((3*m+n*d+1,size));R=3*m
 for k,(i,j) in enumerate(pairs):
  # m2 = b_j; m4 = b_i; m3=0
  A[3*k,7*k+2]=1;A[3*k,7*m+n+j]=-1
  A[3*k+1,7*k+4]=1;A[3*k+1,7*m+n+i]=-1
  A[3*k+2,7*k+3]=1
  # off odd coefficients and pure load in row relation
  A[R+i*d:R+(i+1)*d,7*k+1]=6*V[:,j];A[R+i*d:R+(i+1)*d,7*k]=V[:,i]
  A[R+j*d:R+(j+1)*d,7*k+5]=6*V[:,i];A[R+j*d:R+(j+1)*d,7*k+6]=V[:,j]
 for i in range(n):
  A[R+i*d:R+(i+1)*d,7*m+i]=V[:,i]
  A[R+i*d:R+(i+1)*d,7*m+n+i]=-15*V[:,i]
 A[-1,-n:]=1
 scale=np.r_[np.tile(np.sqrt([1,2,3,4,3,2,1]),m),np.ones(2*n)]
 A/=scale[None,:];row=np.linalg.norm(A,axis=1);A/=row[:,None];rhs=np.zeros(len(A));rhs[-1]=n/row[-1]
 return A,rhs,scale

def solve(V,margin=.001,rmargin=.01,bmargin=.05,iters=10000,tol=1e-7,verbose=False):
 d,n=V.shape; A,rhs,scale=affine(V);m=n*(n-1)//2
 Q,R,p=la.qr(A.T,mode='economic',pivoting=True,check_finite=False)
 diag=np.abs(np.diag(R));rank=np.sum(diag>diag[0]*1e-10);Q=Q[:,:rank]; a=la.solve_triangular(R[:rank,:rank].T,rhs[p[:rank]],lower=True,check_finite=False); x0=Q@a
 assert np.max(np.abs(A@x0-rhs))<1e-7
 anti=np.add.outer(np.arange(4),np.arange(4)); inds=[np.where(anti.ravel()==k)[0] for k in range(7)]; norm=scale[:7]
 def compose(y):return (y[:7*m].reshape(m,7)/norm)[:,anti],y[7*m:].copy()
 def decompose(X,z):
  x=X.reshape(m,16); moments=np.stack([x[:,idx].sum(axis=1)/norm[k] for k,idx in enumerate(inds)],axis=1)
  return np.r_[moments.ravel(),z]
 def aff(X,z):
  y=decompose(X,z);return compose(y-Q@(Q.T@y-a))
 def cone(X,z):
  lam,W=np.linalg.eigh((X+X.transpose(0,2,1))*.5);lam=np.maximum(lam,margin);return (W*lam[:,None,:])@W.transpose(0,2,1),np.maximum(z,np.r_[np.full(n,rmargin),np.full(n,bmargin)])
 X,z=compose(x0)
 for it in range(iters):
  Y,w=aff(X,z)
  if it%100==0 or it==iters-1:
   v=(np.linalg.eigvalsh(Y).min(),w[:n].min(),w[n:].min())
   if verbose and it%500==0:print(it,v,flush=True)
   if min(v)>=min(margin,rmargin,bmargin)*.5:return v,decompose(Y,w)/scale,it,rank
  Z,u=cone(2*Y-X,2*w-z);X+=1.5*(Z-Y);z+=1.5*(u-w)
 return v,decompose(Y,w)/scale,it,rank


import base64,gzip,json,sys
from pathlib import Path
from verify_directed_pair16 import check

def main():
    D=10**7; certs=[]
    for d,n,seed in [(6,17,0),(6,21,0),(7,17,0),(7,19,1)]:
        V=np.random.default_rng(seed).integers(-100,101,size=(d,n))
        v,y,it,rank=solve(V/100,iters=2000)
        assert min(v)>0,(d,n,seed,v)
        pairs=list(combinations(range(n),2));m=len(pairs)
        mat=y[:7*m].reshape(m,7);r=y[7*m:7*m+n];b=y[7*m+n:]
        R=np.zeros((n,n));P=np.zeros((n,n))
        for k,(i,j) in enumerate(pairs):
            R[i,j]=mat[k,1];R[j,i]=mat[k,5];P[i,j]=mat[k,0];P[j,i]=mat[k,6]
        R[np.diag_indices(n)]=(P.sum(axis=1)+r-15*b)/6
        c={'d':d,'n':n,'seed':seed,'V':V.tolist(),'den':D,'b':np.rint(D*b).astype(int).tolist(),'Rraw':np.rint(D*R).astype(int).tolist(),'pure':np.rint(D*P).astype(int).tolist()}
        check(c);certs.append(c)
    out=Path(sys.argv[1]) if len(sys.argv)>1 else Path('directed_pair16_generated.b64')
    out.write_bytes(base64.b64encode(gzip.compress(json.dumps(certs,separators=(',',':')).encode(),mtime=0))+b'\n')
    print('PASS: generated and exactly checked all four certificates',out)

if __name__=='__main__':main()
