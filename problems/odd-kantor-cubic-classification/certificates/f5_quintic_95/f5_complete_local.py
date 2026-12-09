#!/usr/bin/env python3
"""Exact local coefficient tuples for leading scalar triples supported on one transverse variable.
Tuple blocks: P4 6, P3 6, P2 3, E0 1. The top coefficient is excluded.
"""
from itertools import product
import numpy as np
from f5_local import rref,null,space
from pathlib import Path
P=5
X=np.arange(5,dtype=np.int64)
V=np.array([X**k%5 for k in range(5)]).T
Dfree=np.array(list(product(range(5),repeat=5)),dtype=np.int64)
# D polynomial coefficients: s^2,st,s,t,1
S2=Dfree[:,0,None]*V[None,:,2];S1=Dfree[:,2,None]*X[None,:];S0=Dfree[:,4,None]
L=Dfree[:,1,None]*X[None,:]+Dfree[:,3,None]

def solve(N,rhs,m):
    T=V[N,:m];n=len(T);R,piv=rref(np.hstack([T,np.eye(n,dtype=np.int64)]),m)
    W=rhs@R[:,m:].T%5
    ok=~np.any(W[:,len(piv):],axis=1)
    A=np.zeros((len(W),m),dtype=np.int64);A[:,piv]=W[:,:len(piv)]
    return A,ok,space(null(T,m))

def rootfree_poly2(e0,e1,e2):
    return np.all((e0[...,None]+e1[...,None]*X+e2[...,None]*X**2)%5!=0,axis=-1)

def local(a,b,c):
    out=[]
    D=(b*V[None,:,3]+S2+S1+S0)%5
    for lam,mu in product(range(5),repeat=2):
        C=(a*X**2+lam*X+mu)%5;Z=C==0;N=~Z
        if not any(N):
            if b:continue
            # D=0. E(s,t) = c*s^4 + e(s) + t*f(s)+t^2*g(s).
            # Enumerate e (degree<=3), f (degree<=2), g (degree<=1).
            ep=np.array(list(product(range(5),repeat=4)),dtype=np.int64);ev=(ep@V[:,:4].T+c*V[:,4])%5
            for fp in product(range(5),repeat=3):
                fv=V[:,:3]@fp%5
                for gp in product(range(5),repeat=2):
                    gv=V[:,:2]@gp%5
                    good=np.all(rootfree_poly2(ev,fv,gv),axis=1)
                    for e in ep[good]:
                        out.append((lam,0,0,e[3],fp[2],gp[1],mu,0,0,e[2],fp[1],gp[0],0,e[1],fp[0],e[0]))
            continue
        ok=np.all(D[:,Z]==0,axis=1)&np.all(L[:,Z]%5==0,axis=1)
        idx=np.flatnonzero(ok);d=D[idx];l=L[idx]%5;inv=np.array([pow(int(3*v)%5,-1,5) for v in C[N]])
        A,ok0,K=solve(N,(d[:,N]**2*inv-c*V[N,4])%5,4)
        B,ok1,K1=solve(N,2*d[:,N]*l[:,N]*inv%5,3)
        G,ok2,K2=solve(N,l[:,N]**2*inv%5,2)
        assert len(K1)==len(K2)==1
        keep=np.flatnonzero(ok0&ok1&ok2)
        for j in keep:
            eps=(A[j]+K)%5;ev=(eps@V[:,:4].T+c*V[:,4])%5;fv=V[:,:3]@B[j]%5;gv=V[:,:2]@G[j]%5
            good=np.all(rootfree_poly2(ev[:,Z],fv[Z],gv[Z]),axis=1)
            ds,dt,du,dv,dw=Dfree[idx[j]]
            for e in eps[good]:
                out.append((lam,ds,dt,e[3],B[j,2],G[j,1],mu,du,dv,e[2],B[j,1],G[j,0],dw,e[1],B[j,0],e[0]))
    aout=np.array(sorted(set(out)),dtype=np.int64).reshape((-1,16))
    return aout

def main():
    triples=[(1,0,0),(0,0,3),(1,0,2),(0,2,2),(2,4,2),(2,1,2),(0,3,2),(4,0,3),(1,0,4),(4,4,4),(3,3,4),(3,2,4),(4,1,4),(3,0,3)]
    sizes=[(350,125),(13155,725),(525,125),(500,125),(525,125),(525,125),(500,125),(525,125)]+[(1075,225)]*6
    for t,size in zip(triples,sizes):
        a=local(*t);unique,counts=np.unique(a[:,:6],axis=0,return_counts=True)
        assert (len(a),len(unique))==size
        print(t,'all',len(a),'P4',len(unique),'max leaves',max(counts,default=0),flush=True)
        np.save(Path(__file__).parent/('f5_leaf_'+''.join(map(str,t))+'.npy'),a)
if __name__=='__main__':main()
