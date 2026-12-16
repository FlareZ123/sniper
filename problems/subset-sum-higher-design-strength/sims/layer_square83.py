#!/usr/bin/env python3
"""Exact prime-square contrasts; exhaustive finite tail and independent DP.
No external data. Python integers/Fraction; NumPy object arrays for DP.
"""
from fractions import Fraction as F
from math import comb, isqrt
import numpy as np

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def closed(p,k):
    a,r=divmod(k,p); b,w=divmod(k//2,p)
    Q=(2*p-1)*r*(r+1)-2*(p-1)*a*(r+1)+p*a*(a-p)
    K=(p*a*(p-a)-2*a*(r+1)+r*(r+1))//2
    T=F(K,p)-F((-1)**a*C(2*p-1,a)*Q,2*p*(2*p-1))
    R=F((w-b)*(1-(-1)**b*C(p-1,b)),p)
    assert T.denominator==R.denominator==1
    return int(T),int(R)

def convolution(p,k):
    a,r=divmod(k,p);b,w=divmod(k//2,p)
    H=p*a*(a-1)//2+a*(r+1)
    G=lambda c:(p-1)*p*c*c//2+(p-1)*(r+1)*c+r*(r+1)//2
    T=-H+F(sum((-1)**(l+1)*C(2*p,l)*G(a-l) for l in range(1,a+1)),p)
    R=-b+F(sum((-1)**(l+1)*C(p,l)*((p-1)*(b-l)+w) for l in range(1,b+1)),p)
    return T,R

def expected(p,k,s):
    return k<p or k==p+1 or k==p*p-1 or (p,k,s)==(11,26,0)

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def literal_dp(p):
    m=p*p; jmax=(m-1)//2
    # Full multiset (two labeled layers over every nonzero residue) and single copy.
    D=np.zeros((m,m),dtype=object);D[0,0]=1
    E=np.zeros((jmax+1,m),dtype=object);E[0,0]=1
    for u in range(1,m):
        E[1:]+=np.roll(E[:-1],u,axis=1)
        D[1:]+=np.roll(D[:-1],u,axis=1)
        D[1:]+=np.roll(D[:-1],u,axis=1)
    U=np.array([p,1]); shift=(np.arange(m)[None,:]-U[:,None])%m
    rows=np.arange(2)[:,None]
    P=np.zeros((2,m),dtype=object);Q=np.zeros_like(P)
    checks=0
    for k in range(1,m):
        P=D[k-1,shift]-P[rows,shift]
        if k%2:continue
        j=k//2
        Q=E[j-1,shift]-Q[rows,shift]
        T,R=closed(p,k)
        assert P[0,0]-P[1,0]==T,(p,k,'T')
        assert (-1)**j*(Q[0,0]-Q[1,0])==R,(p,k,'R')
        for s in (0,1):
            X=P+(-1)**(s+j)*Q[:,(np.arange(m)*pow(2,-1,m))%m]
            assert (X[0,0]==X[1,0] and X[0,0]>0)==expected(p,k,s)
            if p==11 and k==26 and s==0:print('exception 2r=',X[0,0],flush=True)
            checks+=1
    return checks

if __name__=='__main__':
    n=0; specials=[]
    for p in range(3,101,2):
        if not prime(p):continue
        for k in range(2,p*p,2):
            a,r=divmod(k,p);T,R=closed(p,k)
            assert (T,R)==convolution(p,k),(p,k,'convolution')
            for s in (0,1):
                good=T+(-1)**s*R==0
                assert good==expected(p,k,s),(p,k,s,T,R)
                n+=1
                if good and p<=k and k not in (p+1,p*p-1):specials.append((p,k,s,T,R))
    assert specials==[(11,26,0,-1,1)]
    print('finite tail PASS:',n,'(p,k,s) profiles; exceptional',specials,flush=True)
    # Independently reconstruct both contrasts by literal subset DP at small primes.
    print('literal DP PASS:',sum(literal_dp(p) for p in (3,5,7,11,13)),'(p,k,s) profiles',flush=True)
