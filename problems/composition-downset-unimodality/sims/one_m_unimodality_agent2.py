#!/usr/bin/env python3
"""Exact replay of unimodality and defect monotonicity on all tested {1,m} hosts."""
from itertools import product
import random

def rank(w):
    m=max(w,default=1);f=[1];nxt=[None]*(m+1);total=0
    for a in reversed(w):
        total+=a
        for j in range(1,a+1):nxt[j]=f
        g=[0]*(total+1);g[0]=1
        for j in range(1,m+1):
            if nxt[j] is not None:
                for i,x in enumerate(nxt[j]):g[i+j]+=x
        f=g
    return f

def at(f,i):return f[i] if 0<=i<len(f) else 0

def windows(f,m):
    Q=[];G=[];B=[]
    for i in range(len(f)+m):
        q=sum(at(f,i-j) for j in range(1,m+1))
        Q.append(q);G.append(q-at(f,i-1));B.append(int(i==0)+q-at(f,i))
    return Q,G,B

def check(w,m):
    f=rank(w);Q,G,b=windows(f,m);p=f.index(max(f));q=Q.index(max(Q))
    assert all(f[i]>=f[i-1] for i in range(1,p+1)),(w,f,p)
    assert all(f[i]<=f[i-1] for i in range(p+1,len(f))),(w,f,p)
    assert p+1<=q
    assert all(b[i]>=b[i-1] for i in range(1,q+1)),(w,b,q)
    assert all(G[i]>=G[i-1] for i in range(1,q+1)),(w,G,q)
    assert all(G[i]<=G[i-1] for i in range(q+2,len(G))),(w,G,q)
    if m in w:
        a=w.index(m);v=w[a+1:];g=rank(v);_,cv,d=windows(g,m)
        for n in range(1,len(f)+1):
            assert at(f,n)-at(f,n-1)==at(cv,n)-at(d,n-a-1),(w,n)
        for n in range(1,len(b)+1):
            t=n-a-1
            assert at(b,n)-at(b,n-1)==sum(at(d,n-j) for j in range(2,m+1))+at(d,t)-sum(at(d,t-j) for j in range(1,m+1)),(w,n)

if __name__=='__main__':
    N=0;rng=random.Random(212)
    for m in range(2,9):
        L=14 if m==2 else 10
        for n in range(L+1):
            for w in product((1,m),repeat=n):check(w,m);N+=1
    for j in range(1000):
        m=rng.randrange(2,21);check(tuple(rng.choice((1,m)) for _ in range(rng.randrange(12,40))),m);N+=1
    print('PASS',N,'hosts; exhaustive m=2 through length 14, m=3..8 through length 10; 1000 seeded hosts max part <=20, length 12..39')
