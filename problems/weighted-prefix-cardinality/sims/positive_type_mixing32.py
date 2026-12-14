#!/usr/bin/env python3
"""Exact diagnostics for positive-sum fixed-type kernel identities.
No external dependencies. Not a numerical spectral-gap certificate.
"""
from fractions import Fraction as F
from math import comb
from random import Random
import argparse

def matmul(a,b):
    n=len(a)
    return [[sum(a[i][l]*b[l][j] for l in range(n)) for j in range(n)] for i in range(n)]

def matadd(a,b):
    return [[x+y for x,y in zip(u,v)] for u,v in zip(a,b)]

def zeros(n): return [[0]*n for _ in range(n)]
def apply(a,f): return [sum(x*y for x,y in zip(row,f)) for row in a]
def norm2(f): return sum(x*x for x in f)
def add(a,b): return [x+y for x,y in zip(a,b)]
def scale(c,a): return [c*x for x in a]

def count_kernels(a,b,K):
    n=len(a)
    U=[[[int(i==p[j]) for j in range(n)] for i in range(n)] for p in (a,b)]
    C=[[[[int(i==j) for j in range(n)] for i in range(n)]]]
    for k in range(1,K+1):
        prev=C[-1]; row=[]
        for i in range(k+1):
            X=matmul(U[0],prev[i-1]) if i else zeros(n)
            Y=matmul(U[1],prev[i]) if i<k else zeros(n)
            row.append(matadd(X,Y))
        C.append(row)
    return C,U

def test(rng,n,K):
    a=list(range(n));b=list(range(n));rng.shuffle(a);rng.shuffle(b)
    C,U=count_kernels(a,b,K)
    for k,row in enumerate(C):
        for i,A in enumerate(row):
            assert all(sum(x)==comb(k,i) for x in A)
            assert all(sum(A[j][l] for j in range(n))==comb(k,i) for l in range(n))
    split_checks=0
    for k in range(1,K+1):
        r=rng.randrange(k+1)
        for i in range(k+1):
            S=zeros(n)
            for j in range(max(0,i-k+r),min(i,r)+1):
                S=matadd(S,matmul(C[k-r][i-j],C[r][j]))
            assert S==C[k][i]
            split_checks+=1
    theta=F(rng.randrange(1,K),K)
    f=[F(rng.randrange(1,8)) for _ in range(n)]
    f=scale(1/sum(f),f)
    g=[F(0)]*n; pows=[]; square_sum=F(0)
    for r,row in enumerate(C):
        v=[F(0)]*n
        for i,A in enumerate(row):
            weight=theta**i*(1-theta)**(r-i)
            component=scale(weight,apply(A,f))
            v=add(v,component)
            square_sum+=norm2(component)
        g=add(g,v);pows.append(v)
    P=[[theta*x+(1-theta)*y for x,y in zip(u,v)] for u,v in zip(*U)]
    for r in range(K):assert apply(P,pows[r])==pows[r+1]
    assert square_sum<=norm2(g)
    assert add(g,scale(-1,apply(P,g)))==add(f,scale(-1,apply(P,pows[-1])))
    # Exact hypergeometric mixture and its first two moments at every split.
    mix_checks=0
    for k in range(2,K+1):
        r=rng.randrange(1,k)
        i=rng.randrange(k+1)
        d=comb(k,i); weights=[F(comb(r,j)*comb(k-r,i-j),d) if 0<=i-j<=k-r else F(0) for j in range(r+1)]
        mean=F(r*i,k)
        assert sum(weights)==1 and sum(j*w for j,w in enumerate(weights))==mean
        assert sum((j-mean)**2*w for j,w in enumerate(weights))==F(r*i*(k-i)*(k-r),k*k*(k-1))
        full=scale(F(1,d),apply(C[k][i],f))
        v=[F(0)]*n
        for j,w in enumerate(weights):
            if not w: continue
            pre=scale(F(1,comb(r,j)),apply(C[r][j],f))
            post=scale(F(1,comb(k-r,i-j)),apply(C[k-r][i-j],pre))
            v=add(v,scale(w,post))
            assert norm2(post)<=norm2(pre)
        assert v==full
        mix_checks+=1
    return split_checks,mix_checks

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=32);ap.add_argument('--samples',type=int,default=32);ap.add_argument('--max-length',type=int,default=15)
    args=ap.parse_args();rng=Random(args.seed);s=m=0
    for _ in range(args.samples):
        u,v=test(rng,rng.randrange(2,8),args.max_length);s+=u;m+=v
    print(f'PASS: {args.samples} actions; {s} exact kernel splits; {m} hypergeometric mixture/moment and contraction checks; all positive-sum and telescoping identities.')
if __name__=='__main__':main()
