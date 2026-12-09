#!/usr/bin/env python3
"""Exact sufficient thresholds for the shell-amplification gonality theorem."""
from fractions import Fraction
from math import comb
from functools import lru_cache

@lru_cache(None)
def gauss(n,k,q):
    if n<0 or k<0 or k>n:
        return 0
    if q==1:
        return comb(n,k)
    a=b=1
    for i in range(k):
        a*=q**(n-i)-1
        b*=q**(k-i)-1
    assert a%b==0
    return a//b

def data(n,k,t,q):
    s=k-t
    N=gauss(n,k,q)
    l=gauss(n-t,s,q)
    b=gauss(k,t,q)
    M=q**(k*t)*gauss(n-t,k,q)
    if not M or q**t*l<=2:
        return None
    rho=1-Fraction(2*N,q**t*l*M)
    if rho<=0:
        return None
    A=Fraction(1)
    for j in range(t):
        c=gauss(j+1,1,q)*gauss(s+j+1,j+1,q)*gauss(n-k-j-1,s-1,q)
        if c<=1:
            return None
        A*=Fraction(c,c-1)
    return b*(Fraction(1,l)+A-1)/rho

def first(k,t,q,limit=10000):
    for n in range(k+t,limit):
        theta=data(n,k,t,q)
        if theta is not None and theta<1:
            return n,theta
    return None

if __name__=='__main__':
    expected={
        (5,3):(14,11,11), (6,4):(18,14,14),
        (7,4):(16,15,15), (7,5):(23,17,17),
        (8,5):(19,17,17), (8,6):(28,20,20),
        (9,7):(33,23,23), (10,8):(39,26,26)
    }
    for (k,t),ns in expected.items():
        vals=[]
        for q,n0 in zip((1,2,3),ns):
            n,theta=first(k,t,q)
            assert n==n0 and theta<1
            prev=data(n-1,k,t,q)
            assert prev is None or prev>=1
            assert data(n+1,k,t,q)<theta
            vals.append((n,float(theta)))
        print(k,t,vals)
