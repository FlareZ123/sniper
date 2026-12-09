#!/usr/bin/env python3
"""Exact rational certificate for the cap-envelope energy bound.
No external libraries; the proof supplies all interval monotonicities.
"""
from fractions import Fraction as F
from math import factorial

def arctan_bounds(x,n):
    s=sum(((-1)**k*x**(2*k+1)/F(2*k+1) for k in range(n)),F(0))
    z=s+(-1)**n*x**(2*n+1)/F(2*n+1)
    return min(s,z),max(s,z)
a,b=arctan_bounds(F(1,5),20);c,d=arctan_bounds(F(1,239),8)
piL=F(3141592653589793238,10**18);piU=piL+F(1,10**18)
assert piL<16*a-4*d<=16*b-4*c<piU

# alternating sine/cosine series on [0, 1/2], interval from two truncations

def trig(x,odd):
    assert 0<=x<=F(1,2)
    s=sum(((-1)**k*x**(2*k+odd)/factorial(2*k+odd) for k in range(8)),F(0))
    t=s+x**(16+odd)/factorial(16+odd)
    return s,t

def endpoint(x):
    sl,su=trig(x,1);cl,cu=trig(x,0)
    return F(1,2)/cu,F(1,2)/cl,sl/cu,su/cl,cl,cu

def k(x):
    assert 0<=x<1
    return (1-x)**2/(4*(1+x))

lo=F(3,10);hi=F(24553,50000) # 0.49106
Rl,Ru,tl,tu,cl,cu=endpoint(lo)
assert Ru<piL/6
Rl,Ru,tl,tu,cl,cu=endpoint(hi)
assert Rl>F(567,1000) and Ru<F(56701,100000)
assert hi<piL/6
assert Ru*(piU-6*lo)<1
# Uniform lower bound on D(y)/(R*(1-|y|^2/R^2)) from 16 positive series terms.
q=((1-Ru)/Ru)**2;b=F(1);a=F(0)
for n in range(1,17):
    b*=F(3-2*n,2*n)
    a+=b*b*sum((q**j for j in range(n)),F(0))
assert a>F(29,100)
a=F(29,100)

def upper(l,u):
    rl0,ru0,tl0,tu0,cl0,cu0=endpoint(l)
    rl,ru,tl,tu,cl,cu=endpoint(u)
    # E0 increasing for theta<=pi/6; bound at u.
    E=4*ru/(piL+6*(tl-u))
    # C-E0 = C * 6(tan(theta)-theta)/(pi+6(tan(theta)-theta)).
    h=6*(tu-u)
    P=4*ru/piL*h/(piL+h)
    Z=ru*(2-4/piU)
    Llo=piL-6*u;Lhi=piU-6*l
    gam=min(tl0/(8*ru),(tl0/(2*ru)+Llo/(8*ru))*k(ru*Lhi/2))
    G=E*(1-4*gam)
    K=4*a*(1+cl)
    B=2*(1-2/piL)*(1+cl)
    if G<=0:return E
    den=(G+K)**2/P+B*B/Z
    return E+G*G/den

# Directed outward bounds on every closed slab. All comparisons are exact.
# Retain a uniform margin relative to the independently certified Reuleaux energy.
limit=F('0.66752773643232')
worst=F(0);wl=wu=F(0);n=0;left=lo
while left<hi:
    right=min(hi,left+F(1,100000))
    z=upper(left,right)
    assert z<limit,(left,right,float(z))
    if z>worst:worst,wl,wu=z,left,right
    left=right;n+=1
assert left==hi
assert worst<F("0.66749")
print('PASS',n,'closed theta slabs; max upper',float(worst),'at',float(wl),float(wu),'margin',float(limit-worst))
