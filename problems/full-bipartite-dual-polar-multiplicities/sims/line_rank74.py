#!/usr/bin/env python3
"""Exact all-rank modular top-to-line incidence via digit transfer states."""
from itertools import product
from functools import lru_cache
from math import comb
import argparse


@lru_cache(None)
def bounded(n,p):
    a=[1]
    for _ in range(n):
        b=[0]*(len(a)+p-1)
        for k,x in enumerate(a):
            for j in range(p):b[k+j]+=x
        a=b
    return tuple(a)


def matrix(n,p,c):
    # States 0,1: small raw weights with aggregate carry 0,1.
    # States 2+2*s+k: big projective class, seen nonzero digit s, carry k.
    d=bounded(n,p)
    get=lambda a:d[a] if 0<=a<len(d) else 0
    M=[[0]*6 for _ in range(6)]
    for k in (0,1):
        for l in (0,1):
            A=c+k-p*l
            M[k][l]=get(A)
            # Before the first nonzero digit, G=0 and A=p-1.
            if A==p-1:M[2+k][2+l]=1
            # At first nonzero digit, A=G-1; G>=1.
            if A>=0:M[2+k][4+l]=get(A+1)
            # After that digit, A=G.
            M[4+k][4+l]=get(A)
    return M


def mul(A,B):
    C=[[0]*len(B[0]) for _ in A]
    for i,r in enumerate(A):
        for k,x in enumerate(r):
            if x:
                for j,y in enumerate(B[k]):C[i][j]+=x*y
    return C


def add(A,B):return [[a+b for a,b in zip(x,y)] for x,y in zip(A,B)]

def eye(n):return [[int(i==j) for j in range(n)] for i in range(n)]

def power(A,k):
    B=eye(len(A))
    while k:
        if k&1:B=mul(B,A)
        A=mul(A,A);k//=2
    return B


def kron(A,B):return [[A[i][j]*B[k][l] for j in range(len(A[0])) for l in range(len(B[0]))] for i in range(len(A)) for k in range(len(B))]

def sum_mat(Ms,n=6):
    A=[[0]*n for _ in range(n)]
    for M in Ms:A=add(A,M)
    return A


def answer(M):return M[0][0]+M[2][5]


def projective_count(n,p,caps):
    M=eye(6)
    for c in caps:M=mul(M,matrix(n,p,c))
    return answer(M)


def rank_line(n,p,f,family):
    if family=='parabolic':return comb(n+p-1,n)**f
    if family=='symplectic' and p==2:return (n+1)**f
    if family=='hermitian-even':return sum(comb(n+d-1,n-1)**2 for d in range(p))**f
    if family=='symplectic':
        return answer(power(sum_mat(matrix(n,p,2*d) for d in range(p)),f))
    if family=='elliptic':
        return answer(power(sum_mat(matrix(n,p,a+b) for a in range(p) for b in range(p)),f))
    if family=='hermitian-odd':
        G=[sum_mat(matrix(n,p,a+b) for b in range(p)) for a in range(p)]
        Z=power(sum_mat((kron(A,A) for A in G),36),f)
        return sum(Z[s*6+k][k*6+t] for s,t in ((0,0),(2,5)) for k in range(6))
    raise ValueError(family)


def comps(n,k):
    if n==1:yield (k,);return
    for a in range(k+1):
        for rest in comps(n-1,k-a):yield (a,)+rest


def weights(n,p,caps):
    W={(0,)*n}
    for t,c in enumerate(caps):
        W={tuple(x+p**t*y for x,y in zip(a,b)) for a in W for b in comps(n,c)}
    return W


def reduce_proj(a,q):
    s=list(a);last=max((i for i,x in enumerate(s) if x),default=0)
    for i in range(last):
        if s[i]:
            b=1+(s[i]-1)%(q-1);s[last]+=s[i]-b;s[i]=b
    return tuple(s)


def tests():
    checks=0
    for n in range(1,5):
        for p,f in ((2,1),(2,2),(2,3),(3,1),(3,2),(5,1)):
            for c in product(range(2*p-1),repeat=f):
                W=weights(n,p,c);q=p**f
                # Independent aggregate-carry membership criterion for all raw weights.
                m=sum(p**t*c[t] for t in range(f));C=[sum(p**s*c[s] for s in range(t+1)) for t in range(f)]
                pred={a for a in comps(n,m) if all(sum(x%p**(t+1) for x in a)<=C[t] for t in range(f))}
                assert W==pred,(n,p,c)
                R={reduce_proj(a,q) for a in W}
                assert len(R)==projective_count(n,p,c),(n,p,c,len(R),projective_count(n,p,c))
                checks+=1
    # Compare grouped transfer matrix evaluation with direct exponent sum.
    for n in (2,3,4):
        for p,f in ((2,1),(2,2),(3,1),(3,2),(5,1)):
            caps=list(product(range(p),repeat=f))
            for fam in ('symplectic','elliptic','hermitian-even','hermitian-odd','parabolic'):
                if fam=='symplectic':R=sum(projective_count(n,p,tuple((1 if p==2 else 2)*a for a in c)) for c in caps)
                elif fam=='parabolic':R=sum(projective_count(n,p,c) for c in caps)
                elif fam=='elliptic':R=sum(projective_count(n,p,tuple(a+b for a,b in zip(c,d))) for c in caps for d in caps)
                elif fam=='hermitian-even':R=sum(projective_count(n,p,c+c) for c in caps)
                else:R=sum(projective_count(n,p,tuple(a+b for a,b in zip(c+c,d+e))) for c in caps for d in caps for e in caps)
                assert R==rank_line(n,p,f,fam),(n,p,f,fam,R,rank_line(n,p,f,fam));checks+=1
    print('PASS',checks,'exact weight/transfer tests')
    for n in (2,3,4):
        for p,f in ((2,2),(3,1),(3,2),(5,1)):
            print(n,p,f,{fam:rank_line(n,p,f,fam) for fam in ('symplectic','parabolic','elliptic','hermitian-even','hermitian-odd')})


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--tests',action='store_true');ap.add_argument('--n',type=int,default=3);ap.add_argument('--p',type=int,default=3);ap.add_argument('--f',type=int,default=2);ap.add_argument('--family',default='symplectic');a=ap.parse_args()
    if a.tests:tests()
    else:print(rank_line(a.n,a.p,a.f,a.family))
