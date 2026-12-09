#!/usr/bin/env python3
"""Rigorous uniform auxiliary-function inequalities for all x in [16,32].
Uses the standard-library rational interval implementation in the companion checker."""
from fractions import Fraction as F
from importlib.machinery import SourceFileLoader
from pathlib import Path
m=SourceFileLoader('cert',str(Path(__file__).with_name('trace-cancelled-field-bound-agent31.py'))).load_module();I=m.I
S=10**14
def rnd(a):
 return I(F(a.l.numerator*S//a.l.denominator,S),F(-((-a.h.numerator*S)//a.h.denominator),S))
def log(z):
 if not isinstance(z,I):z=I(z)
 return rnd(I(m.log(z.l).l,m.log(z.h).h))
def inv(z):return I(1)/z
sqrt5=I(F(2236067977499789,10**15),F(2236067977499790,10**15));assert sqrt5.l**2<5<sqrt5.h**2
s=(3+sqrt5)/2;L=log((1+sqrt5)/2);log1s=log(1+s);a1=log(F(27,25));b1=log(F(9,5));tm=F(5,3);lt=log(tm);lt1=log(tm-1);lt2=log(2-tm);l1t=log(1+tm)
minima=[None]*7; maxima=[None]*7
step=F(1,64);n=16/step
for j in range(int(n)):
 x=I(16+j*step,16+(j+1)*step);Q=x*x+3*x+1
 lam=log(1+(x+3)/Q)/b1;A=log(1+(x*x+2*x-1)/(Q*Q))
 aa=x*(lam/5-inv(Q));bb=x*((x+3)/Q-4*lam/5);cc=x*(log(1+s/x)+A-lam*(log1s+a1))/L
 u=(3*aa+2*bb+cc)/5;v=(aa-bb+2*cc)/5;w=(7*aa+3*bb-cc)/5
 mid=x*(log(1+I(tm)/x)-lam*l1t+A-lam*a1)-u*lt-v*lt1-w*lt2
 dmid=x*(inv(x+tm)-lam/(1+tm))-u/tm-v/(tm-1)+w/(2-tm)
 second=I(8*min(v.l,w.l))-x/((x+1)*(x+1))
 slope=1-lam-(u+v+w)/x
 z=[u,v,w,mid,dmid,second,slope]
 for k,a in enumerate(z):
  minima[k]=a.l if minima[k] is None else min(minima[k],a.l);maxima[k]=a.h if maxima[k] is None else max(maxima[k],a.h)
 assert min(u.l,v.l,w.l)>0,(j,'positive')
 assert mid.l>F(1,25),(j,'mid',float(mid.l))
 assert dmid.l>F(-1,10) and dmid.h<F(1,10),(j,'dmid',float(dmid.l),float(dmid.h))
 assert second.l>F(1,2),(j,'second',float(second.l))
 assert slope.l>0,(j,'slope')
print('PASS',int(n),'exact parameter intervals');print('bounds',[(float(a),float(b)) for a,b in zip(minima,maxima)])
