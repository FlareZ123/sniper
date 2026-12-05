#!/usr/bin/env python3
"""Exploratory exact modular rank scan; no finite premise in the theorems.
K alone occasionally loses rank; L restored all such small-profile cases.
"""
import numpy as np
from itertools import combinations_with_replacement
P=1000000007

def mul(a,b):
    # Small shape bounds below make the integer convolution exact in int64.
    return np.convolve(a,b)%P

def rank(A):
    A=np.array(A,dtype=np.int64,copy=True)%P
    n,c=A.shape;r=0
    for j in range(c):
        q=np.flatnonzero(A[r:,j])
        if not len(q):continue
        i=r+q[0];A[[i,r]]=A[[r,i]]
        inv=pow(int(A[r,j]),-1,P);A[r,j:]=A[r,j:]*inv%P
        if r+1<n:A[r+1:,j:]=(A[r+1:,j:]-A[r+1:,j:j+1]*A[r:r+1,j:])%P
        r+=1
        if r==n:break
    return r

def data(ells):
    t=sum(ells);Q=np.array([1],dtype=np.int64)
    for a in ells:Q=mul(Q,np.ones(a+1,dtype=np.int64))
    B=Q[1:];Bv=B[::-1];H=[];V=[]
    for i,a in enumerate(ells):
        Q0=np.array([1],dtype=np.int64)
        for k,b in enumerate(ells):
            if k!=i:Q0=mul(Q0,np.ones(b+1,dtype=np.int64))
        for j in range(1,a+1):
            h=mul(Q0,np.ones(j,dtype=np.int64))
            v=mul(np.ones(j,dtype=np.int64),np.ones(a+1-j,dtype=np.int64))
            H.append(np.pad(h,(0,t-len(h))));V.append(np.pad(v,(0,t-len(v))))
    H=np.array(H).T;V=np.array(V).T
    X=np.column_stack([mul(Bv,H[:,j]) for j in range(t)])
    Z=np.column_stack([mul(Bv,V[:,j]) for j in range(t)])
    return t,H,V,X,Z,B

def k_rank(d,m):
    t,H,V,X,Z,B=d;N=m+2*t
    K=np.zeros((N,t),dtype=np.int64)
    K[:2*t-1]+=Z;K[m+1:]-=Z[::-1]
    R=np.array(list(range(1,m+1))+[1],dtype=np.int64)
    for i,r in enumerate(R):K[i:i+2*t-1]-=r*X
    for i,r in enumerate(R[::-1]):K[i+1:i+2*t]+=r*X[::-1]
    return rank(K)

def l_rank(d,m):
    t,H,V,X,Z,B=d;N=m+t
    L=np.zeros((N,t+(m+1)//2),dtype=np.int64)
    L[:t,:t]+=V
    R=np.array(list(range(1,m+1))+[1],dtype=np.int64)
    for i,r in enumerate(R):L[i:i+t,:t]-=r*H
    for j in range(1,(m+1)//2+1):
        U=mul(np.ones(j,dtype=np.int64),np.ones(m+1-j,dtype=np.int64))
        L[1:,t+j-1]=-mul(B,U)
    return rank(L)-(m+1)//2

if __name__=='__main__':
    count=0;bad=[];loss=[]
    for k in range(1,5):
        for ells in combinations_with_replacement(range(1,9),k):
            d=data(ells);target=rank(np.vstack((d[1],d[2])))
            for m in range(4,min(2*d[0]+2,18)):
                count+=1;r=k_rank(d,m)
                if r<target:
                    ll=l_rank(d,m);bad.append((ells,m,r,ll,target))
                    if ll<target:loss.append(bad[-1])
    print('count',count,'K-loss',len(bad),'L-loss',len(loss))
    print('K-loss cases',bad)
    assert count==6714 and len(bad)==16 and not loss
