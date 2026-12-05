#!/usr/bin/env python3
"""Finite arithmetic diagnostics for inverse-order small-power theorem.
Analytic proof supplies all-order completeness; these checks are not a proof.
"""
from fractions import Fraction as F
from math import factorial, prod
from functools import lru_cache

@lru_cache(None)
def partitions(n, cap=None):
    if n==0: return ((),)
    cap=min(n, n if cap is None else cap)
    return tuple((j,)+tail for j in range(1,cap+1) for tail in partitions(n-j,j))

def configs(r,h):
    d0=r*r//4
    out=set()
    for a in range(1,r+1):
        b=r-a
        T=tuple(range(-b,a))
        D=d0+h-sum(map(abs,T))
        if D<0: continue
        for i in range(D+1):
            for L in partitions(i):
                if len(L)>b: continue
                for R in partitions(D-i):
                    if len(R)>a: continue
                    neg=tuple(-b+j-(L[j] if j<len(L) else 0) for j in range(b))
                    pos=tuple(j+(R[a-1-j] if a-1-j<len(R) else 0) for j in range(a))
                    S=neg+pos
                    out.add(S)
                    if b==0: out.add(tuple(-u for u in S[::-1]))
    return out

def weight(r,S):
    m=r//2
    T=tuple(range(-m,r-m))
    return F(prod((S[j]-S[i])**2 for i in range(r) for j in range(i+1,r))*prod(factorial(abs(t)) for t in T), prod(factorial(i)**2 for i in range(r))*prod(factorial(abs(s)) for s in S))

def run():
    ncases=npairs=0
    for r in list(range(4,21))+[24,32,40,48,64]:
        for h in range(1,7 if r<=24 else 5):
            C=configs(r,h)
            assert len(C)<=4*8**h
            weights={S:weight(r,S) for S in C}
            assert all(w <= (16*r)**h for w in weights.values())
            assert sum(weights.values())<=4*(128*r)**h
            for S,w in weights.items():
                assert len(set(S))==r and sum(map(abs,S))==r*r//4+h
                if r%2==0 and h<=r//8:
                    assert 0 in S
                    a=sum(s>=0 for s in S); b=r-a;k=a-b-1
                    T=tuple(range(-b,a)); D=sum(abs(x-y) for x,y in zip(S,T))
                    U=tuple(s-k for s in S)
                    assert U in C and sum(U)==sum(S)-k*r
                    aa=sum(s>=0 for s in U);bb=r-aa
                    assert aa-bb-1==-k
                    assert D<=h and abs(sum(S)-k*(r//2))<=h
                    v=weights[U]
                    assert abs(w-v)/(w+v)<=F(abs(k)*D,r//2)
                    npairs+=1
                ncases+=1
            if r%2==0 and h==1:
                m=r//2
                A=tuple(range(-m+1,m))+(m+1,)
                B=tuple(s-1 for s in A)
                assert len(C)==4 and weight(r,A)==F(r*r,m+1) and weight(r,B)==F(r*r,m)
    kappa=F(1,10**8); z=128*kappa
    assert z<F(1,100)
    assert 1560*128**2*kappa+64*128*kappa*kappa<1
    assert 48*z*z+48*kappa*kappa*z<1
    print(f'PASS {ncases} Fourier sets, {npairs} translated-pair checks, exact constants')
if __name__=='__main__': run()
