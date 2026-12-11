#!/usr/bin/env python3
"""Exact rational lower/upper enclosures of equal-area spherical samples."""
from fractions import Fraction as F
from math import isqrt, factorial
import sys
M=int(sys.argv[1]) if len(sys.argv)>1 else 256
N=int(sys.argv[2]) if len(sys.argv)>2 else M
D=int(sys.argv[3]) if len(sys.argv)>3 else 8192
L=10**20

def atan_bounds(x):
    s=sum(((-1)**k*x**(2*k+1)/F(2*k+1) for k in range(30)),F(0))
    return s,s+x**61/61
l5,u5=atan_bounds(F(1,5));l239,u239=atan_bounds(F(1,239))
PLO=F('3.14159265358979323846264338327950288')
PHI=PLO+F(1,10**35)
assert PLO<16*l5-4*u239 and 16*u5-4*l239<PHI

def trig(x,odd):
    s=sum(((-1)**k*x**(2*k+odd)/factorial(2*k+odd) for k in range(20)),F(0))
    return s,s+x**(40+odd)/factorial(40+odd)

def squash(lo,hi):
    return F((lo*L).__floor__(),L),F((hi*L).__ceil__(),L)

def sqrtbounds(x):
    a=isqrt((x*L*L).__floor__());return F(a,L),F(a+1,L)

TR=[]
for j in range(N):
    a=F(2*j+1,4*N)*PLO;b=F(2*j+1,4*N)*PHI
    sl,_=trig(a,1);_,su=trig(b,1)
    cl,_=trig(b,0);_,cu=trig(a,0)
    cl,cu=squash(cl,cu);sl,su=squash(sl,su)
    assert 0<=sl<=su and 0<=cl<=cu
    TR.append((cl,cu,sl,su))

def quant(lo,hi):
    n=(lo*D).__floor__();assert 0<=lo<=hi and F(n,D)<=lo and hi-F(n,D)<F(2,D)
    return n

print(M*N,D)
for i in range(M):
    z=F(2*i+1,2*M);rl,ru=sqrtbounds(2*(1-z*z));zl,zu=sqrtbounds(2*z*z);Z=quant(zl,zu)
    for cl,cu,sl,su in TR:
        X=quant(rl*cl,ru*cu);Y=quant(rl*sl,ru*su)
        assert X*X+Y*Y+Z*Z<=2*D*D
        print(X,Y,Z)
