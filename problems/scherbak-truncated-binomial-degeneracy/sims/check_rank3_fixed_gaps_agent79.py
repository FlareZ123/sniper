#!/usr/bin/env python3
"""Exact limiting-root domain certificates for 2<=L,M<=13."""
from math import comb, gcd
from fractions import Fraction as F
from collections import Counter
from functools import reduce

def choose(n,k):
    return comb(n,k) if 0<=k<=n else 0

def hurwitz(desc):
    """Positive first column of the strict Routh array."""
    n=len(desc)-1
    m=(n+2)//2
    r0=([F(x) for x in desc[::2]]+[F(0)]*m)[:m]
    r1=([F(x) for x in desc[1::2]]+[F(0)]*m)[:m]
    if r0[0]<=0 or r1[0]<=0:
        return False
    for _ in range(n-1):
        r2=[r0[j+1]-r0[0]*r1[j+1]/r1[0] for j in range(m-1)]+[F(0)]
        if r2[0]<=0:
            return False
        r0,r1=r1,r2
    return True

def coeff(L,M):
    c=[M*(j+1)-(L+M)*max(0,j-L+1) for j in range(L+M-1)]
    conv=[0]*(L+M+1)
    for i,x in enumerate(c):
        for j,y in enumerate([1,-2,1]):
            conv[i+j]+=x*y
    target=[0]*(L+M+1)
    target[0]=M;target[L]=-(L+M);target[L+M]=L
    assert conv==target
    return c

def shifted(L,M):
    c=coeff(L,M)
    sc=[L*choose(L+M,j+2)-(L+M)*choose(L,j+2) for j in range(L+M-1)]
    assert sc==[sum(c[i]*choose(i,j) for i in range(j,len(c))) for j in range(len(c))]
    return sc

def schur(desc,num,den):
    n=len(desc)-1
    p=[c*num**(n-i)*den**i for i,c in enumerate(desc)]
    while len(p)>1:
        a,b=p[0],p[-1]
        if a<=abs(b):
            return False
        p=[a*p[i]-b*p[-1-i] for i in range(len(p)-1)]
        g=reduce(gcd,p)
        p=[c//g for c in p]
    return p[0]>0

def cert(L,M):
    c=coeff(L,M);sc=shifted(L,M)
    if L%M==0 or M==2:
        return 'multiple/last2'
    if hurwitz(sc[::-1]) and ((L+2*M)**2<=2**M*L**2 or schur(c[::-1],7,5)):
        return 'disk+shift'
    if hurwitz(c[::-1]) and ((L+2*M)<2**M*L or schur(c[::-1],19,10)):
        return 'left+disk'
    if (L,M)==(2,4):
        assert c==[4,8,6,4,2] # 2*(w+1)^2*(w^2+2)
        return 'explicit'
    return None

counts=Counter(cert(L,M) for L in range(2,14) for M in range(2,14))
assert counts==Counter({'disk+shift':112,'multiple/last2':30,'left+disk':1,'explicit':1})
print("PASS: 144 fixed gap patterns, exact domain certificates",dict(counts))
