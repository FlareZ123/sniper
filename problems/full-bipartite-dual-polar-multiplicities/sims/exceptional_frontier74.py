#!/usr/bin/env python3
"""Even-characteristic exceptional frontier: literal ranks and embedding features."""
from itertools import combinations,product
from math import comb,isqrt
import random
import numpy as np
import dual_modular_chart74 as chart
from hermitian_frontier74 import BinaryField
from spin_frontier74 import det,powf

def expected(q,D,kind):
    if kind=='O':
        n=D+2;f=q.bit_length()-1;M=2**(n-1)
        O=(M-2)**f+(M-2*n)**f if D%2==0 else 2*(M-1-n)**f
    else:
        n=D+1;f=isqrt(q).bit_length()-1;N=comb(2*n,n)
        O=(N-2)**f+(N-2-2*n*n)**f if D%2==0 else 2*(N-2-n*n)**f
    return D-1+O,O

def literal(q,D,kind):
    chart.Field=BinaryField if q>=16 else ORIGINAL
    F,ls,R=chart.graph(q,D,kind,2 if kind=='O' else 1);A=R+R.T;N=len(ls)
    P=A.copy()
    for _ in range(D-1):P=P@A;P.data%=2;P.eliminate_zeros()
    P=P.toarray()%2;S=ls[:,None]+ls[None,:];B=((S>=D)&((S-D)%2==0)).astype(np.int64)
    want,o=expected(q,D,kind)
    assert chart.rank_mod(P,2)==want
    assert chart.rank_mod(P^B,2)==o
    print('literal PASS',q,D,kind,N,want,o,flush=True)

def ext_rows(F,W,B,n,herm):
    piv=[next(i for i,x in enumerate(w) if x) for w in W];X=[]
    for j in range(n):
        if j in piv:continue
        x=[0]*(2*n);x[j]=1
        for i,p in enumerate(piv):x[p]=F.conj(W[i][j]) if herm else W[i][j]
        X.append(x)
    for i,w in enumerate(W):
        x=[0]*n
        for j,p in enumerate(piv):x[p]=B[i][j]
        X.append(x+list(w))
    return X

def feat(F,X,n,kind):
    if kind=='O':
        subsets=([i+(n if S>>i&1 else 0) for i in range(n)] for S in range(2**n))
        f=F.q.bit_length()-1
    else:
        subsets=combinations(range(2*n),n);f=isqrt(F.q).bit_length()-1
    v=np.array([det(F,[[row[i] for i in I] for row in X]) for I in subsets],dtype=np.uint8)
    table=np.array([[F.mul(a,b) for b in range(F.q)] for a in range(F.q)],dtype=np.uint8)
    z=np.array([1],dtype=np.uint8)
    for a in range(f):
        vv=np.array([powf(F,int(x),2**a) for x in v],dtype=np.uint8)
        z=table[z[:,None],vv[None,:]].ravel()
    return z

def sample_vertex(F,q,D,i,kind,rng,Wlist):
    d=2 if kind=='O' else 1;n=D+d;W=rng.choice(Wlist)
    Wp=[list(w)+[rng.randrange(q) for _ in range(d)] for w in W]
    B=[[0]*i for _ in range(i)]
    fixed=[x for x in range(q) if F.conj(x)==x]
    for a in range(i):
        if kind=='H':B[a][a]=rng.choice(fixed)
        for b in range(a+1,i):
            v=rng.randrange(q);B[a][b]=v;B[b][a]=F.conj(v) if kind=='H' else v
    return feat(F,ext_rows(F,Wp,B,n,kind=='H'),n,kind)

def f_rank(F,V):
    table=np.array([[F.mul(a,b) for b in range(F.q)] for a in range(F.q)],dtype=np.uint8)
    basis={}
    for row in V:
        row=row.copy()
        while np.any(row):
            j=int(np.flatnonzero(row)[0]);a=row[j]
            if j in basis:row^=table[a,basis[j]]
            else:basis[j]=table[powf(F,int(a),F.q-2),row];break
    return len(basis)

def sample(q,D,kind):
    F=BinaryField(q) if q>=16 else ORIGINAL(q);rng=random.Random(741917)
    n=D+(2 if kind=='O' else 1)
    f=q.bit_length()-1 if kind=='O' else isqrt(q).bit_length()-1
    if kind=='O':dims=[sum(comb(n,k) for k in range(i%2,i+1,2))**f for i in range(D+1)]
    else:dims=[sum(comb(n,k)**2 for k in range(i+1))**f for i in range(D+1)]
    V=[];ls=[]
    for i,dim in enumerate(dims):
        Wlist=list(chart.subspaces(q,D,i));count=1 if i==0 else 2*dim+30
        vs=np.array([sample_vertex(F,q,D,i,kind,rng,Wlist) for _ in range(count)],dtype=np.uint8)
        got=f_rank(F,vs);assert got==dim,(q,D,kind,i,got,dim)
        V.extend(vs);ls.extend([i]*count)
    V=np.array(V,dtype=np.uint8);ls=np.array(ls);N=len(ls)
    table=np.array([[F.mul(a,b) for b in range(q)] for a in range(q)],dtype=np.uint8)
    O=np.empty((N,N),dtype=np.uint8);Vr=V[:,::-1]
    for i,v in enumerate(V):O[i]=np.bitwise_xor.reduce(table[v,Vr],axis=1)
    assert np.all(O<=1)
    S=ls[:,None]+ls[None,:];O*=((S-D)%2==0)
    B=((S>=D)&((S-D)%2==0)).astype(np.uint8)
    want,o=expected(q,D,kind)
    assert chart.rank_mod(O,2)==o
    assert chart.rank_mod(B^O,2)==want
    print('sample feature PASS',q,D,kind,N,dims,want,o,flush=True)

ORIGINAL=chart.Field
if __name__=='__main__':
    for q,D,kind in ((2,2,'O'),(2,3,'O'),(4,2,'O'),(4,2,'H')):literal(q,D,kind)
    for q,D,kind in ((2,4,'O'),(4,2,'O'),(4,3,'H'),(16,2,'H')):sample(q,D,kind)
