#!/usr/bin/env python3
"""Exact finite diagnostics for the occupancy/edge theorem (Agent 36).
The proof is analytic; these tests are not a completeness certificate.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial, prod

def eulerian(N):
    A = [[1]]
    for m in range(1, N+1):
        a = [0]*m
        for i,v in enumerate(A[-1]):
            a[i] += (i+1)*v
            if i+1 < m:
                a[i+1] += (m-1-i)*v
        A.append(a)
    return A

def polynomials(k, N, A):
    # Cycle containing the largest label, independent of occupancy formula.
    E = [[1]] + [[] for _ in range(k-1)]
    for n in range(k, N+1):
        out = [0]*n
        for m in range(k,n+1):
            c = comb(n-1,m-1)
            for i,a in enumerate(A[m-1],1):
                for j,b in enumerate(E[n-m]):
                    out[i+j] += c*a*b
        E.append(out)
    return E

@lru_cache(None)
def parts(r, lo=1):
    if r == 0:
        return ((),)
    return tuple((s,)+p for s in range(lo,r+1)
                 for p in parts(r-s,s))

@lru_cache(None)
def occupancy(n,k,p):
    # Numerator for multinomial probability, denominator sum(p)^n.
    d = [1]+[0]*n
    for s in p:
        powers = [s**m for m in range(n+1)]
        d = [sum(comb(t,m)*powers[m]*d[t-m]
                 for m in range(k,t+1)) for t in range(n+1)]
    return F(d[n],sum(p)**n)

@lru_cache(None)
def S(n,k,r):
    return sum((occupancy(n,k,p) /
                (prod(p)*prod(factorial(c) for c in Counter(p).values()))
                for p in parts(r)),F(0))

def grid(n,k,r):
    return F(comb(n,k-1),r**(n+1))*sum(
        s**(k-1)*(r-s)**(n-k+1) for s in range(1,r))

def eval_sign(a,z):
    # Exact Horner evaluation as an integer over the denominator^degree.
    p,q=z.numerator,z.denominator
    v=0; power=1
    for c in reversed(a):
        v=v*p+c*power
        power*=q
    return (v>0)-(v<0)

def main():
    A=eulerian(128)
    wr=0; checks=0; brackets=0
    for m in range(2,51):
        for r in range(1,21):
            a=A[m-1][r-1] if r-1<len(A[m-1]) else 0
            assert 0<=r**(m-1)-a<=m*(r-1)**(m-1)
            wr+=1
    for k in range(2,25):
        E=polynomials(k,25,A)
        for n in range(k,25):
            for r in range(1,min(6,n-1)+1):
                v=F(E[n][r],r**n)
                s=S(n,k,r)
                assert F(1,r)<=s<=1
                assert 0<=s-v<=2*n*r*F(r-1,r)**n
                assert 0<=S(n+1,k,r)-s<=grid(n,k,r)
                checks+=1
    for k in (2,3,4,8,32,64,65,128):
        E=polynomials(k,128,A)[128]
        for j in (1,2,3):
            rho=F(E[j],E[j+1])
            assert eval_sign(E,-F(99,100)*rho)==(-1)**j
            assert eval_sign(E,-F(101,100)*rho)==(-1)**(j+1)
            brackets+=1
    print(f"Worpitzky={wr}, occupancy/coupling={checks}, exact root brackets={brackets}")
if __name__=="__main__":
    main()
