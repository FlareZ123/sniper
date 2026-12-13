"""Exact polynomial diagnostic for the integer-mesh/one-real-step family."""
from fractions import Fraction
from itertools import product
import sympy as s
z,x=s.symbols('z x')

def centered(n):
 return s.Poly(s.prod(z+s.Rational(2*j-n+1,2) for j in range(n)),z)

def step(P,h):
 if h==0:return s.Poly(P.diff().as_expr()/P.degree(),z)
 return s.Poly(s.expand((P.as_expr().subs(z,z+h/2)-P.as_expr().subs(z,z-h/2))/h/P.degree()),z)

def transform(q,steps):
 P=centered(q+len(steps))
 for h in steps:P=step(P,s.Rational(h))
 return P

def squared(P):
 n=P.degree();e=n%2
 assert all((m[0]-e)%2==0 for m,c in P.terms())
 return s.Poly(sum(c*x**((m[0]-e)//2) for m,c in P.terms()),x)

def all_real(P):
 if P.degree()<1:return True
 return P.count_roots(-s.oo,s.oo)==P.degree() # distinct; handle multiplicity below

def all_real_mult(P):
 return all(all_real(Q) for Q,m in P.sqf_list()[1])

if __name__=='__main__':
 checked=0; mixed=0
 for q in range(2,13):
  for hs in ((2,2),(2,3),(3,4),(2,2,2),(2,3,5),(3,3,3),(4,5),(1,3,7), (0,2,4)):
   for h in (s.Rational(0),s.Rational(1,3),s.Rational(3,2),s.Rational(7,3),s.Rational(17,4)):
    P=transform(q,(*hs,h));F=squared(P)
    assert all_real_mult(F),(q,hs,h,F)
    if F.count_roots(-s.oo,0)>0 and F.count_roots(0,s.oo)>0:mixed+=1
    checked+=1
 print('PASS',checked,'exact squared-root Sturm profiles, mixed-axis',mixed)
