#!/usr/bin/env python3
"""Exact higher-kernel and transition-matrix tests; standard library only."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from math import factorial, prod
import sys

@lru_cache(None)
def partitions(n, m):
    if n == 0:
        return ((),)
    return tuple((i,) + a for i in range(min(n, m), 0, -1)
                 for a in partitions(n-i, i))

@lru_cache(None)
def grouped(lam):
    # Number of set partitions of labelled parts with each sorted block-sum list.
    if not lam:
        return {(): 1}
    ans = Counter()
    for mu, c in grouped(lam[1:]).items():
        ans[tuple(sorted(mu+(lam[0],), reverse=True))] += c
        for i, v in enumerate(mu):
            ans[tuple(sorted(mu[:i]+mu[i+1:]+(v+lam[0],), reverse=True))] += c
    return ans

@lru_cache(None)
def fake(a,b):
    # q^b times q-hook-length quotient; highest degree a*b.
    N=a+b; M=a*b
    poly=[1]+[0]*M
    for i in range(1,N+1):
        for j in range(M,i-1,-1): poly[j]-=poly[j-i]
    for row,width in enumerate((a,b)):
        for col in range(width):
            h=width-col+int(row==0 and col<b)
            for j in range(h,M+1): poly[j]+=poly[j-h]
    return tuple(([0]*b+poly)[:M+1])

def matmul(A,B):
    C=[[0]*len(B[0]) for _ in A]
    for i,row in enumerate(A):
        for k,a in enumerate(row):
            if a:
                for j,b in enumerate(B[k]):
                    if b: C[i][j]+=a*b
    return C

def rank(A):
    A=[list(map(Fraction,row)) for row in A]
    if not A:return 0
    r=0
    for j in range(len(A[0])):
        k=next((k for k in range(r,len(A)) if A[k][j]),None)
        if k is None:continue
        A[r],A[k]=A[k],A[r];v=A[r][j]
        for k in range(r+1,len(A)):
            if A[k][j]:
                f=A[k][j]/v
                A[k][j:]=[a-f*b for a,b in zip(A[k][j:],A[r][j:])]
        r+=1
        if r==len(A):break
    return r

def powranks(A,n):
    B=A; ans=[len(A)]
    for k in range(1,n):
        ans.append(rank(B)); B=matmul(B,A)
    ans.append(0)
    return ans

def coeff(poly,n):return poly[n] if n<len(poly) else 0

def check(n):
    L=partitions(n,n);ix={v:i for i,v in enumerate(L)};N=len(L)
    G=[[0]*N for _ in L];R=[[0]*N for _ in L];C=[[0]*N for _ in L]
    for i,lam in enumerate(L):
        for mu,v in grouped(lam).items():
            if mu==lam:continue
            j=ix[mu];G[i][j]=v
            R[i][j]=v*prod(factorial(k) for k in Counter(mu).values())
            if len(mu)==len(lam)-1:C[i][j]=v
    rr=powranks(R,n);rg=powranks(G,n);rc=powranks(C,n)
    pred=[N]+[N-sum(coeff(fake(d+k-1,d),n) for d in range(1,n+1)) for k in range(1,n+1)]
    assert rc==pred,(n,rc,pred)
    if n<=9: assert rr==rg==rc
    if n==10:
        assert rr==[42,33,25,18,13,8,5,3,2,1,0]
        assert rg==[42,33,25,18,12,8,5,3,2,1,0]
    print(n, 'R-D:',rr,'normalized:',rg,'quadratic:',rc, flush=True)

if __name__=='__main__':
    for n in range(1,int(sys.argv[1]) + 1 if len(sys.argv)>1 else 11):check(n)
