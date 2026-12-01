#!/usr/bin/env python3
"""Exact rational interval proof of strong concavity on the local cyclic box."""
from fractions import Fraction as F
class I:
 def __init__(self,l,h=None):self.l=F(l);self.h=F(l if h is None else h);assert self.l<=self.h
 def __add__(a,b):
  b=cv(b);return I(a.l+b.l,a.h+b.h)
 __radd__=__add__
 def __neg__(a):return I(-a.h,-a.l)
 def __sub__(a,b):return a+-cv(b)
 def __rsub__(a,b):return cv(b)+-a
 def __mul__(a,b):
  b=cv(b);v=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h];return I(min(v),max(v))
 __rmul__=__mul__
 def __truediv__(a,b):
  b=cv(b);assert b.l*b.h>0;return a*I(1/b.h,1/b.l)
 def __rtruediv__(a,b):return cv(b)/a
 def __pow__(a,n):
  assert n>=0
  if not n:return I(1)
  if n%2==0 and a.l<0<a.h:return I(0,max(a.l**n,a.h**n))
  return I(min(a.l**n,a.h**n),max(a.l**n,a.h**n))
 def __repr__(a):return str((float(a.l),float(a.h)))
def cv(x):return x if isinstance(x,I) else I(x)
def root(x):
 assert x.l>=0
 den=10**14
 def lower(y):
  l=0;h=den
  while F(h,den)**6<=y:h*=2
  while h-l>1:
   m=(l+h)//2
   if F(m,den)**6<=y:l=m
   else:h=m
  return l
 return I(F(lower(x.l),den),F(lower(x.h)+1,den))
def derivative(t):
 u=root(2+t**6);v=root(64+2*(1-t)**6);w=root(I(3));N=3*u-w*(2-t);D=6*u-3*v
 a=t**5/u**5;b=-2*(1-t)**5/v**5;c=10*t**4/u**11;d=640*(1-t)**4/v**11
 N1=3*a+w;N2=3*c;D1=6*a-3*b;D2=6*c-3*d
 assert D.l>0
 return (N1*D-N*D1)/D**2,(N2*D**2-N*D2*D-2*N1*D*D1+2*N*D1**2)/D**3
if __name__=='__main__':
 l=F(725,1000);h=F(739,1000)
 left,_=derivative(I(l));right,_=derivative(I(h));assert left.l>0 and right.h<0
 out=[]
 for i in range(7250,7390):
  _,dd=derivative(I(F(i,10000),F(i+1,10000)));out.append(dd.h)
 print('endpoint derivative bounds',left,right,'max upper bound R second derivative',float(max(out)))
 assert max(out)<-1
 print('PASS 140 intervals, R second derivative < -1; unique interior maximum and quadratic gap')
