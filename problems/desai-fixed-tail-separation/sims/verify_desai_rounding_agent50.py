#!/usr/bin/env python3
"""Independent exact beta-coefficient verification of A48 mass estimator M<40."""
from math import factorial
from fractions import Fraction

N=39
fact=[factorial(k) for k in range(N+5)]

def lists(n,lo=2):
    if n==0:
        yield ()
    if n>=lo:
        yield (n,)
        for l in range(lo,n//2+1):
            for tail in lists(n-l,l):
                yield (l,)+tail

def moments(a):
    p=[1];e=0
    for l in a:
        s=1 if l&1 else -1;e^=(s==-1)
        p=p+[0]*l
        for i in range(len(p)-1,l-1,-1):p[i]+=s*p[i-l]
    if e:
        p.append(0)
        for i in range(len(p)-1,0,-1):p[i]-=p[i-1]
    m=sum(a)+e
    assert p==p[::-1] and len(p)==m+1
    a0=sum(c*fact[h]*fact[m-h] for h,c in enumerate(p))
    a1=4*sum(c*fact[h+1]*fact[m-h+1] for h,c in enumerate(p))
    i0=Fraction(a0,fact[m+1]);i1=Fraction(a1,fact[m+3])
    return i0,i1,e

# Independent unrestricted-parts generating counts (not list recursion).
counts=[0]*(N+1);counts[0]=1
for l in range(2,N+1):
    for m in range(l,N+1):counts[m]+=counts[m-l]
num=0;lo=None;hi=None
for m in range(N+1):
    c=0
    for a in lists(m):
        i0,i1,e=moments(a)
        assert i0>0 and i1>0
        h=1/i0-i0/i1+Fraction(1,2)
        err=h-Fraction(m+2*e,4)
        assert -Fraction(1,8)<=err<Fraction(1,8),(a,err)
        assert (4*h+Fraction(1,2))//1-2*e==m
        if lo is None or err<lo[0]:lo=(err,a)
        if hi is None or err>hi[0]:hi=(err,a)
        c+=1
    assert c==counts[m],(m,c,counts[m]);num+=c
print('PASS',num,'exact beta-coefficient profiles; DP count agrees at every mass; extrema:',lo,hi)
