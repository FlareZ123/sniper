"""Exact diagnostics for descending real steps; proof is analytic."""
import sympy as s
from prism_lattice32 import transform,squared,all_real_mult
n=0
patterns=((2,3),(3,4),(2,2,2),(4,5),(1,3,7),())
small=((s.Rational(4,5),s.Rational(2,5),s.Rational(1,5)),(s.Rational(1),s.Rational(1,2),s.Rational(1,4)),(s.Rational(9,10),s.Rational(1,7),s.Rational(1,21)),(s.Rational(2,3),s.Rational(1,4),s.Rational(1,9),s.Rational(1,20)))
for q in range(2,12):
 for h in patterns:
  for v in small:
   assert all_real_mult(squared(transform(q,h+v))),(q,h,v)
   n+=1
# Pure-imaginary saturation permits any further real steps, not necessarily small.
for q in range(2,9):
 for h in ((9,9),(12,4,3)):
  for v in ((s.Rational(2,3),s.Rational(5,2),s.Rational(7,3)),(s.Rational(13,2),s.Rational(1,2),s.Rational(11,3))):
   assert sum(a-1 for a in h)>=q+len(v)
   F=squared(transform(q,h+v));assert all_real_mult(F)
   assert F.count_roots(0,s.oo)==0,(q,h,v,F)
   n+=1
print('PASS',n,'exact profiles')
