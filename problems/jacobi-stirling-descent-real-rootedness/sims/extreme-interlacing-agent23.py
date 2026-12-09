#!/usr/bin/env python3
"""Exact recurrence, Sturm, Laguerre, and Bezout checks; standard library only."""
from math import gcd, comb
from functools import reduce
import argparse

def T(a,c):
    b=[0]*(len(a)+1)
    for r,v in enumerate(a):
        b[r]+=(r+1)*v
        b[r+1]+=(r+c)*v
    return b

def add(a,b):
    return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
            for i in range(max(len(a),len(b)))]

def word(k,retained):
    a=[1]
    for i in range(1,k+1):
        for _ in range((i>1)+(i in retained)):
            a=T(a,i+1)
    return a

def table(K):
    prev=[[1],[1,2]]
    yield 1,prev
    for k in range(2,K+1):
        row=[]
        for j in range(k+1):
            a=prev[j] if j<k else []
            b=T(prev[j-1],k+1) if j else []
            row.append(T(add(a,b),k+1))
        yield k,row
        prev=row

def deriv(a):
    return [i*a[i] for i in range(1,len(a))]

def prim(a):
    while a and a[-1]==0:a.pop()
    if not a:return []
    g=abs(reduce(gcd,a))
    return [x//g for x in a]

def rem(a,b):
    # Positive scaling at every pseudo-division step preserves Sturm signs.
    a=a[:]
    while a and len(a)>=len(b):
        l=abs(b[-1]);s=1 if b[-1]>0 else -1
        q=s*a[-1];d=len(a)-len(b)
        a=[l*x for x in a]
        for i,v in enumerate(b):a[i+d]-=q*v
        a=prim(a)
    return a

def sign(v):return (v>0)-(v<0)

def var(signs):
    signs=[s for s in signs if s]
    return sum(a!=b for a,b in zip(signs,signs[1:]))

def count(a):
    if len(a)==1:return 0
    b=prim(deriv(a));a=prim(a[:]);seq=[a,b]
    while b:
        r=[-x for x in rem(a,b)]
        if not r:break
        seq.append(r);a,b=b,r
    return var([sign(sum(v*(-1)**i for i,v in enumerate(p))) for p in seq])-var([sign(p[0]) for p in seq])

def heval(a,p,q):
    d=len(a)-1
    return sum(v*p**i*q**(d-i) for i,v in enumerate(a))

def negative_bezout(f,g):
    n=len(f)-1
    assert len(g)==n+1
    B=[[0]*n for _ in range(n)]
    for i in range(1,n+1):
        for j in range(i):
            c=g[i]*f[j]-f[i]*g[j]
            for k in range(i-j):B[i-1-k][j+k]+=c
    return B

def pd(A):
    A=[r[:] for r in A];n=len(A);den=1
    for k in range(n):
        a=A[k][k]
        if a<=0:return False,k,a
        for i in range(k+1,n):
            for j in range(i,n):
                b=A[i][j]*a-A[i][k]*A[j][k]
                q,r=divmod(b,den)
                assert r==0
                A[i][j]=A[j][i]=q
        den=a
    return True,n,den

def main(K,E):
    f=word(13,set(range(1,7)));g=word(13,set(range(8,14)))
    h=add([200*v for v in f],g)
    assert len(h)==19 and count(f)==18 and count(g)==18 and count(h)==16
    lag=heval(deriv(h),-9,10)**2-heval(h,-9,10)*heval(deriv(deriv(h)),-9,10)
    assert lag==-1553675824448074316112977598384468580248906595264585636800000000
    print('weighted counterexample: 16/18 real roots in (-1,0); scaled Laguerre=',lag,flush=True)
    total=0
    for k,row in table(K):
        for j,a in enumerate(row):
            assert len(a)==k+j and a[0]==comb(k,j)
            assert count(a)==len(a)-1,(k,j)
            total+=1
        print('k=',k,'all aggregates strict',flush=True)
    print('verified',total,'polynomials')
    for k in range(2,E+1):
        bad=[]
        for j in range(1,k):
            f=word(k,set(range(1,j+1)));g=word(k,set(range(k-j+1,k+1)))
            a,i,minor=pd(negative_bezout(f,g))
            if not a:bad.append((j,i+1,'zero' if minor==0 else 'negative'))
        if k<=12:assert not bad
        if k==13:assert bad==[(6,18,'negative')]
        print('extremes',k,bad,flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('-K',type=int,default=20)
    p.add_argument('-E',type=int,default=22)
    a=p.parse_args()
    main(a.K,a.E)
