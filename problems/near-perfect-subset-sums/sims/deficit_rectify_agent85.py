#!/usr/bin/env python3
"""Exact diagnostics for residue windows and the mixed-relation exponential polynomial."""
from fractions import Fraction
from math import comb, prod
from random import Random

def fall(x,k): return prod(x-i for i in range(k))

def moment_test():
    n=0
    for c in range(2,41):
        for b in range(c):
            W=(-1)**b*comb(c-1,b)
            for h in range(1,min(c,10)):
                x=Fraction(sum((-1)**l*comb(c,l)*fall(l,h) for l in range(b+1)),W)
                assert x==Fraction(c*fall(b,h),c-h)
                n+=1
    print('signed falling moments:',n)

def windows():
    n=0;good=0
    for p in (37,53,101):
        for j in range(1,11):
            for d in range(2,13):
                if p<=j+2*d:continue
                for s in range(j+1,p):
                    for a in range(j+d+1):
                        b=j+d-a
                        ok=all(any((s+h-v)%p==0 for h in range(1,d)) for v in (a,b))
                        if ok:
                            assert d>=j+4
                            assert 2*(s+1)<=j+d or j+d<=2*(s+d-1-p)
                            good+=1
                        n+=1
    print('residue checks:',n,'permitted pairs:',good)

def rank(A,p):
    A=[row[:] for row in A];n=len(A);r=0
    for j in range(len(A[0])):
        k=next((k for k in range(r,n) if A[k][j]%p),None)
        if k is None:continue
        A[r],A[k]=A[k],A[r];v=pow(A[r][j],-1,p)
        A[r]=[x*v%p for x in A[r]]
        for k in range(r+1,n):
            v=A[k][j];A[k]=[(x-v*y)%p for x,y in zip(A[k],A[r])]
        r+=1
    return r

def compositions(d):
    if d==0:yield ()
    else:
        for k in range(1,d+1):
            for rest in compositions(d-k):yield (k,)+rest

def exponential():
    rng=Random(8513);n=0
    for p in (101,1009):
        for d in range(1,10):
            for mult in compositions(d):
                a=rng.sample(range(1,p),len(mult))
                A=[[pow(x,l,p)*pow(l,h,p)%p for x,k in zip(a,mult) for h in range(k)] for l in range(d)]
                assert rank(A,p)==d,(p,mult,a)
                n+=1
    print('confluent exponential ranks:',n)

if __name__=='__main__':
    moment_test();windows();exponential()
