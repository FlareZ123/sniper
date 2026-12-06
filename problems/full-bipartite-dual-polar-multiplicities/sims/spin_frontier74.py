#!/usr/bin/env python3
"""Exact rank diagnostics for the even-characteristic spin frontier."""
from itertools import product
import numpy as np
from dual_modular_chart74 import Field,graph,forms,subspaces,rank_mod

def rank_formula(q,D):
    f=q.bit_length()-1
    assert q==2**f
    return D+(2*(2**D-1)**f if D%2==0 else q**D+(2**D-2)**f)

def check_rank(q,D,kind='S',d=0):
    F,ls,R=graph(q,D,kind,d);A=R+R.T;N=len(ls)
    P=A.copy()
    for _ in range(D-2):
        P=P@A;P.data%=2;P.eliminate_zeros()
    P=P.toarray()%2
    assert rank_mod(P,2)==rank_formula(q,D),(q,D,kind)
    S=ls[:,None]+ls[None,:]
    B=((S>=D-1)&((S-(D-1))%2==0)).astype(np.int64)
    O=P^B
    assert rank_mod(O,2)==rank_formula(q,D)-D
    print('rank PASS',q,D,kind,N,rank_formula(q,D),flush=True)

def powf(F,x,n):
    y=1
    while n:
        if n&1:y=F.mul(y,x)
        x=F.mul(x,x);n>>=1
    return y

def det(F,A):
    A=[list(row) for row in A];n=len(A);ans=1
    for j in range(n):
        k=next((k for k in range(j,n) if A[k][j]),None)
        if k is None:return 0
        A[k],A[j]=A[j],A[k];a=A[j][j];ans=F.mul(ans,a);inv=powf(F,a,F.q-2)
        for k in range(j+1,n):
            c=F.mul(A[k][j],inv)
            if c:
                for l in range(j+1,n):A[k][l]=F.add(A[k][l],F.mul(c,A[j][l]))
    return ans

def rows(W,B,D):
    k=len(W);piv=[next(i for i,x in enumerate(w) if x) for w in W]
    X=[]
    for j in range(D):
        if j in piv:continue
        x=[0]*(2*D);x[j]=1
        for i,p in enumerate(piv):x[p]=W[i][j]
        X.append(x)
    for i,w in enumerate(W):
        x=[0]*D
        for j,p in enumerate(piv):x[p]=B[i][j]
        X.append(x+list(w))
    return X

def features(F,X,D):
    v=[]
    for S in range(2**D):
        cols=[i+(D if S>>i&1 else 0) for i in range(D)]
        v.append(det(F,[[row[i] for i in cols] for row in X]))
    f=F.q.bit_length()-1
    T=[]
    for ss in product(range(2**D),repeat=f):
        x=1
        for t,s in enumerate(ss):x=F.mul(x,powf(F,v[s],1<<t))
        T.append(x)
    return T

def f_rank(F,V):
    basis={}
    for row in V:
        row=list(row)
        for j,a in enumerate(row):
            if not a:continue
            if j in basis:
                for k in range(j,len(row)):row[k]=F.add(row[k],F.mul(a,basis[j][k]))
            else:
                inv=powf(F,a,F.q-2)
                basis[j]=[F.mul(x,inv) for x in row];break
    return len(basis)

def check_features(q,D):
    F=Field(q);V=[];X=[];ls=[]
    for k in range(D+1):
        for W in subspaces(q,D,k):
            for B,C in forms(F,k,'S',0):
                x=rows(W,B,D);v=features(F,x,D)
                X.append(x);V.append(v);ls.append(k)
    f=q.bit_length()-1
    assert f_rank(F,[v for i,v in zip(ls,V) if i==D])==q**D
    assert f_rank(F,[v for i,v in zip(ls,V) if i==D-1])==(2**D-1)**f
    import random
    rng=random.Random(7419);N=len(X)
    pairs=product(range(N),repeat=2) if N<=100 else ((rng.randrange(N),rng.randrange(N)) for _ in range(5000))
    for i,j in pairs:
        P=[[F.sum(F.mul(a[t],b[t+D])^F.mul(a[t+D],b[t]) for t in range(D)) for b in X[j]] for a in X[i]]
        v=F.sum(F.mul(x,y) for x,y in zip(V[i],reversed(V[j])))
        assert v==powf(F,det(F,P),q-1)
    print('feature PASS',q,D,N,flush=True)

if __name__=='__main__':
    for q,D in ((2,2),(2,3),(2,4),(4,2),(4,3)):
        check_rank(q,D)
    for q,D in ((2,2),(2,3),(2,4),(4,2)):
        check_rank(q,D,'O',1)
    for q,D in ((2,2),(2,3),(4,2),(4,3)):
        check_features(q,D)
