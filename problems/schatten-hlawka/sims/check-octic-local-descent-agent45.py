#!/usr/bin/env python3
"""Exact scalar curvature verification for the general cyclic-kernel perturbation lemma."""
from fractions import Fraction as Q
from math import comb
import sympy as sp
T=sp.symbols('t')
def bernstein(expr,lo,hi):
 p=sp.Poly(expr,T,domain=sp.QQ);d=p.degree();a=[Q(p.nth(k)) for k in range(d+1)]
 return [sum((a[k]*comb(k,j)*lo**(k-j)*(hi-lo)**j*Q(comb(i,j),comb(d,j)) for k in range(d+1) for j in range(min(k,i)+1)),Q(0)) for i in range(d+1)]
def positive(expr,lo,hi,depth=0):
 num,den=sp.fraction(sp.cancel(expr));m=(lo+hi)/2
 if den.subs(T,sp.Rational(m))<0:num,den=-num,-den
 if min(bernstein(num,lo,hi))>0 and min(bernstein(den,lo,hi))>0:return 1
 assert depth<12, (lo,hi,expr)
 return positive(expr,lo,m,depth+1)+positive(expr,m,hi,depth+1)
def curvature(p,k,eta):
 a=(2**(p-1)-(1-T)**(p-1))/(1+T**(p-1));v=(a*T**(p-1)+2*(1-T)**(p-1))/(2-T)**(p-1)
 h=(1-T)**p;b=2**p-h;c=2**p+2*h;lam=(T**p-1)/b
 hp=p*(p-1)*(a+2*v*(2-T)**(p-2)-2**(p-1)-(1-T)**(p-2));hm=p*(p-1)*(a-(1-T)**(p-2))
 s=sp.Rational(p*p,4)*((1+lam*(2**p-(1-T)**(p-1)))**2/hp+3*(1+lam*(1-T)**(p-1))**2/hm)
 f0=c/(3**(p-1)*(2+T**p))
 l=a*comb(p,2)*sp.Rational(1,3**(p-2))-k*p*sp.Rational(1,3**(p-1))+f0*k*k*(s/(3*c)+sp.Rational(eta)/c+sp.Rational(p,6*(p-1))*lam**2)
 return hp,hm,l
if __name__=='__main__':
 lo,hi=Q(37,50),Q(19,25)
 hp,hm,l=curvature(8,2600,Q(1,20000))
 for name,expr in [('H+',hp),('H-',hm),('negative L',-l)]:
  print('PASS',name,'exact Bernstein leaves',positive(expr,lo,hi),flush=True)
