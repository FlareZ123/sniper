#!/usr/bin/env python3
"""Exact enumeration for order-42 exclusion; Python standard library only."""
from fractions import Fraction as F
from itertools import product
from collections import Counter
from math import lcm

def mul(a,b):
    z=0
    while b:
        if b&1: z ^= a
        b >>= 1
        a <<= 1
        if a&4: a ^= 7
    return z

def incidence(hermitian):
    P=[p for p in product(range(4), repeat=3)
       if any(p) and next(x for x in p if x)==1]
    def dot(x,y):
        s=0
        for a,b in zip(x,y):
            s ^= mul(a,mul(b,b) if hermitian else b)
        return s
    M=[[int(dot(x,y)==0) for y in P] for x in P]
    assert len(M)==21
    assert all(sum(r)==5 for r in M)
    assert all(M[i][j]==M[j][i] for i,j in product(range(21),repeat=2))
    assert all(sum(M[i][k]*M[k][j] for k in range(21))==1+4*(i==j)
               for i,j in product(range(21),repeat=2))
    return M

def null_basis(A):
    A=[[F(v) for v in r] for r in A]
    n=len(A[0]); pivots=[]
    for c in range(n):
        i=len(pivots)
        k=next((k for k in range(i,len(A)) if A[k][c]),None)
        if k is None: continue
        A[i],A[k]=A[k],A[i]
        d=A[i][c]; A[i]=[x/d for x in A[i]]
        for k,r in enumerate(A):
            if k!=i and r[c]:
                d=r[c];A[k]=[x-d*y for x,y in zip(r,A[i])]
        pivots.append(c)
    free=[j for j in range(n) if j not in pivots]
    B=[]
    for j in free:
        v=[F(0)]*n;v[j]=F(1)
        for k,i in enumerate(pivots):v[i]=-A[k][j]
        B.append(v)
    d=lcm(*(x.denominator for v in B for x in v))
    return [[int(d*x) for x in v] for v in B],d,free

def census(hermitian):
    M=incidence(hermitian)
    A=[[M[i][j]+2*(i==j) for j in range(21)] for i in range(21)]
    B,d,free=null_basis(A)
    assert all(sum(a*x for a,x in zip(r,v))==0 for r in A for v in B)
    assert all(B[i][j]==d*(i==k) for i in range(len(B)) for k,j in enumerate(free))
    assert len(B)==(9 if hermitian else 10)
    abspts=[i for i in range(21) if M[i][i]]
    assert len(abspts)==(9 if hermitian else 5)
    nucleus=None
    if not hermitian:
        N=[i for i in range(21) if all(M[i][j] for j in abspts)]
        assert len(N)==1;nucleus=N[0]
    C=Counter()
    cols=list(zip(*B))
    for u in product((-1,0,1),repeat=len(B)):
        z=[]
        for b in cols:
            y=sum(x*v for x,v in zip(u,b))
            if y not in (-d,0,d):break
            z.append(y//d)
        else:
            assert sum(z)==0
            assert all(sum(x*y for x,y in zip(r,z))==0 for r in A)
            w=sum(x*x for x in z)
            a=sum(z[i]**2 for i in abspts)
            C[(w,a) if hermitian else (w,a,z[nucleus]**2)]+=1
    return C

if __name__=='__main__':
    O=census(False);U=census(True)
    assert O=={(0,0,0):1,(6,0,0):20,(8,0,0):30,(8,2,0):20,
              (10,2,1):120,(12,2,1):180,(14,2,0):40,(16,4,0):30}
    assert U=={(0,0):1,(8,2):72,(12,4):108,(16,8):18}
    print('orthogonal polarity:',sorted(O.items()))
    print('unitary polarity:',sorted(U.items()))
    print('exact ternary eigenspace census verified')
