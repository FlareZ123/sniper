#!/usr/bin/env python3
"""Exact diagnostic for Agent 43's two-layer outside-subgroup obstruction.
The theorem is analytic; these bounded tests are not the proof.
"""
from math import gcd, isqrt
from itertools import product

def prime(n):
    return n >= 2 and all(n%d for d in range(2,isqrt(n)+1))

def triangle(p,m,t):
    out=[0]*p
    for i in range(1,m+1):
        if i%p==0: continue
        ii=pow(i,-1,p)
        for j in range(m-i+1):
            out[(t-j)*ii%p]+=1
    return out

def periodized(p,m,t):
    L,r=divmod(m,p)
    P=triangle(p,r,t)
    V=triangle(p,p-2-r,p-1-t)
    return [(p-1)*L*(L+1)//2+(L+1)*a-L*b for a,b in zip(P,V)]

def delta(p,e):
    k=3*p-1
    a=sum(3*p-i for i in range(1,k+1) if i%e==1)
    b=sum(3*p-i for i in range(1,k+1) if i%e==e-1)
    x=sum(3*p-i for i in range(1,k+1) if i%p and i%e==1)
    y=sum(3*p-i for i in range(1,k+1) if i%p and i%e==e-1)
    return a-b,x-y

def delta_formula(p,e):
    # Formula for exceptional residues; otherwise no omitted row hits either side.
    if p%e==1:
        h=(p-1)//e
        return 3*h*(e-2)+2,h*(e-6)
    if p%e==e-1:
        h=(p+1)//e
        d=3*h*(e-2)-2
        return d,d+2*p
    if 2*p%e==1:
        h=(p-(e+1)//2)//e
        d=(3*h+1)*(e-2)+(e+1)//2
        return d,h*(2*e-6)+e-2
    if 2*p%e==e-1:
        h=(p-(e-1)//2)//e
        d=(3*h+1)*(e-2)+(e-5)//2
        return d,d+p
    return None

def check_triangle():
    cases=rigid=0
    for p in (5,7,11,13,17,19,23,29,31):
        vec={(m,t):triangle(p,m,t) for m in range(3*p+1) for t in range(p)}
        for (m,t),v in vec.items():
            assert v==periodized(p,m,t),(p,m,t)
            cases+=1
        for r in range(1,p+1):
            for T in range(p):
                for K in range(3,14):
                    F=[a-K*b for a,b in zip(vec[p+r,T],vec[r,T])]
                    assert (len(set(F))==1)==(r==p-1 and T==(p-1)//2),(p,r,T,K,F)
                    rigid+=1
    print('periodization profiles:',cases,'two-layer zero-baseline profiles:',rigid)

def check_delta():
    cases=exceptional=0
    for p in range(5,400):
        if not prime(p): continue
        for e in range(5,3*p+25,2):
            if gcd(e,3*p)!=1: continue
            d,dp=delta(p,e)
            assert 0<d<3*p,(p,e,d)
            assert 0<abs(dp)<5*p and dp%(3*p)!=0,(p,e,d,dp)
            f=delta_formula(p,e)
            if f is not None:
                assert f==(d,dp),(p,e,f,d,dp)
                exceptional+=1
            cases+=1
    print('opposite-coset profiles:',cases,'exceptional formula profiles:',exceptional)

def check_rows():
    cases=0
    for p in (5,7,11,13,17,19,23):
        for e in range(5,3*p+5,2):
            if gcd(e,3*p)!=1: continue
            # D1 divides a power of e, m=1 or 3. Check every row on a
            # primitive coset of C_(e*D), with b=e, t=1.
            for D in (3,e,e*e,3*e):
                n=e*D
                for i in range(1,3*p):
                    if i%p==0 or gcd(i,e)!=1: continue
                    g=gcd(i,D)
                    assert g in (1,3)
                    assert (3*p-i)%g==0
                    # For j over a row, solvability of i*(a+e*x)+j*e=1
                    # is exactly j == (1-i*a)/e mod g; g solutions.
                    a=pow(i,-1,e)
                    j0=(1-i*a)//e
                    actual=sum(g for j in range(3*p-i) if (j-j0)%g==0)
                    assert actual==3*p-i
                    cases+=1
    print('exact row mass profiles:',cases)

if __name__=='__main__':
    check_triangle()
    check_delta()
    check_rows()
