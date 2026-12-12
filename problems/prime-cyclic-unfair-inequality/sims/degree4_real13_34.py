#!/usr/bin/env python3
from fractions import Fraction as F
import sympy as s
T=s.symbols('t')
P=6*T**5-20*T**4+12*T**3+6*T**2-6*T+1
D=T**4+3*T**3-4*T**2+3*T-1
W=[(2*T**4-8*T**3+8*T**2-4*T+1)/((T-1)*D),s.Integer(0),s.Integer(0),
 (3*T**3-5*T**2+4*T-1)/D,(2*T-1)*(T**3+T-1)/((T-1)*D),
 T*(3*T**2+2*T-2)/D,T*(7*T**2-6*T+1)/D]
q=13;w=[W[min(j,q-j)] for j in range(q)]
for j in range(q):
 residual=s.factor(T*(w[(j-2)%q]+w[(j+2)%q])+(1-T)*(w[(j-1)%q]+w[(j+1)%q])-int(j!=0))
 num,den=s.fraction(residual);assert s.rem(num,P,T)==0
lo,hi=F(2449,10000),F(2450,10000)
def point(p,x):
 v=F(0)
 for c in s.Poly(p,T).all_coeffs():v=v*x+F(int(c))
 return v
def bounds(p):
 a=b=F(0)
 for c in s.Poly(p,T).all_coeffs():
  x=[a*lo,a*hi,b*lo,b*hi];a,b=min(x)+int(c),max(x)+int(c)
 return a,b
assert point(P,lo)>0 and point(P,hi)<0
print('P endpoints signs +,-; exact interval',lo,hi)
for i in [0,3,4,5,6]:
 num,den=s.fraction(s.factor(W[i]));a,b=bounds(num);c,d=bounds(den)
 assert c*d>0
 v=[a/c,a/d,b/c,b/d];l,h=min(v),max(v)
 assert l>0
 print('w',i,'bounds',float(l),float(h),'(rational signs exact)')
 if i==0:assert l>F(1,2)
 if i==6:assert h<F(1,10)
assert all(not lo<=F(1,d)<=hi for d in [1,2,3,6])
print('PASS: exact IVT, positivity, nonflatness, irrationality; all convolution residuals divisible by P')
