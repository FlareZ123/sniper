#!/usr/bin/env python3
"""Exact rational enclosures used in the shifted-disk tangent proof."""
from fractions import Fraction as F
from math import factorial

def alt_bounds(x, kind, n=20):
    if kind == 'sin': term=lambda k: x**(2*k+1)/factorial(2*k+1)
    elif kind == 'cos': term=lambda k: x**(2*k)/factorial(2*k)
    elif kind == 'exp': term=lambda k: x**k/factorial(k)
    elif kind == 'atan': term=lambda k: x**(2*k+1)/(2*k+1)
    else: raise ValueError(kind)
    assert n%2==0
    hi=sum((-1)**k*term(k) for k in range(n+1))
    lo=hi-term(n+1)
    return lo,hi

def mul(a,b):
    assert min(a+b)>=0
    return a[0]*b[0],a[1]*b[1]

def div(a,b):
    assert min(a+b)>0
    return a[0]/b[1],a[1]/b[0]

def add(a,b):return a[0]+b[0],a[1]+b[1]
def cot(x):return div(alt_bounds(x,'cos'),alt_bounds(x,'sin'))
a=alt_bounds(F(1,5),'atan'); b=alt_bounds(F(1,239),'atan')
pi=(16*a[0]-4*b[1],16*a[1]-4*b[0])
assert F(314159,100000)<pi[0]<pi[1]<F(314160,100000)
def f_bounds(beta,phi):
    expo=mul(add(pi,(beta+phi,beta+phi)),cot(beta))
    ex=(alt_bounds(expo[1],'exp')[0],alt_bounds(expo[0],'exp')[1])
    rhs=mul(alt_bounds(beta,'sin'),ex)
    lhs=alt_bounds(phi,'sin')
    return lhs[0]-rhs[1],lhs[1]-rhs[0]
def derivative_bounds(beta,lo,hi):
    num=add(pi,(beta+lo,beta+hi))
    sinb=alt_bounds(beta,'sin')
    den=mul(mul(sinb,sinb),add((cot(hi)[0],cot(lo)[1]),cot(beta)))
    return div(num,den)
for beta,lo,hi,sign in [(F(31,25),F(197,1000),F(198,1000),-1),(F(63,50),F(217,1000),F(218,1000),1)]:
    assert f_bounds(beta,lo)[1]<0<f_bounds(beta,hi)[0]
    dr=derivative_bounds(beta,lo,hi)
    assert dr[1]<1 if sign<0 else dr[0]>1
    print('beta',float(beta),'phi bracket',float(lo),float(hi),'derivative bracket',tuple(map(float,dr)))
assert alt_bounds(F(31,25),'sin')[0]>F(94,100)
assert alt_bounds(F(63,50),'cos')[0]>F(30,100)
assert alt_bounds(F(19,100),'sin')[0]>F(18,100)
assert alt_bounds(F(23,100),'cos')[0]>F(97,100)
assert div(alt_bounds(F(23,100),'sin'),alt_bounds(F(23,100),'cos'))[1]<F(235,1000)
# exp(1.7)>1/sin(0.19), so -log sin(0.19)<1.7.
exp_lower=sum(F(17,10)**k/factorial(k) for k in range(12))
assert exp_lower*alt_bounds(F(19,100),'sin')[0]>1
assert F(3,5)*F(17,10)<pi[0]/2-F(23,100)
assert F(148,100)*F(94,100)*F(97,100)>F(13,10)
assert F(48,100)*F(94,100)*F(30,100)-F(1,100)*F(23,100)>F(12,100)
assert (1+1/F(94,100))/(2*F(148,100))<F(7,10)
assert F(235,1000)/(F(3,10)/F(65,100)-F(235,1000)**2*F(7,10)/(2*F(3,10)))<F(3,5)
print('all exact rational parameter bounds passed')
