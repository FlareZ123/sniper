#!/usr/bin/env python3
"""Independent literal small-prime symplectic graph check of the frontier."""
from itertools import combinations, product
from functools import lru_cache
import numpy as np
from scipy.sparse import coo_matrix
from symplectic_prime74 import table,correction_rank


def rankmod(A,p):
    A=np.array(A,dtype=np.int64,copy=True)%p
    r=0
    for j in range(A.shape[1]):
        rows=np.flatnonzero(A[r:,j])
        if not len(rows):continue
        k=int(rows[0])+r;A[[r,k]]=A[[k,r]]
        A[r]=A[r]*pow(int(A[r,j]),-1,p)%p
        if r+1<len(A):A[r+1:]=(A[r+1:]-A[r+1:,j:j+1]*A[r:r+1])%p
        r+=1
        if r==len(A):break
    return r


@lru_cache(None)
def subspaces(n,i,p):
    out=[]
    for piv in combinations(range(n),i):
        free=[(a,b) for a,j in enumerate(piv) for b in range(j+1,n) if b not in piv]
        for vals in product(range(p),repeat=len(free)):
            W=np.zeros((i,n),dtype=np.int64)
            for a,j in enumerate(piv):W[a,j]=1
            for (a,b),c in zip(free,vals):W[a,b]=c
            out.append((piv,W))
    return out


def rref(W,p):
    W=W.copy()%p;r=0;piv=[]
    for j in range(W.shape[1]):
        rr=np.flatnonzero(W[r:,j])
        if not len(rr):continue
        k=int(rr[0])+r;W[[r,k]]=W[[k,r]];W[r]=W[r]*pow(int(W[r,j]),-1,p)%p
        for k in range(len(W)):
            if k!=r:W[k]=(W[k]-W[k,j]*W[r])%p
        piv.append(j);r+=1
        if r==len(W):break
    return tuple(piv),W[:r]


def symmetric(i,p):
    coords=list(combinations(range(i),2))+[(a,a) for a in range(i)]
    for vals in product(range(p),repeat=len(coords)):
        B=np.zeros((i,i),dtype=np.int64)
        for (a,b),c in zip(coords,vals):B[a,b]=B[b,a]=c
        yield B


def key(W,B):return (len(W),tuple(W.flat),tuple(B.flat))


def literal(n,p):
    vs=[];where={};layers=[]
    for i in range(n+1):
        for piv,W in subspaces(n,i,p):
            for B in symmetric(i,p):
                where[key(W,B)]=len(vs);vs.append((piv,W,B));layers.append(i)
    N=len(vs);assert N==np.prod([1+p**i for i in range(1,n+1)])
    ii=[];jj=[]
    for k,(piv,W,B) in enumerate(vs):
        i=len(W)
        if not i:continue
        for _,U in subspaces(i,i-1,p):
            _,V=rref(U@W,p);M=V[:,piv];C=M@B@M.T%p
            l=where[key(V,C)];ii.extend((k,l));jj.extend((l,k))
    A=coo_matrix((np.ones(len(ii),dtype=np.int64),(ii,jj)),shape=(N,N)).tocsr()
    power=A.copy()
    for _ in range(1,n):
        power=power@A;power.data%=p;power.eliminate_zeros()
    R=table(n,p);expect=n-1+correction_rank(n,R)
    dense=power.toarray();actual=rankmod(dense,p)
    assert actual==expect,(n,p,actual,expect)
    # Directly check the geometric correction K for every pair, using
    # independently reconstructed intersections and signed determinants.
    layer=np.array(layers);ss=layer[:,None]+layer[None,:]
    K=(dense-((ss>=n)&((ss-n)%2==0)))%p
    # Sample actual projection/form pairs, including each allowed layer sum.
    rng=np.random.default_rng(74)
    checks=0
    for _ in range(6000):
        a,b=rng.integers(0,N,size=2);P,W,B=vs[a];Q,Z,C=vs[b];i,j=len(W),len(Z)
        if i+j<n+2 or (i+j-n)%2:
            assert K[a,b]==0;continue
        PP,V=rref(np.vstack([W,Z]),p)
        if len(V)<n:
            assert K[a,b]==0;continue
        # Enumerate vectors of the smaller projection, extract intersection.
        inter=[]
        for coeff in product(range(p),repeat=i):
            x=np.array(coeff,dtype=np.int64)@W%p
            if np.array_equal(x[np.array(Q,dtype=int)]@Z%p,x):inter.append(x)
        _,U=rref(np.array(inter),p)
        h=(i+j-n)//2;assert len(U)==2*h
        X=U[:,P];Y=U[:,Q];G=(Y@C@Y.T-X@B@X.T)%p
        # determinant mod p by ordinary elimination.
        d=1
        for l in range(len(G)):
            rr=np.flatnonzero(G[l:,l])
            if not len(rr):d=0;break
            k=int(rr[0])+l
            if k!=l:G[[k,l]]=G[[l,k]];d=-d
            pivot=int(G[l,l]);d=d*pivot%p
            for k in range(l+1,len(G)):G[k]=(G[k]-G[k,l]*pow(pivot,-1,p)*G[l])%p
        expected=pow(((-1)**h*d)%p,(p-1)//2,p)
        assert K[a,b]==expected,(i,j,K[a,b],expected)
        checks+=1
    print(f'literal D={n} p={p} N={N} rank={actual} signed comparisons={checks}',flush=True)


if __name__=='__main__':
    for n,p in [(2,3),(2,5),(2,7),(3,3)]:literal(n,p)
