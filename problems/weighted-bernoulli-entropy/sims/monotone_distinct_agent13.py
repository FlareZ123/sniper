#!/usr/bin/env python3
"""Exact rational replay of the five-bit monotone double-fibre witness."""
from fractions import Fraction as F
from itertools import product
from collections import Counter

def log_unit_interval(x, n=20):
    z=(x-1)/(x+1)
    lo=2*sum(z**(2*j+1)/F(2*j+1) for j in range(n))
    return lo,lo+2*z**(2*n+1)/((2*n+1)*(1-z*z))

def log_bounds(x):
    assert x>0
    e=0
    while x<1: x*=2;e-=1
    while x>=2: x/=2;e+=1
    a,b=log_unit_interval(x);c,d=log_unit_interval(F(2))
    return (a+e*c,b+e*d) if e>=0 else (a+e*d,b+e*c)

def convolution_derivatives(weights,p,v):
    a,b,c=[F(1)],[F(0)],[F(0)]
    for w,P,V in zip(weights,p,v):
        def shift(x,k):return [F(0)]*k+x+[F(0)]*(w-k)
        a0,a1=shift(a,0),shift(a,w);b0,b1=shift(b,0),shift(b,w);c0,c1=shift(c,0),shift(c,w)
        a=[(1-P)*x+P*y for x,y in zip(a0,a1)]
        b=[(1-P)*x+P*y+V*(z-u) for x,y,u,z in zip(b0,b1,a0,a1)]
        c=[(1-P)*x+P*y+2*V*(z-u) for x,y,u,z in zip(c0,c1,b0,b1)]
    assert sum(a)==1 and sum(b)==0 and sum(c)==0
    return a,b,c

def entropy_second_bounds(a,b,c):
    lo=hi=F(0)
    for Q,A,B in zip(a,b,c):
        if Q==0:
            assert A==B==0
            continue
        l,u=log_bounds(Q)
        lo-=A*A/Q+B*(u if B>=0 else l)
        hi-=A*A/Q+B*(l if B>=0 else u)
    return lo,hi

if __name__=='__main__':
    w=[1,3,2,4,8];p=[F(1,8),F(7,8),F(1,2),F(1,2),F(1,2)]
    counts=Counter(sum(W*x for W,x in zip(w,xs)) for xs in product((0,1),repeat=len(w)))
    assert len(set(w))==len(w) and max(counts.values())==2 and len(counts)==19
    for eps,lower,upper in [(F(0),F(2305,10000),F(2306,10000)),(F(1,100),F(2171,10000),F(2172,10000))]:
        a,b,c=convolution_derivatives(w,p,[F(1),F(1),eps,eps,eps])
        lo,hi=entropy_second_bounds(a,b,c)
        assert lower<lo<=hi<upper
        print('eps=',eps,'Hessian curvature in',float(lo),float(hi))
    s=F(7,64);t=(1-2*s)/(2*s);l,u=log_bounds(t);l2,u2=log_bounds(F(2))
    for m in range(5,11):
        K=2**(m-2);w=[1,3]+[2**i for i in range(1,m-1)];p=[F(1,8),F(7,8)]+[F(1,2)]*(m-2)
        lo,hi=entropy_second_bounds(*convolution_derivatives(w,p,[F(1),F(1)]+[F(0)]*(m-2)))
        a=F(4,K)*((K-1)*l+l2-1/s);b=F(4,K)*((K-1)*u+u2-1/s)
        assert max(lo,a)<=min(hi,b) and lo>F(1,5)
    print('PASS: exact strict-monotone witness and fair-digit formula m=5..10')
