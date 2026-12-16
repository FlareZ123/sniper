#!/usr/bin/env python3
"""Exact rational certificate for the binary Poincare inverse limit.

All intervals are closed and rounded outwards to dyadic multiples of 2^-96.
No external dependencies. This verifies Re L < 253/500 and Im L > 51/625
for L = lim 2^k (q_k-1), q_0=(-1+i sqrt(3))/2,
q_(k+1)=principal sqrt(2-1/q_k). The accompanying analytic proof
establishes existence and the 3 |L_K| |q_K-1| tail bound.
"""
from fractions import Fraction as F
from math import isqrt

S = 2**96

def lo(x):
    return F(x.numerator*S//x.denominator, S)

def hi(x):
    return -lo(-x)

def iv(a, b=None):
    a, b = F(a), F(a if b is None else b)
    assert a <= b
    return lo(a), hi(b)

def add(a,b):
    return iv(a[0]+b[0], a[1]+b[1])

def neg(a):
    return (-a[1],-a[0])

def sub(a,b):
    return add(a,neg(b))

def mul(a,b):
    x=[u*v for u in a for v in b]
    return iv(min(x),max(x))

def div(a,b):
    assert b[0]*b[1]>0
    return mul(a,iv(1/b[1],1/b[0]))

def sq(a):
    l=0 if a[0]<=0<=a[1] else min(a[0]**2,a[1]**2)
    return iv(l,max(a[0]**2,a[1]**2))

def sqrt(a):
    assert a[0]>=0
    def fl(x):
        return isqrt(x.numerator*S*S//x.denominator)
    return F(fl(a[0]),S), F(fl(a[1])+1,S)

def abs_upper(x,y):
    return sqrt(add(sq(x),sq(y)))[1]

def inverse_step(x,y):
    norm=add(sq(x),sq(y))
    assert norm[0]>0
    a=sub(iv(2),div(x,norm))
    b=div(y,norm)
    assert a[0]>1 and b[0]>0
    h=sqrt(add(sq(a),sq(b)))
    u=sqrt(div(add(h,a),iv(2)))
    v=div(b,mul(iv(2),u))
    return u,v

x=iv(F(-1,2));y=div(sqrt(iv(3)),iv(2))
K=16
for k in range(1,K+1):
    x,y=inverse_step(x,y)
    assert x[0]>1 and y[0]>0
ex=sub(x,iv(1));ey=y
lx=mul(ex,iv(2**K));ly=mul(ey,iv(2**K))
eabs=abs_upper(ex,ey);labs=abs_upper(lx,ly)
assert eabs<1
rad=3*labs*eabs
# component bounds sufficient for exact tangent-angle inequality
assert lx[0]-rad>0
assert lx[1]+rad<F(253,500) # 0.506
assert ly[0]-rad>F(51,625) # 0.0816
assert F(51,625)/F(253,500)>F(4,25)
print('PASS: Re L < 253/500, Im L > 51/625, Im L/Re L > 4/25')
print('K:',K,'tail upper:',float(rad))
print('Re L enclosure:',float(lx[0]-rad),float(lx[1]+rad))
print('Im L enclosure:',float(ly[0]-rad),float(ly[1]+rad))
