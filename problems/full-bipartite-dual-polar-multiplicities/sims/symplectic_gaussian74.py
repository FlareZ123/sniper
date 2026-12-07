#!/usr/bin/env python3
"""Closed odd-symplectic prime table from truncated modular Gaussians.

--tests compares the complete table with the prior independent exterior
coefficient elimination, then checks Gaussian covariance/integral identities.
"""
from itertools import product
from math import factorial
from random import Random
import argparse
from line_rank74 import bounded


def prime_table(n,p):
    assert p%2
    d=bounded(n,p);h=p-1
    return [[sum(d[k] for k in range((n-j)*h,i*h+1,2)) for j in range(n+1)] for i in range(n+1)]


def jordan(n,p,f):
    from symplectic_prime74 import correction_rank
    C=correction_rank(n,prime_table(n,p),f)
    return n-1+C,C-2


# Direct prime-field truncated-polynomial arithmetic. Tuple exponents, mod p.
def add(A,B,p):
    C=A.copy()
    for a,b in B.items():
        c=(C.get(a,0)+b)%p
        if c:C[a]=c
        elif a in C:del C[a]
    return C


def scale(A,c,p):return {a:b*c%p for a,b in A.items() if b*c%p}


def mul(A,B,p):
    C={}
    for a,c in A.items():
        for b,d in B.items():
            v=tuple(x+y for x,y in zip(a,b))
            if max(v)>=p:continue
            z=(C.get(v,0)+c*d)%p
            if z:C[v]=z
            elif v in C:del C[v]
    return C


def one(n):return {(0,)*n:1}


def variable(n,i):return {tuple(int(j==i) for j in range(n)):1}


def power(A,k,n,p):
    C=one(n)
    while k:
        if k&1:C=mul(C,A,p)
        k//=2
        if k:A=mul(A,A,p)
    return C


def exp(A,n,p):
    C=one(n);T=C
    for k in range(1,p):
        T=scale(mul(T,A,p),pow(k,-1,p),p)
        if not T:break
        C=add(C,T,p)
    return C


def gaussian(B,p):
    n=len(B);E=one(n)
    for i in range(n):
        for j in range(i,n):
            c=B[i][j]*(1 if i==j else 2)%p
            if c:
                z=tuple(int(k==i)+int(k==j) for k in range(n))
                E=mul(E,exp({z:c},n,p),p)
    return E


def substitute(A,g,p):
    n=len(g);V=[]
    for row in g:
        L={}
        for i,c in enumerate(row):L=add(L,scale(variable(n,i),c,p),p)
        V.append(L)
    C={}
    for a,c in A.items():
        T=scale(one(n),c,p)
        for i,e in enumerate(a):
            if e:T=mul(T,power(V[i],e,n,p),p)
        C=add(C,T,p)
    return C


def determinant(B,p):
    A=[list(row) for row in B];n=len(A);d=1
    for i in range(n):
        j=next((j for j in range(i,n) if A[j][i]%p),None)
        if j is None:return 0
        if j!=i:A[j],A[i]=A[i],A[j];d=-d
        a=A[i][i]%p;d=d*a%p
        for j in range(i+1,n):
            b=A[j][i]*pow(a,-1,p)%p
            A[j]=[(x-b*y)%p for x,y in zip(A[j],A[i])]
    return d%p


def mm(A,B,p):return [[sum(x*y for x,y in zip(row,col))%p for col in zip(*B)] for row in A]


def sym(n,p,rng):
    B=[[0]*n for _ in range(n)]
    for i in range(n):
        for j in range(i,n):B[i][j]=B[j][i]=rng.randrange(p)
    return B


def tests():
    from symplectic_prime74 import table
    N=0
    for p,nmax in ((3,7),(5,4),(7,3),(11,2)):
        for n in range(2,nmax+1):
            R=prime_table(n,p)
            assert R==table(n,p),(n,p,R)
            assert R[n][n]==(p**n+1)//2
            N+=1
    rng=Random(7403);G=0
    for p,n in ((3,1),(3,2),(3,3),(3,4),(5,2),(5,3),(7,2),(7,3)):
        h=(p-1)//2
        for _ in range(18):
            B=sym(n,p,rng);C=sym(n,p,rng);P=gaussian(B,p);Q=gaussian(C,p)
            assert mul(P,Q,p)==gaussian([[ (a+b)%p for a,b in zip(u,v)] for u,v in zip(B,C)],p)
            expected=pow(determinant(B,p),h,p)*pow(factorial(h),-n,p)%p
            assert P.get((p-1,)*n,0)==expected
            g=[[rng.randrange(p) for _ in range(n)] for _ in range(n)]
            # Covariance holds even for singular g, by the differential proof.
            assert substitute(P,g,p)==gaussian(mm(mm(list(zip(*g)),B,p),g,p),p)
            G+=1
        print('Gaussian identities',p,n,'PASS',flush=True)
    print('PASS',N,'independent full prime tables and',G,'Gaussian multiplication/integral/covariance triples')


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--tests',action='store_true');ap.add_argument('--n',type=int,default=5);ap.add_argument('--p',type=int,default=3);ap.add_argument('--f',type=int,default=1);a=ap.parse_args()
    if a.tests:tests()
    else:print(prime_table(a.n,a.p));print('rank A^D, number of size D+1 blocks:',jordan(a.n,a.p,a.f))
