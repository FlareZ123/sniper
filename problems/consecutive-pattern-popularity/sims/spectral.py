#!/usr/bin/env python3
"""Galerkin approximation, floating point; not interval certified."""
import numpy as np
import sys
from collections import Counter
from math import pi, sqrt
P=('123','132','213','231','312','321')
CLASSES={10:'213 231 321',12:'132 213 321',13:'132 213 312 321',14:'123 132 312 321',15:'123 231 312 321',19:'132 213 231 312 321',20:'123 213 231 312 321'}
class Op:
    def __init__(self,N):
        self.N=N
        self.i,self.j=np.ogrid[:N,:N]
        self.lt=self.i<self.j
        self.diag=np.arange(N)
    def apply(self,f,w):
        n=self.N
        a,b,c,d,e,g=w
        S=np.empty((n,n+1));S[:,0]=0;np.cumsum(f,axis=1,out=S[:,1:])
        lo=S[self.diag,self.diag][None,:]
        hi=(S[:,-1]-S[self.diag,self.diag+1])[None,:]
        fi=f.T; fd=f.diagonal()[None,:]
        si=S[:,:n].T; sii=S[:,1:].T
        ag=lambda *v: sum(v)/len(v)
        A=d*si+b*(lo-sii)+a*hi+ag(b,d)*fi+ag(a,b)*fd
        D=g*lo+e*(si-lo-fd)+c*(S[:,-1][None,:]-sii)+ag(e,c)*fi+ag(g,e)*fd
        out=np.where(self.lt,A,D)
        out[self.diag,self.diag]=(ag(d,g)*lo+ag(a,c)*hi+ag(*w)*fd)[0]
        return out/n
    def adjoint(self,f,w):
        wr=tuple(w[P.index(p[::-1])] for p in P)
        return self.apply(f.T,wr).T
def eigen(op,w,adj=False,tol=3e-13,maxit=1200):
    f=np.ones((op.N,op.N)); apply=op.adjoint if adj else op.apply
    for k in range(maxit):
        v=apply(f,w); l=v.mean();v/=l
        err=np.max(np.abs(v-f));f=v
        if err<tol: return l,f,k+1
    raise RuntimeError(f'no convergence: {op.N}, {w}, {err}')
def estimate(N,cls):
    op=Op(N);w=tuple(float(p in CLASSES[cls].split()) for p in P)
    lam,phi,k=eigen(op,w); l2,psi,k2=eigen(op,w,True)
    assert abs(lam-l2)<1e-10
    den=lam*np.sum(phi*psi);pops=[]
    for i in range(6):
        if w[i]==0:pops.append(0.)
        else:
            wi=tuple(float(j==i) for j in range(6))
            pops.append(float(np.sum(psi*op.apply(phi,wi))/den))
    assert abs(sum(pops)-1)<1e-10
    return lam,pops,k,k2
def brute(n,cls):
    allowed=set(CLASSES[cls].split());count=0;freq=Counter()
    def pat(a,b,c):return str(1+(a>b)+(a>c))+str(1+(b>a)+(b>c))+str(1+(c>a)+(c>b))
    def rec(word,remain,stats):
        nonlocal count
        if not remain:
            count+=1;freq.update(stats);return
        for x in remain:
            if len(word)<2: rec(word+(x,),remain-{x},stats);continue
            p=pat(word[-2],word[-1],x)
            if p in allowed:rec(word+(x,),remain-{x},stats+(p,))
    rec((),set(range(n)),())
    return count,tuple(freq[p]/(count*n) for p in P)
if __name__=='__main__':
    for N in map(int,sys.argv[1:] or [64,128,256]):
        for cls in (12,13,14,15,19,20):
            l,p,i,j=estimate(N,cls)
            print(N,cls,format(l,'.12f'),' '.join(format(v,'.10f') for v in p),i,j,flush=True)
    print('Exact single-123 formula:',sqrt(3)/pi-1/3)
