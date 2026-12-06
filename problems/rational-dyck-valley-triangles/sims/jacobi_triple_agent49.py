"""Exact rational finite exceptions and constants for gcd-three top rows."""
from math import comb,gcd
from fractions import Fraction as F
import sympy as sp
z=sp.symbols('z')
def P(a,c):
    return sum(sp.Rational(comb(a-1,j)*comb(c-1,j),j+1)*z**j for j in range(min(a,c)))
cases=[]
for c in range(2,8):
    for a in range(c,51//c+1):
        if gcd(a,c)!=1: continue
        p=sp.Poly(P(3*a,3*c)+z*P(a,c)*P(2*a,2*c)+z**2*P(a,c)**3/6,z)
        assert p.degree()==3*c-1
        assert p.count_roots(-sp.oo,0)==p.degree()
        assert sp.gcd(p,p.diff()).degree()==0
        cases.append((a,c,p.degree()))
assert len(cases)==31 and max(d for a,c,d in cases)==17
assert F(139,160)**2+F(333,320)**2>F(4,3)**2
assert 1+F(3,2)**2<F(11,6)**2
assert F(3,4)+1/(3*F(7,4))<1
assert F(55,18)**4<52*(6*F(9,10)*F(4,5)*F(3,10))**2
assert F(10,21)/3 < F(3,1)/15
assert F(7,8)>F(9,10)**2
print("PASS: 31 exact squarefree negative-root counts, maximal degree 17, rational constants")
