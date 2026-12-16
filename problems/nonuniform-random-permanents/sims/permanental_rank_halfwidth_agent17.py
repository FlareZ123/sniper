#!/usr/bin/env python3
"""Exact diagnostics of the cofactor-span lemma and rectangular no-zero-column bound."""
from itertools import product, combinations, combinations_with_replacement
from collections import Counter
from math import comb, factorial
from random import Random
from fractions import Fraction

def per(A,q):
    n=len(A);d={0:1}
    for row in A:
        dd={}
        for mask,c in d.items():
            for j,x in enumerate(row):
                if mask>>j&1==0:
                    m=mask|1<<j;dd[m]=(dd.get(m,0)+c*x)%q
        d=dd
    return d[(1<<n)-1]

def cof(B,q):
    m=len(B)+1
    return [per([row[:j]+row[j+1:] for row in B],q) for j in range(m)]

def T(B,i,q):
    m=len(B)+1;C=[row for h,row in enumerate(B) if h!=i]
    return [[0 if j==k else per([[row[l] for l in range(m) if l not in (j,k)] for row in C],q) for k in range(m)] for j in range(m)]

def rank(A,q):
    A=[list(row) for row in A];r=0
    if not A:return 0
    for j in range(len(A[0])):
        k=next((k for k in range(r,len(A)) if A[k][j]%q),None)
        if k is None:continue
        A[r],A[k]=A[k],A[r];v=pow(A[r][j]%q,-1,q);A[r]=[v*x%q for x in A[r]]
        for k in range(r+1,len(A)):
            v=A[k][j];A[k]=[(x-v*y)%q for x,y in zip(A[k],A[r])]
        r+=1
        if r==len(A):break
    return r

def check(B,q):
    m=len(B)+1;c=cof(B,q)
    if not any(c):return 0
    j0=next(j for j,x in enumerate(c) if x);eq=[c];Ts=[T(B,i,q) for i in range(m-1)]
    for M in Ts:
        eq.extend([[ (c[j0]*M[j][k]-c[j]*M[j0][k])%q for k in range(m)] for j in range(m) if j!=j0])
    r=rank(eq,q)
    if r==1:
        assert sum(x!=0 for x in c)==1 and all(row[j0]==0 for row in B),(B,c,r)
    for i,M in enumerate(Ts):
        assert [sum(x*y for x,y in zip(row,B[i]))%q for row in M]==c
    return 1

def diagnostic():
    rng=Random(170619);a=b=0
    for m in (2,3):
        for f in product(range(3),repeat=(m-1)*m):
            B=[list(f[i*m:(i+1)*m]) for i in range(m-1)];a+=check(B,3)
    for q in (3,5,7):
        for m in range(3,8):
            for _ in range(50):
                B=[[rng.randrange(q) for j in range(m)] for i in range(m-1)];b+=check(B,q)
    return a,b

def exact_census(q,m,ns):
    rows=list(product(range(q),repeat=m));nrow=len(rows);out=[]
    ok={J:per([rows[i] for i in J],q)==0 for J in combinations_with_replacement(range(nrow),m)}
    for N in ns:
        bad=0
        for J in combinations_with_replacement(range(nrow),N):
            if any(not any(rows[i][j] for i in J) for j in range(m)):continue
            if not all(ok[tuple(J[i] for i in I)] for I in combinations(range(N),m)):continue
            ways=factorial(N)
            for a in Counter(J).values():ways//=factorial(a)
            bad+=ways
        d=N-m+1
        bound=Fraction(1+q*d+comb(m,2)*(d+q*d*(d-1)//2),q**(2*d))+Fraction(comb(m,2),q**(2*d+2))
        assert Fraction(bad,q**(N*m))<=bound
        if m==2:assert bad==N*(q-1)**2+comb(N,2)*(q-1)**3
        out.append((q,m,N,bad,q**(N*m)))
    return out

if __name__=='__main__':
    print('PASS exhaustive and random cofactor-span stability witnesses',diagnostic())
    print('PASS exact no-zero-column failure census',exact_census(3,2,range(2,11))+exact_census(3,3,range(3,6)))
