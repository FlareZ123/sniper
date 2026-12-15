#!/usr/bin/env python3
"""Exact arithmetic gates for A127 stratified/binary lift theorem."""
from math import comb, gcd, lcm, prod
from functools import reduce
from random import Random

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y: c[i+j]+=x*y
    return c

def sd(d): return [comb(d,j+1) for j in range(d)]
def geom(d): return [1]*d
def diff(d): return [-1]+[0]*(d-1)+[1]
def content(h,s): return reduce(gcd,h[:s+1],0)
def hpoly(ds):
    h=[2,1]
    for d in ds: h=mul(h,sd(d))
    return h
def profile(ds,d=1):
    p=[1]
    for j in ds: p=mul(p,diff(j))
    return mul(p,geom(d))
def f(n,k,a):
    return comb(n-1,k)-comb(a,k)-comb(n-a,k)
def weight(ds,d,n,k,a):
    return (-1)**(len(ds)+1)*sum(c*f(n,k,a+j) for j,c in enumerate(profile(ds,d)) if c)
def prime_divs(d):
    p=2
    while d>1:
        if d%p==0:
            yield p
            d//=p
        else: p+=1

rng=Random(1271512)
counts=dict(prefix=0, extension=0, deletion=0, binary=0, scaled=0, root_constraint=0)
for k in range(8,41,2):
    for trial in range(16):
        D=rng.randrange(2,k//4+1)
        ds=[rng.randrange(1,D+1) for _ in range(k)]
        for r in range(2,k):
            s=k-r
            h=hpoly(ds[:r+1])
            M=content(h,s-1); m=content(h,s)
            assert M%m==0 and lcm(*range(1,D+1))*s%(M//m)==0
            counts['extension']+=1
            q=M//m
            if q>1:
                assert (r+1)*D>k-1
                counts['root_constraint']+=1
            d=ds[r]
            for p in list(prime_divs(d)):
                hnew=hpoly(ds[:r]+[d//p])
                mnew=content(hnew,s)
                assert m%mnew==0
                ratio=m//mnew
                assert ratio<=D**2*(k+2)**2
                while ratio%p==0: ratio//=p
                assert ratio==1
                counts['deletion']+=1
                d//=p; m=mnew
            assert m==content(hpoly(ds[:r]),s)
            # Direct polynomial evaluation on a bounded representative slice.
            if k<=18 and trial<5:
                n=10**8
                d=ds[r]; m=content(h,s)
                ws=[weight(ds[:r],d,n,k,a) for a in range(1,s+2)]
                assert reduce(gcd,ws,0)==m
                assert all((w-ws[0])%M==0 for w in ws)
                assert gcd(M,ws[0])==m
                counts['prefix']+=1
                if 1<q<=8192:
                    scaled=ds[:r].copy()
                    residues={0}
                    for j in range((q-1).bit_length()):
                        w=weight(scaled,d,n,k,1)
                        assert w>0 and (w-(1<<j)*ws[0])%M==0
                        residues|={(a+w)%M for a in residues}
                        scaled[j%r]*=2
                        counts['scaled']+=1
                    assert residues==set(range(0,M,m))
                    counts['binary']+=1
assert all(counts.values()),counts
print(counts)

# The explicit p-local Bezout identity is checked by exact division in X.
def derivative(f): return [i*f[i] for i in range(1,len(f))]
def rem(a,b):
    a=a[:]
    while len(a)>=len(b):
        c=a[-1]; shift=len(a)-len(b)
        for j,y in enumerate(b): a[shift+j]-=c*y
        while a and a[-1]==0: a.pop()
    return a
bezout=0
for p in (2,3,5,7,11):
    for A in range(1,5):
        if p**A>3000: break
        Q=geom(p**A)
        # X(X-1)Q' - p^A; Q vanishes mod every F_a.
        expr=mul([0,-1,1],derivative(Q))
        expr[0]-=p**A
        for a in range(1,A+1):
            step=p**(a-1)
            F=[int(i%step==0) for i in range((p-1)*step+1)]
            assert rem(expr,F)==[]
            bezout+=1
print('prime-local Bezout identities:',bezout)
