#!/usr/bin/env python3
"""Independent integer implementation of A49 mirror upper constructions."""
from dyadic38_review import conductor_rank
import numpy as np
import sys

def mirror(X,p,a,Q):
    P=p**a;d=P//p;e=d//p;h=n=p;L=2*X*h*Q
    J=np.zeros(Q,dtype=np.int64);J[1:(Q+1)//2]=1
    inv=(-np.arange(Q))%Q
    assert J[0]==0 and np.all((J+J[inv])[1:]==1)
    mu=(Q-1)*X*h;M=2*Q-mu;g=n*M+mu-L*J
    G=np.zeros((n,Q),dtype=np.int64);A=G.copy();G[0]=g;A[1]=g[inv]
    A[2,1],A[1,1]=A[1,1],0;G[2,3],G[0,3]=G[0,3],0
    def fill(U,src,row,z):
        delta=Q*M-int(U[row].sum());U[row,z]+=delta;U[src,z]-=delta
    fill(G,0,1,1)
    for i in range(2,n):fill(G,0,i,2)
    fill(A,1,0,3)
    for i in range(2,n):fill(A,1,i,4)
    assert np.all(G.sum(axis=0)==g) and np.all(A.sum(axis=0)==g[inv])
    assert np.all(G.sum(axis=1)==Q*M) and np.all(A.sum(axis=1)==Q*M)
    assert not np.any((G!=0)&(A!=0))
    F=np.zeros((X,P,Q),dtype=np.int64)
    F[:,::d,:]=-L*J[None,None,:];F[0,0,:]+=L
    for v in range(e,d,e):
        F[:,v,:]=-h*mu;F[0,v,:]+=L
    for w in range(1,(e+1)//2):
        for i in range(n):
            v=w+e*i
            for y in range(v,P,d):F[:,y,:]=G[i][None,:]
            for y in range((-v)%d,P,d):F[:,y,:]=A[i][inv][None,:]
    assert F[0,0,0]==L
    O=F[np.ix_((-np.arange(X))%X,(-np.arange(P))%P,inv)]
    pairs=(F!=0)&(O!=0);pairs[0,0,0]=False;assert not np.any(pairs)
    del O,pairs
    return F,L

if __name__=='__main__':
    for a in map(int,sys.argv[1:] or [4,5]):
        F,L=mirror(256,3,a,257);rank,S=conductor_rank(F,3,a,257)
        assert rank==257+256*3**a-3**(a-2),(rank,S)
        print('mirror witness PASS',a,F.size,rank,'denominator',L,'blocks',len(S),flush=True)
        del F
