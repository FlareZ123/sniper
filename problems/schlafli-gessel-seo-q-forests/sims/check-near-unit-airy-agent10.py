#!/usr/bin/env python3
"""Exact rational constants for the improved near-unit q-SGS positivity region.
The q-Airy cancellation inequality itself is proved analytically in the manuscript.
"""
from fractions import Fraction as F
from math import factorial,isqrt
S=10**14
A=F(137,100);V=F(41,50);M=F(33,100);W=F(197,200);R=(1-W)/(1+W);DELTA=F(19,125) # .152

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
assert exp_hi(A)/4<W
assert exp_hi(A+F(1,500))/4<F(99,100) and exp_hi(A+F(1,500))<4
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
# H lower at t>=0, and on negative t after completing the square.
assert M*M/(4*(1-V))+F(1,100000)<DELTA
assert exp_lo(F(56,100))>F(7,4) and exp_lo(F(686,1000))>1+W
assert (F(56,100)-M)**2/(4*(1-V))<F(123,1000)
assert (F(686,1000)-M)**2/(4*(1-V)+F(3,4)**2/F(7,4))<F(123,1000)
# x_0(w)=(1+w)*exp(-2A-M+A*w/(1+w)). It increases in w.
D=2*A+M-A*W/(1+W);xlo=(1+W)/exp_hi(D);xhi=(1+W)/exp_lo(D)
assert xhi*exp_hi(F(1,1000))<F(1,4)
assert xhi*(1+W+A)/V<A*A # I+x/V strictly decreasing in w
# |I_s-I_0|<=1e-3, |xi_s-xi_0|<=1e-3, hence |x_s-x_0|<=1e-3.
margin=A*A/(1+W)+(xlo-pi_h*pi_h/12)/V-DELTA-F(1,1000)*(1+1/V)
assert margin>F(1,100)
assert A-F(1,4)/V>1
assert (F(13,10)/2-F(1,4))/V>F(2,5)
assert exp_hi(F(13,10))<4
print('PASS H and tail constants, certified margin=',float(margin))
