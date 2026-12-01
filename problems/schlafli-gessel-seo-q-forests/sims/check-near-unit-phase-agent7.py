#!/usr/bin/env python3
"""Exact vertical phase inequality for near-unit constant-scale Stieltjes theorem."""
from fractions import Fraction as F
from math import factorial,isqrt
S=10**14
A=F(179,100);R=F(1,49)

def floorq(x): return F(x.numerator*S//x.denominator,S)
def ceilq(x): return -floorq(-x)

def sin_bounds(x):
    # alternating terms, valid for 0<=x<=1.571; through negative k=7, then positive k=8
    a=sum((-1)**k*x**(2*k+1)/factorial(2*k+1) for k in range(8))
    b=a+x**17/factorial(17)
    return max(F(0),floorq(a)),min(F(1),ceilq(b))

def log_unit_upper(x):
    # -log(x) for x in [1/2,1]
    assert F(1,2)<=x<=1
    y=(1-x)/(1+x)
    N=20
    return ceilq(2*sum(y**(2*k+1)/(2*k+1) for k in range(N))+2*y**(2*N+1)/((2*N+1)*(1-y*y)))
LOG2=log_unit_upper(F(1,2))

def minus_log_upper(x):
    j=0
    while x<F(1,2): x*=2;j+=1
    return j*LOG2+log_unit_upper(x)

def sqrt_upper(x):
    n=(x.numerator*S*S+x.denominator-1)//x.denominator
    k=isqrt(n)
    if k*k<n:k+=1
    return F(k,S)

best=F(0); at=None
for i in range(1000,1571):
    lo,hi=F(i,1000),F(i+1,1000)
    s_lo=sin_bounds(lo)[0]
    s_hi=sin_bounds(hi)[1] if i<1570 else F(1)
    d_lo=1-(1-R*R)*s_hi*s_hi
    d_hi=1-(1-R*R)*s_lo*s_lo
    v=A*minus_log_upper(d_lo)/(8*lo*lo)+F(1,2)-R*s_lo/(2*hi*sqrt_upper(d_hi))
    if v>best:best=v;at=i
    assert v<F(97,100),(i,float(v))
print('PASS',571,'maximum upper=',float(best),'at',at)

def exp_lo(x,N=24):
    return sum(x**k/factorial(k) for k in range(N+1))
def exp_hi(x,N=24):
    return exp_lo(x,N)+x**(N+1)/factorial(N+1)/(1-x/F(N+2))
assert exp_hi(F(179,100))<6
assert exp_hi(F(9,5))<F(97,16)
assert exp_lo(F(17,25))>F(49,25)
assert exp_lo(F(7,10))>2
assert exp_lo(F(4))>49
assert exp_lo(F(2))>7
assert (1-F(1,6)+F(1,120))/(1-F(1,2)+F(1,24)-F(1,720))<F(8,5)
def atan_bounds(x):
    lo=sum((-1)**k*x**(2*k+1)/(2*k+1) for k in range(12))
    return lo,lo+x**25/25
l1,h1=atan_bounds(F(1,5));l2,h2=atan_bounds(F(1,239))
pi_l,pi_h=16*l1-4*h2,16*h1-4*l2
assert F(314,100)<pi_l<pi_h<F(3142,1000)
assert pi_h*pi_h<10
assert F(179,100)*4/9<F(97,100)
assert F(179,100)*F(1,5)+F(1,2)<F(97,100)
assert F(179,100)*24/49<F(88,100)
assert (1+A)**2*F(7,10)/4<A
assert F(1,7)/(1-F(1,7))==F(1,6)
assert F(202,100)**2/4-F(2,1000)>F(101,100)
assert F(201,100)**2/4>F(101,100)
print('PASS elementary rational constants')
