#!/usr/bin/env python3
"""Exact margins for the short-cycle charge and conditional cap extension."""
from fractions import Fraction as F
p,u,v,lam=F(9,50),F(17,50),F(34,125),F(113,1000)

def f1(c): return 1-(1-p)**c

def f2(c): return f1(c)-c*p*(1-p)**(c-1)

def B(c,l,z): return z**c*(1-p)**l*(1+c*(1-z)/z+l*p/(1-p))

def gain(d,c,r):
    U=v if r else u
    if c==d:
        return min(f2(c),U*f2(c)/f2(c-1))
    if c==d-1:
        return min(f1(c)/2,U*f1(c)/f1(c-1))
    return min(U,f1(c)/2)

def value(d,c,r):
    t=int(d==3 and c==2)
    return p+(1-p)*B(c,d-c,v if t else u)-gain(d,c,r)-lam*(r-2*t)

w=[max(value(d,c,r) for c in range(d//2+1,d+1)
       for r in (0,1) if r or d-c<2) for d in range(3,11)]
assert 0<v<u<F(1,2) and 0<p<1 and lam>=0
assert sum(w)<-F(7,100)
price=(1-p)*max(2*v,3*u/2)
assert price==F(1394,3125)
assert sum(w)+price/7<0
# Previous unbounded-degree dual has margin <-1/40.
oldprice=F(17,20)*max(2*F(239,1000),3*F(63,200)/2)
assert oldprice==F(4063,10000)
assert oldprice*F(250,4063)==F(1,40)
print('PASS: enhanced bounded-degree signed sum',sum(w))
print('Unbounded short-cycle threshold 4063*K<=250*M; degree<=10 threshold 7*K<=M')
