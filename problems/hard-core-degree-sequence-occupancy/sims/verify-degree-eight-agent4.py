#!/usr/bin/env python3
"""Exact scalar checks for the degree-eight occupancy switching proof."""
import sympy as s
from fractions import Fraction
x,t=s.symbols('x t', nonnegative=True)
w=lambda d:1/(1+(d+1)*x)
eta=w(2)-2*w(8)
c=eta/6
lo,hi=s.Rational(1,3),s.Rational(6,5)
checks={
 'degree2-low':w(3)+w(8)-w(2)-c,
 'degree4-plus':w(8)-w(4)/2-c,
 'degree3-triple':w(8)-w(3)/3-c,
 'degree3-nonweak-77':2*w(7)-w(3)-2*c,
 'degree3-nonweak-68':w(6)+w(8)-w(3)-2*c,
 'weak78-nonnegative':w(7)+w(8)-w(3),
 'recipient-w3':w(3)-s.Rational(7,2)*eta,
 'recipient-w8':w(8)-s.Rational(7,4)*eta,
 'recipient-difference':w(3)-w(4)-s.Rational(3,5)*eta,
}
for a in range(4,9):
 checks[f'edge-budget-{a}']=c*(a-2)-(w(2)-w(a)-w(8))

def check_interval(expr):
 num,den=s.fraction(s.factor(expr))
 def coeffs(p):
  p=s.Poly(p,x);d=max(0,p.degree()) if not p.is_zero else 0
  return s.Poly(s.expand(sum(co*(lo+hi*t)**i*(1+t)**(d-i) for (i,),co in p.terms())),t).all_coeffs()
 dc=coeffs(den);nc=coeffs(num)
 assert all(v>=0 for v in dc) and dc[-1]>0 and dc[0]>0,(expr,dc)
 assert all(v>=0 for v in nc),(expr,nc)
for name,expr in checks.items():
 check_interval(expr)
 print(name,'PASS',s.factor(expr))
assert s.cancel(c+3*(2*w(8)-w(3))+(42*x*x-35*x-17)/(6*(1+3*x)*(1+4*x)*(1+9*x)))==0
assert 42*hi**2-35*hi-17>0 and 42-35-17<0
margins=[]
for k in range(2,9):
 for l in range(1,k+1):
  margin=Fraction(7,4)*(l+k)-Fraction(29,10)-l-Fraction(k+(k-2)*l,6)
  assert margin>0
  margins.append(margin)
print('recipient pairs:',len(margins),'min margin:',min(margins))
print('PASS',len(checks),'interval inequalities, endpoint polynomial,',len(margins),'strict target capacities')
