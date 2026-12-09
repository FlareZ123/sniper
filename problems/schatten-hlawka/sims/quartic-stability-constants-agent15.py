#!/usr/bin/env python3
"""Exact uniqueness and enclosure of the cyclic Schatten-4 maximizer.
No numerical acceptance. All arithmetic after the symbolic derivative identity is rational.
"""
from fractions import Fraction as F
from math import isqrt
import sympy as sp

k=sp.symbols('k'); A=2+(1-2*k)**4; B=16+32*k**4; S=(1+2*k)**4/(27*A)
P=8*k**5-4*k**4+2*k**3+7*k**2-5*k+1
Q=4*k**2-2*k+1
J=56*k**7-104*k**6+70*k**5-36*k**4+10*k**3-4*k**2-2*k+1
L=sp.factor(sp.diff(B,k)/B-sp.diff(A,k)/A)
M=sp.factor(sp.diff(S,k)/S)
r=(1+2*k)*P/(4*(1+2*k**4)*Q)
q=-3*J/((1+2*k**4)*Q*P)
assert sp.cancel(L/M-r)==0
assert sp.cancel(M-32*(1-k)*Q/((1+2*k)*A))==0
assert sp.cancel((L-M)/4+sp.diff(r,k)/r-q)==0

lo,hi=F(3,25),F(13,100)
# Elementary bounds over the complete interval; only endpoint powers are used.
assert 1-5*hi-4*hi**4+7*lo**2>F(2,5)
assert 1-5*lo+7*hi**2+2*hi**3+8*hi**5<F(53,100)
assert 1+2*hi**4<F(1001,1000)
assert 1+4*hi**2-2*lo<F(5,6)
assert 1-2*hi-4*hi**2-36*hi**4-104*hi**6>F(13,20)
assert (1+2*lo)*F(2,5)/(4*F(1001,1000)*F(5,6))>F(1,7)
assert 3*F(13,20)/(F(1001,1000)*F(5,6)*F(53,100))>4
assert 2+(1-2*hi)**4>F(9,4)
assert F(9,20)*8*(1-lo)*F(5,6)/((1+2*lo)*F(9,4))<1
assert F(8,5)/F(9,20)/7*4>2

def fourth_interval(x,d=10**50):
    n=isqrt(isqrt(x.numerator*d**4//x.denominator))
    return F(n,d),F(n+1,d)

def data(k):
    a=2+(1-2*k)**4
    p=8*k**5-4*k**4+2*k**3+7*k*k-5*k+1
    q=4*k*k-2*k+1
    return ((1+2*k)**4/(27*a),(16+32*k**4)/a,(1+2*k)*p/(4*(1+2*k**4)*q))

slo,blo,_=data(lo); shi,bhi,_=data(hi)
assert F(11,25)**4<slo<shi<F(9,20)**4
assert F(8,5)**4<blo<bhi<F(33,20)**4
# B'(s)=(B/s)r. N=(1-s)B'(s)+B-2 determines the derivative sign.
def sign_interval(k):
    a,b,r=data(k)
    sl,sh=fourth_interval(a); bl,bh=fourth_interval(b)
    return bl*(1-r+r/sh)-2,bh*(1-r+r/sl)-2
assert sign_interval(lo)[0]>0 and sign_interval(hi)[1]<0
# Exact bisection; derivative strictly decreases by the analytic curvature bound.
for _ in range(110):
    mid=(lo+hi)/2
    l,h=sign_interval(mid)
    if l>0:lo=mid
    elif h<0:hi=mid
    else:raise AssertionError('insufficient root enclosure precision')
# Interval for ratio; both singleton and pair sum are monotone in k.
sl=fourth_interval(data(lo)[0])[0]; sh=fourth_interval(data(hi)[0])[1]
bl=fourth_interval(data(lo)[1])[0]; bh=fourth_interval(data(hi)[1])[1]
Kl=(1-sh)/(2-bl);Kh=(1-sl)/(2-bh)
assert Kh-Kl<F(1,10**30)

def dec(x,d=30,upper=False):
    q,r=divmod(x.numerator*10**d,x.denominator)
    if upper and r:q+=1
    return str(q//10**d)+'.'+str(q%10**d).zfill(d)
print('PASS strict concavity B_sym(s) second derivative < -2 on [3/25,13/100] in k')
print('k in',dec(lo),dec(hi,upper=True))
print('t in',dec(1-2*hi),dec(1-2*lo,upper=True))
print('K in',dec(Kl),dec(Kh,upper=True))
# Explicit constants used for dimension-uniform rigidity.
q=F(1,500)**2*F(2,3)*F(96,5)
gap=F(126,25)-F(258,1000)*F(96,5)*(1+q/3+q*q/27)
assert gap>F(2,25)
assert F(11,20)*27*F(2,25)/(F(2,5)**2*4*F(33,20)**3)>F(2,5)
assert F(5681,1000)*(F(2,3)+F(4,3)*F(1,500)*F(2,3)+F(1,500)**2*F(4,9))<F(21,5)
assert F(21,5)*F(5,2)+4*F(33,20)**3*F(3,10)/27<12
assert 2*(1-F(13,100))*(1-2*F(13,100)-2*F(13,100)**2)/((1+2*F(13,100))*F(5,6))>1
assert 2*(1+2*F(3,25))/((1-F(3,25))*F(5,6))>1
assert 6*(1+F(3,25))*(1-4*F(13,100))*(1+8*F(3,25)**2)**2/((1-F(3,25))*(1+2*F(13,100))**3*F(5,6))>2
assert 6*(1-F(13,100))/((1+2*F(13,100))*F(5,6))>2
assert (1+2*F(13,100)**2)**2+(F(13,100)**2+2*F(13,100))**2<2
assert 2*F(6,5)**4<5 and F(6,5)**4<3
print('PASS rational stability constants')
