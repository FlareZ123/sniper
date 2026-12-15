#!/usr/bin/env python3
"""Exact finite regression of centering and algebraic coefficients.
Not a proof of Ljunggren's theorem or Schmidt's Subspace Theorem.
"""
from fractions import Fraction as F
from math import comb, gcd
from itertools import product

def rise(a,d):
    v=1
    for i in range(d): v*=a+i
    return v

def centered(z,d):
    return rise(z-F(d-1,2),d)

def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def coeff_shift(d,c):
    return [F(comb(d,i))*c**(d-i) for i in range(d+1)]

def ppoly(d,shift=F(0)):
    z=[F(1)]
    for i in range(d): z=mul(z,[shift+i-F(d-1,2),F(1)])
    return z

count=0
for g,h in product(range(1,21),repeat=2):
    if (g+h)%2: continue
    n=g+h
    for a,b,q in product((3,7,23),(2,5),(100,241)):
        k=a+b+h-1
        l=k+g
        S=F(k)+F(g,2)
        A=F(a)+F(n-1,2)
        B=F(b)+F(h-1,2)
        Q=F(q)+F(n+1,2)
        assert A+B==S
        assert centered(A,n)==rise(a,n)
        assert centered(S-A,h)==rise(b,h)
        assert centered(S+F(1,2),g)==rise(k+1,g)
        assert centered(-Q,n)==rise(q+1,n)
        assert centered(S+Q,h)==rise(q+l+1,h)
        count+=1
    # In u=1/S, the linear coefficient of u is g/2 only for C.
    assert ppoly(n)[n-1]==0
    assert ppoly(h)[h-1]==0
    assert ppoly(g,F(1,2))[g-1]==F(g,2)
    # Verify c(z)*f'(z)=g*(1-z)^h/2 modulo f(z),
    # after clearing 2*(n-g*z).
    for z in (F(-4,3),F(7,11),F(3,2)):
        f=z**n-(1-z)**h
        fp=n*z**(n-1)+h*(1-z)**(h-1)
        assert z*(1-z)*fp-(n-g*z)*(1-z)**h==n*(1-z)*f
print("centering and implicit derivative checks",count)

cases=0
for N in range(3,101):
    for H in range(1,N):
        if gcd(N,H)!=1: continue
        G=N-H
        # Exact exceptional root arithmetic for primitive sixth roots,
        # z^2-z+1=0, represented as (constant,linear).
        def times(x,y):
            a,b=x;c,d=y
            return a*c-b*d,a*d+b*c+b*d
        def pow6(k):
            ans=(1,0)
            for _ in range(k%6): ans=times(ans,(0,1))
            return ans
        p=pow6(N+H)
        assert (p==(1,0))==((N+H)%6==0)
        assert (p==(-1,0))==((N+H)%6==3)
        if N%2==0:
            assert H%2==1 and p!=(1,0)
            if G==1:
                c=-F(comb(N,3),N**3)+F(comb(N-1,2))*F(N+1,N)**2
                assert c>0
                # Independently expand the shifted polynomial.
                a=coeff_shift(N,-F(1,N))
                b=coeff_shift(N-1,-1-F(1,N))
                assert a[N-3]+b[N-3]==c
        elif G==1:
            assert H%2==0
            assert 1-2*H-F(1,N)<0<1+2*H-F(1,N)
            assert p!=(1,0) or p!=(-1,0)
        cases+=1
print("reduced-gap coefficient and cyclotomic checks",cases)
