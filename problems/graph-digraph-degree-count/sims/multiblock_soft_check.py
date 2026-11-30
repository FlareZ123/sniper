#!/usr/bin/env python3
"""Exact structural checks for multiblock soft lattices and covariances."""
import itertools
import random
import numpy as np


def det(M):
    """Integer Bareiss determinant, including the empty determinant."""
    A=[list(map(int,r)) for r in M]; n=len(A)
    if n==0: return 1
    sign=1; last=1
    for k in range(n-1):
        if A[k][k]==0:
            j=next((j for j in range(k+1,n) if A[j][k]),None)
            if j is None:return 0
            A[j],A[k]=A[k],A[j]; sign=-sign
        p=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=p*A[i][j]-A[i][k]*A[k][j]
                assert x%last==0
                A[i][j]=x//last
            A[i][k]=0
        last=p
    return sign*A[-1][-1]


def types(m):
    # node 2*l is +, 2*l+1 is -; flip side by xor 1.
    return [(i,j) for i in range(2*m) for j in range(i,2*m) if j!=(i^1)]


def direction(m,i,j):
    v=[0]*m
    for x in (i,j):v[x//2]+=1 if x%2==0 else -1
    return v


def connected(m,ts,mask):
    adj=[0]*(2*m)
    while mask:
        k=(mask&-mask).bit_length()-1; mask&=mask-1
        i,j=ts[k]
        for x,y in ((i,j^1),(j,i^1)):
            adj[x]|=1<<y; adj[y]|=1<<x
    seen=1; todo=1
    while todo:
        k=(todo&-todo).bit_length()-1; todo&=todo-1
        nxt=adj[k]&~seen; seen|=nxt; todo|=nxt
    return seen==(1<<(2*m))-1


def lattice_check(m):
    ts=types(m); T=len(ts); dirs=[direction(m,*t) for t in ts]
    # An index-two lattice basis is witnessed by an m-minor of abs det 2.
    # Every weak direction has even coordinate sum, so such a basis suffices.
    has=np.zeros(1<<T,dtype=bool)
    for I in itertools.combinations(range(T),m):
        d=abs(det([dirs[i] for i in I]))
        if d==2:has[sum(1<<i for i in I)]=True
    # OR subset transform: has[S] iff S contains such a basis.
    for k in range(T):
        a=has.reshape(-1,2,1<<k); a[:,1,:]|=a[:,0,:]
    nc=0
    for mask in range(1<<T):
        c=connected(m,ts,mask); nc+=c
        assert c==bool(has[mask]),(m,mask,c,has[mask])
    return 1<<T,nc


def outeradd(M,v,w):
    for i,x in enumerate(v):
        for j,y in enumerate(v):M[i][j]+=w*x*y


def soft_covariance_check(rng,m,weights):
    S=[[0]*m for _ in range(m)]; L=[[0]*m for _ in range(m)]
    D=[[0]*(2*m-1) for _ in range(2*m-1)]
    for (i,j),w in zip(types(m),weights):
        if not w:continue
        outeradd(S,direction(m,i,j),w)
        v=[0]*m; v[i//2]+=1; v[j//2]-=1; outeradd(L,v,w)
        for x,y in ((i,j^1),(j,i^1)):
            v=[0]*(2*m)
            v[x]+=1;v[y]-=1;outeradd(D,v[:-1],w)
    # L cofactor times S determinant, and factor 2 from the null vector.
    tau=det([r[:-1] for r in L[:-1]])
    assert 2*det(D)==det(S)*tau,(m,weights,det(D),det(S),tau)


if __name__=='__main__':
    rng=random.Random(490116); total=0
    for m in (1,2,3):
        cases,nc=lattice_check(m); print('m',m,'type subsets',cases,'connected/index-2',nc);total+=cases
    for m in range(1,7):
        for _ in range(100):
            weights=[rng.choice([0,0,1,7,31,10**6,10**15]) for t in types(m)]
            soft_covariance_check(rng,m,weights)
    print('total lattice subsets',total,'exact soft determinant identities',600)
