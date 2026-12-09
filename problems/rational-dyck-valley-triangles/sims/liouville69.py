#!/usr/bin/env python3
"""Independent exact reconstruction of Liouville polynomial certificate.
Requires SymPy. All reported bounds are exact rationals.
"""
import sympy as S
from math import comb
from fractions import Fraction as F
X,e=S.symbols('X e')
r=-(1-e*X)*(3-(8-e)*X+4*e*X**2)/(4*X*(1-X)**3)
D=-4*r
PD=S.Poly(S.cancel(-X**2*(1-X)**4*S.diff(D,X)),X,e)
f2=(1-X)/(1-e*X)**2
PN=S.Poly(S.cancel((12*X*S.diff(D,X)**2-4*D**3*f2)*X*(1-X)**8/16),X,e)
FL=1+(e-S.Rational(1,2))*X/3-(1-e)*(e+S.Rational(1,2))*X**2/(5*(1-e*X))
T2=(1-X)**3/(X*(3-2*e-e*X)**2)
PG=S.Poly(S.cancel((S.Rational(1,3)-(r+3/(4*X*FL**2))*T2)*12*(e*X+2*e-3)**2*(4*e**2*X**2-2*e*X**2+20*e*X+3*X**2+5*X-30)**2),X,e)

def bern_min(poly,i,m,j,n):
    p=S.Poly(poly.as_expr().subs({X:(X+i)/m,e:(e+j)/n},simultaneous=True),X,e)
    terms=[(a,b,F(int(q.p),int(q.q))) for (a,b),q in p.terms()]
    d,f=poly.degree(X),poly.degree(e)
    coeffs=[sum(q*F(comb(k,a),comb(d,a))*F(comb(l,b),comb(f,b)) for a,b,q in terms if a<=k and b<=l) for k in range(d+1) for l in range(f+1)]
    return min(coeffs)

for name,p,m,n in [('PD',PD,1,1),('PN',PN,4,1),('PG',PG,4,4)]:
    b=[bern_min(p,i,m,j,n) for i in range(m) for j in range(n)]
    print(name,'bidegree',p.degree(X),p.degree(e),'minima',[str(q) for q in b]);assert all(q>=0 for q in b)
print('PASS all 21 cells')
