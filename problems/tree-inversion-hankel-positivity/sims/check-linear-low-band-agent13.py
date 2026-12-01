#!/usr/bin/env python3
"""Exact checks supporting the arbitrary-gap low-band proof; not its proof."""
from fractions import Fraction as Q
from itertools import combinations, permutations
from math import factorial, comb
from random import Random

def det(M):
    n = len(M)
    if n == 0:
        return Q(1)
    a = [[Q(x) for x in row] for row in M]
    result = Q(1)
    for i in range(n):
        p = next((k for k in range(i,n) if a[k][i]), None)
        if p is None:
            return Q(0)
        if p != i:
            a[p], a[i] = a[i], a[p]
            result = -result
        v = a[i][i]
        result *= v
        for k in range(i+1,n):
            c = a[k][i]/v
            for j in range(i+1,n):
                a[k][j] -= c*a[i][j]
            a[k][i] = 0
    return result

def H(A,B):
    return [[factorial(a+b) for b in B] for a in A]

def inv_abs(M,p,j,D=None):
    if D is None:
        D = det(M)
    return det([[v for k,v in enumerate(row) if k != j]
                for i,row in enumerate(M) if i != p])/D

def laguerre_inv(r,s,p,j):
    return sum((Q(factorial(k), factorial(k+s)) *
                comb(k+s,k-p)*comb(k+s,k-j)/
                (factorial(p)*factorial(j))
                for k in range(max(p,j),r)), Q(0))

def verify_inverse():
    count=0
    for r in range(1,5):
        for A in combinations(range(6),r):
            for B in combinations(range(6),r):
                M=H(A,B); D=det(M)
                assert D>0
                for p,a in enumerate(A):
                    for j,b in enumerate(B):
                        s=a+b-p-j
                        dense=laguerre_inv(r,s,p,j)
                        actual=inv_abs(M,p,j,D)
                        assert 0<actual<=dense
                        assert dense<=Q((r+a+b)**(a+b+1),factorial(a)*factorial(b))
                        count+=1
    print('inverse compression / bound:',count,'exact entries')
    count=0
    for r in range(1,7):
        for s in range(6):
            M=H(tuple(range(r)),tuple(range(s,s+r))); D=det(M)
            for p in range(r):
                for j in range(r):
                    assert inv_abs(M,p,j,D)==laguerre_inv(r,s,p,j)
                    count+=1
    print('Laguerre inverse:',count,'exact entries')

# Truncated rational polynomial arithmetic.
D=10
Z=(Q(0),)*(D+1)
ONE=(Q(1),)+(Q(0),)*D

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def scale(a,c): return tuple(c*x for x in a)
def mul(a,b):
    return tuple(sum((a[j]*b[i-j] for j in range(i+1)),Q(0)) for i in range(D+1))
def shift(a,j): return Z if j>D else (Q(0),)*j+a[:D+1-j]
def inv(a):
    assert a[0]==1
    out=[Q(1)]
    for i in range(1,D+1):
        out.append(-sum(a[j]*out[i-j] for j in range(1,i+1)))
    return tuple(out)
def prod(seq):
    out=ONE
    for a in seq: out=mul(out,a)
    return out

def excursions(N):
    # P_(h,k)=q^h/(h-k+1)!; all terms of degree <=D only.
    cur={0:ONE}; out=[ONE]
    for _ in range(N):
        nxt={}
        for h,a in cur.items():
            if h>D: continue
            for k in range(h+2):
                nxt[k]=add(nxt.get(k,Z),scale(shift(a,h),Q(1,factorial(h-k+1))))
        cur=nxt; out.append(cur.get(0,Z))
    return out

def pdet(M):
    r=len(M); out=Z
    for p in permutations(range(r)):
        sign=(-1)**sum(p[i]>p[j] for i in range(r) for j in range(i+1,r))
        out=add(out,scale(prod(M[i][p[i]] for i in range(r)),sign))
    return out

def verify_renewal():
    a=excursions(30)
    lam=mul(a[D+1],inv(a[D])); C=mul(a[D],prod([inv(lam)]*D))
    powlam=ONE; f=[]
    for n in range(len(a)):
        f.append(add(mul(a[n],inv(mul(C,powlam))),scale(ONE,-1)))
        assert all(x==0 for x in f[-1][:min(n+1,D+1)])
        assert sum(abs(c)*Q(1,128)**k for k,c in enumerate(f[-1]))<=Q(1,2)
        powlam=mul(powlam,lam)
    print('renewal valuation and truncated norm:',len(a),'indices')
    rng=Random(20261201); cases=0
    for r in range(1,6):
        for _ in range(35):
            A=tuple(sorted(rng.sample(range(14),r)))
            B=tuple(sorted(rng.sample(range(14),r)))
            M=H(A,B); D0=det(M)
            actual=pdet([[scale(a[i+j],factorial(i+j)) for j in B] for i in A])
            norm=pdet([[scale(add(ONE,f[i+j]),factorial(i+j)) for j in B] for i in A])
            S=sum(A)+sum(B)
            assert actual==mul(prod([C]*r+[lam]*S),norm)
            lengths=[i+j for i,j in zip(A,reversed(B))]
            bulk=prod(a[n] for n in lengths)
            correction=mul(scale(norm,1/D0),prod(inv(add(ONE,f[n])) for n in lengths))
            assert actual==scale(mul(bulk,correction),D0)
            P0=sum(max(n-1,0) for n in lengths)
            for u in range(D):
                assert bulk[u+1]>=Q(P0-3*u,2*(u+1))*bulk[u]
            for d in range(1,D+1):
                R=r+2*d
                assert abs(correction[d])<=(4096*R)**d
            cases+=1
    print('renewal factorization / bulk recurrence / correction:',cases,'exact arbitrary-gap cases')

if __name__=='__main__':
    verify_inverse()
    verify_renewal()
