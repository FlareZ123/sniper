#!/usr/bin/env python3
"""Replay optimal-deficit intermediate sublinear independence construction."""
from collections import defaultdict
from tree_constant_deficit_agent128 import defect

def construct(r,k):
    assert r>=4 and k>=1
    S=sum(range(3,r+1));N=2*k-1;H=r*N;T=2*N-k
    a=H-2*T+S;t=3*r+3
    c=('c',);B=[('B',i) for i in range(t)];U={j:('u',j) for j in range(3,r+1)}
    A=[('A',i) for i in range(a)];L=[('L',i) for i in range(k)];P=[('P',i) for i in range(k-1)]
    W=[c]+B+[c]+A;E=[(c,b) for b in B]+[(c,A[0]),(c,U[3]),(U[r],L[0])]
    E.extend((U[j],U[j+1]) for j in range(3,r))
    for i in range(k-1):E.extend([(L[i],P[i]),(L[i+1],P[i])])
    for d in range(1,k+r):
        if d<=r:W.extend(U[j] for j in range(max(3,d),r+1))
        for i in range(min(k-1,d-1),max(0,d-r)-1,-1):
            W.append(L[i])
            if i:W.append(P[i-1])
    for i in range(k-1,-1,-1):
        W.append(L[i])
        if i<k-1:W.extend([P[i]]*2)
    W.extend(A[::-1]);W.extend(B+B[::-1]);m=len(W)
    n=N+a+t+r-1
    assert len(set(W))==n and m==3*(T+a)+3*t+2
    assert 2*(t+2+a+S+2*r*r)<=m
    return W,E,(a,t,N,k,S)

if __name__=='__main__':
    for r,k in [(4,100),(10,100),(25,500),(50,1000),(100,3000)]:
        W,E,P=construct(r,k);m=len(W);pos=defaultdict(list)
        for i,v in enumerate(W,1):pos[v].append(i)
        a,t,N,k,S=P
        for i in range(a):
            x,y=pos[('A',i)];assert x==t+3+i and m+1-y==2*t+1+i
            assert x-1<=m+1-y
        mx=max((defect(pos,m,a,b),a,b) for x,y in E for a,b in [(x,y),(y,x)])
        print(r,k,'n',len(pos),'m',m,'params',P,'max',mx,flush=True)
        assert mx[0]<=0
