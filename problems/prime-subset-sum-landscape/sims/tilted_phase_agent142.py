#!/usr/bin/env python3
"""Exact algebra diagnostics for the tilted Fourier phase theorem."""
from fractions import Fraction as F
from itertools import product
from math import comb
from random import Random


def bareiss(a):
    a = [list(map(F,row)) for row in a]
    n = len(a)
    sign, prev = 1,F(1)
    for k in range(n-1):
        if not a[k][k]:
            idx = next((i for i in range(k+1,n) if a[i][k]),None)
            if idx is None:
                return F(0)
            a[k],a[idx]=a[idx],a[k]
            sign=-sign
        pivot=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                a[i][j]=(a[i][j]*pivot-a[i][k]*a[k][j])/prev
        for i in range(k+1,n):
            a[i][k]=0
        prev=pivot
    return sign*a[-1][-1]


def pair_checks():
    vals=[F(i,13) for i in range(-13,14)]
    c=0
    for x,y in product(vals, repeat=2):
        if x>=y:
            continue
        quotient=(y**3-x**3)/(y-x)
        assert quotient==x*x+x*y+y*y
        assert 0<=quotient<=F(3,2)*(x*x+y*y)
        c+=1
    for r in range(1,101):
        assert r+2*comb(r,2)==r*r
        assert 3+3*(r-1)==3*r
    assert 12*4**3==768
    assert 768*8**2==49152
    assert F(49152,256**2)==F(3,4)
    return c


def phase_checks():
    c=0
    for ui,wi in product(range(-25,26),range(-25,26)):
        u,w=F(ui,50),F(wi,50)
        # d/dv atan(u tan v) - u, expressed in w=tan v.
        d=u*(1+w*w)/(1+u*u*w*w)-u
        assert d==u*(1-u*u)*w*w/(1+u*u*w*w)
        assert abs(d)<=abs(u)*w*w
        # The two pieces of the normalized one-particle second derivative
        # of -log rho in the variables u,w.
        b=1-u*u
        sine2=w*w/(1+w*w)
        cosine2=1/(1+w*w)
        denominator=1-b*sine2
        second=b*(cosine2-sine2)/denominator+2*b*b*sine2*cosine2/denominator**2
        assert second>=F(1,4)
        c+=1
    return c


def coeffs(weights):
    R=[1]
    for w in weights:
        out=[0]*(len(R)+w)
        for k,a in enumerate(R):
            out[k]+=a
            out[k+w]+=a
        R=out
    return R


def tilt_checks():
    rng=Random(142)
    count=0
    for _ in range(40):
        A=sorted(rng.sample(range(1,15),rng.randrange(2,7)))
        R=coeffs(A)
        q=F(rng.randrange(1,5),rng.randrange(1,5))
        C=sum(F(a)*q**k for k,a in enumerate(R))
        assert C==product_den(A,q)
        def val(k):
            return R[k] if 0<=k<len(R) else 0
        for m in range(0,len(R),max(1,len(R)//6)):
            for r in range(1,5):
                M=[[val(m+i-j) for j in range(r)] for i in range(r)]
                P=[[F(val(m+i-j))*q**(m+i-j)/C for j in range(r)] for i in range(r)]
                assert bareiss(P)==bareiss(M)*q**(r*m)/C**r
                count+=1
    return count


def product_den(A,q):
    ans=F(1)
    for a in A:
        ans*=1+q**a
    return ans


if __name__=="__main__":
    print(f"TILTED_PHASE_142_PASS pairs={pair_checks()} phases={phase_checks()} tilts={tilt_checks()}")
