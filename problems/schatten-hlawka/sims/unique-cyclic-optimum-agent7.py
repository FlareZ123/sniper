#!/usr/bin/env python3
"""Exact uniqueness and isolating interval for the cyclic Schatten-4 optimum."""
from fractions import Fraction as F
from math import isqrt
# Independent strict derivative bound on t in [18/25,39/50].
assert 2+F(39,50)**4<F(5,4)**4
assert 3<F(4,3)**4 and F(4,3)*(2-F(18,25))<F(7,4)
assert 6*F(18,25)**2/F(5,4)**7>F(1,2)
assert 96*(1-F(18,25))**2/2**7<F(3,50)
assert -F(15,2)*F(1,2)+3*F(15,4)*F(3,50)<0
# Exact rational intervals for fourth roots; positive arguments only.
D=10**70
def rt(x):
 n=isqrt(isqrt(x.numerator*D**4//x.denominator))
 lo,hi=F(n,D),F(n+1,D)
 assert lo**4<=x<hi**4
 return lo,hi
def p(x):return x,x
def add(x,y):return x[0]+y[0],x[1]+y[1]
def neg(x):return -x[1],-x[0]
def sub(x,y):return add(x,neg(y))
def mul(x,y):
 s=[a*b for a in x for b in y];return min(s),max(s)
def div(x,y):
 assert y[0]>0;return mul(x,(1/y[1],1/y[0]))
def scl(x,y):return mul(p(F(x)),y)
def cube(x):return x[0]**3,x[1]**3
q=rt(F(3))
def vals(t):
 a=rt(2+t**4);b=rt(16+2*(1-t)**4);s=scl(2-t,q)
 N=sub(scl(3,a),s);B=sub(scl(6,a),scl(3,b))
 ap=div(p(t**3),cube(a));bp=div(p(-2*(1-t)**3),cube(b))
 Hp=sub(mul(add(scl(3,ap),q),B),mul(N,sub(scl(6,ap),scl(3,bp))))
 return Hp,N,B
L=F(18,25);R=F(39,50)
assert vals(L)[0][0]>0 and vals(R)[0][1]<0
for _ in range(160):
 m=(L+R)/2;h=vals(m)[0]
 if h[0]>0:L=m
 elif h[1]<0:R=m
 else:raise ArithmeticError('increase fourth-root precision')
# Interval for optimum using monotonicity of a, b and s on this interval.
a=(rt(2+L**4)[0],rt(2+R**4)[1]);b=(rt(16+2*(1-R)**4)[0],rt(16+2*(1-L)**4)[1]);s=(q[0]*(2-R),q[1]*(2-L))
K=div(sub(scl(3,a),s),sub(scl(6,a),scl(3,b)))
# Print outward-rounded decimal intervals, never binary floating point.
def decimal(x,n=45,up=False):
 v=x*10**n;j=v.numerator//v.denominator
 if up and v.denominator!=1:j+=1
 return str(j//10**n)+'.'+str(j%10**n).zfill(n)
print('PASS: unique root t in',decimal(L),decimal(R,up=True))
print('C4 in',decimal(K[0]),decimal(K[1],up=True))
