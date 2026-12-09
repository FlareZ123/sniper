"""Exact rank recurrence and factorial-cofactor checks for the near-support theorem."""
from math import comb, factorial
from random import Random
from fractions import Fraction

def moments(N,E,K):
    old=[[[0]*(K+1) for _ in range(E+1)]]; old[0][0][0]=1
    ans=[None]
    for n in range(1,N+1):
        W=[[sum(R[e][k] for R in old) for k in range(K+1)] for e in range(E+1)]
        ans.append(W)
        if n==N:break
        suffix=[row[:] for row in W]
        new=[]
        for r in range(n+1):
            v=[row[:] for row in W]
            for e in range(1,min(E,n-1)+1):
                for j in range(1,min(r,K-e+1)+1):
                    c=comb(r,j)
                    for k in range(e+j-1,K+1):
                        v[e][k]+=c*suffix[e-1][k-j]
            new.append(v)
            if r<n:
                for e in range(E+1):
                    for k in range(K+1):suffix[e][k]-=old[r][e][k]
        old=new
    return ans

def det(A):
    A=[list(map(Fraction,row)) for row in A]; d=1
    for k in range(len(A)):
        if not A[k][k]:
            r=next((r for r in range(k+1,len(A)) if A[r][k]),None)
            if r is None:return 0
            A[k],A[r]=A[r],A[k];d=-d
        p=A[k][k];d*=p
        for i in range(k+1,len(A)):
            q=A[i][k]/p
            for j in range(k+1,len(A)):A[i][j]-=q*A[k][j]
    return d

def fdet(R,C):return det([[factorial(r+c) for c in C] for r in R])

M=moments(24,16,24); checks=0
for e in range(2,17):
    for s in range(2,min(e,7)+1):
        n=e+s;L=(e+s-2)//(s-1);h=L//2;b=L-h
        for k in range(e,25):
            assert s*M[n+1][e][k]*n**b>=M[n][e][k]*(n+h+1)**b, (e,s,k)
            checks+=1
print('rank-growth checks',checks)
rng=Random(1709642); checks=0
for _ in range(100):
    m=rng.randint(2,6);R=sorted(rng.sample(range(20),m));C=sorted(rng.sample(range(20),m))
    base=fdet(R[:-1],C[:-1]);T=m-1+sum(R[:-1])+sum(C[:-1]);N=R[-1]+C[-1]
    for i in range(m):
        for j in range(m):
            d=N-R[i]-C[j];F=fdet(R[:i]+R[i+1:],C[:j]+C[j+1:]);bound=1
            for z in range(d):bound*=T+z
            assert 0<F<=base*bound
            checks+=1
print('cofactor checks',checks)
