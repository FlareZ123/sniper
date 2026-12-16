#!/usr/bin/env python3
"""Exact rational constants for deep q-Airy cancellation and z <= 29/100.
The recurrence and its uniform finite-coefficient limit are analytic.
"""
from fractions import Fraction as F
from math import factorial,isqrt,comb
S=10**14
A=F(491,400);V=F(217,250);M=F(36,125);W=F(99,100);R=(1-W)/(1+W);DELTA=F(79,500);d=F(3,1000);EPS=F(1,2000);XMAX=F(6,25)

def floorq(x): return F(x.numerator*S//x.denominator,S)
def ceilq(x): return -floorq(-x)

def sin_bounds(x):
    a=sum((-1)**k*x**(2*k+1)/factorial(2*k+1) for k in range(8))
    b=a+x**17/factorial(17)
    return max(F(0),floorq(a)),min(F(1),ceilq(b))

def log_unit_upper(x):
    assert F(1,2)<=x<=1
    y=(1-x)/(1+x);N=20
    return ceilq(2*sum(y**(2*k+1)/(2*k+1) for k in range(N))+2*y**(2*N+1)/((2*N+1)*(1-y*y)))
LOG2=log_unit_upper(F(1,2))

def minus_log_upper(x):
    j=0
    while x<F(1,2): x*=2;j+=1
    return j*LOG2+log_unit_upper(x)

def sqrt_upper(x):
    n=(x.numerator*S*S+x.denominator-1)//x.denominator;k=isqrt(n)
    if k*k<n:k+=1
    return F(k,S)

def exp_lo(x,N=32):
    assert x>=0
    return sum(x**k/factorial(k) for k in range(N+1))
def exp_hi(x,N=32):
    return exp_lo(x,N)+x**(N+1)/factorial(N+1)/(1-x/F(N+2))

def atan_bounds(x):
    lo=sum((-1)**k*x**(2*k+1)/(2*k+1) for k in range(12))
    return lo,lo+x**25/25
l1,h1=atan_bounds(F(1,5));l2,h2=atan_bounds(F(1,239));pi_l,pi_h=16*l1-4*h2,16*h1-4*l2
assert F(314159,100000)<pi_l<pi_h<F(314160,100000)
assert F(29,100)*exp_hi(A)<W
assert W*exp_hi(d)<F(993,1000) and exp_hi(A+d)<F(18,5)
J=F(3,10**7);Jp=J/d
assert 4*(1+F(18,5))/F(7,1000)*F(1,10**10)<J
assert J/(d*d)+F(94,100)<F(99,100)
assert (1-F(1,6)+F(1,120))/(1-F(1,2)+F(1,24)-F(1,720))<F(8,5)
assert A/5+F(1,2)<F(94,100)
assert A*minus_log_upper(R)/(pi_l*pi_l)<F(94,100)
best=F(0); at=None
# 5708 intervals suffice since pi/2<1.5708.
for i in range(10000,15708):
    lo,hi=F(i,10000),F(i+1,10000);s_lo=sin_bounds(lo)[0]
    s_hi=sin_bounds(hi)[1] if i<15707 else F(1)
    d_lo=1-(1-R*R)*s_hi*s_hi;d_hi=1-(1-R*R)*s_lo*s_lo
    v=A*minus_log_upper(d_lo)/(8*lo*lo)+F(1,2)-R*s_lo/(2*hi*sqrt_upper(d_hi))
    if v>best:best=v;at=i
    assert v<F(94,100),(i,float(v))
print('PASS',5708,'phase boxes, maximum upper=',float(best),'at',at)

assert M*M/(4*(1-V))+J<DELTA
pert=J+A*Jp+(8*Jp+Jp*Jp)/(4*V)
assert pert<F(1,1000)
best=F(0)
for i in range(990):
 a,b=F(i,1000),F(i+1,1000)
 z=max(F(0),minus_log_upper(1/(1+b))-M)**2/(4*(1-V)+a*a/(1+a))
 best=max(best,z);assert z+pert<DELTA,(i,float(z+pert))
print('PASS',990,'H negative-t boxes, maximum=',float(best),'pert=',float(pert))
def P(x):return sum(F(comb(2*k,k),2*k*k)*x**k for k in range(1,21))
def Q(x):return sum(F(comb(2*k,k),2*k)*x**k for k in range(1,21)) # x P'(x)
def X(w,upper=False):
 D=2*A+M-A*w/(1+w)
 return (1+w)/(exp_lo(D) if upper else exp_hi(D))
assert X(W,True)*exp_hi(Jp)<XMAX
assert J+A*Jp<F(1,5000)
assert XMAX*(exp_hi(Jp)-1)<F(1,10000)
L=Q(XMAX)/XMAX
# I decreases in w, X increases; evaluate at opposing endpoints.
margin=F(1)
for i in range(990):
 a,b=F(i,1000),F(i+1,1000)
 m=A*A/(1+b)+(P(X(a))-pi_h*pi_h/12)/V-DELTA-F(1,5000)-L*F(1,10000)/V-EPS/V
 margin=min(margin,m);assert m>F(4,1000),(i,float(m))
assert A-Q(XMAX)/V>F(1,2)
assert (F(13,10)/2-Q(XMAX))/V>F(1,10)
assert exp_hi(F(13,10))<1/XMAX
print('PASS',990,'tail boxes, certified margin=',float(margin))
