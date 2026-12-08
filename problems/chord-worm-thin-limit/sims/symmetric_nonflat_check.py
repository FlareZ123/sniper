#!/usr/bin/env python3
"""Exact lower certificate for general x-symmetric width-one convex covers.
All square roots are replaced by rational lower bounds using integer isqrt.
The two affine supporting area inequalities apply to every h>=0.
"""
from fractions import Fraction as F
from math import isqrt

N=10000  # nodes on [0,1/2], x_i=i/(2N)
D=10**10

def root_lower(z):
    assert z>=0
    k=isqrt((z.numerator*D*D)//z.denominator)
    a=F(k,D)
    assert a*a<=z
    return a

def get_forms():
    # Each form a+b*h is a necessary lower bound for U(x_i).
    fs=[[(F(0),F(1))]]
    for i in range(1,N+1):
        x=F(i,2*N);lam=x/(1-x);a=root_lower(x*(1-x));b=root_lower(x*(1-2*x)/2)/(1-x)
        fs.append([(a,F(0)),(b+(1-lam)*a,-(1-lam)),(F(0),F(1))])
    return fs

def supporting(fs,h):
    forms=[max(f,key=lambda ab:ab[0]+ab[1]*h) for f in fs]
    y=[a+b*h for a,b in forms]
    hull=[]
    for i in range(N+1):
        while len(hull)>=2:
            a,b=hull[-2:]
            # Upper concave hull requires slopes to be nonincreasing.
            if (y[b]-y[a])*(i-b)>=(y[i]-y[b])*(b-a):break
            hull.pop()
        hull.append(i)
    assert hull[0]==0 and hull[-1]==N
    # Area over full interval, using symmetry and trapezoid rule:
    # factor 2 * (x_j-x_i)/2 = (j-i)/(2N).
    A=B=F(0)
    for i,j in zip(hull,hull[1:]):
        w=F(j-i,2*N)
        A+=w*(forms[i][0]+forms[j][0]);B+=w*(forms[i][1]+forms[j][1])
    return A,B,len(hull)

fs=get_forms()
a,b,n=supporting(fs,F(27543,100000))
c,d,m=supporting(fs,F(27546,100000))
assert b<0<d
h=(a-c)/(d-b);bound=a+b*h
assert bound==c+d*h
assert bound>F(418069,1000000)
print('support - approx',float(a),float(b),n)
print('support + approx',float(c),float(d),m)
print('intersection h',float(h),'lower bound',float(bound))
print('PASS: C_symmetric_width_one > 418069/1000000')
