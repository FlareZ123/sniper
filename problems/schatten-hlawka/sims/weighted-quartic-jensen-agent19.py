#!/usr/bin/env python3
"""Exact polynomial certificate for weighted Schatten-4 Jensen inequality.
Requires SymPy. All checks use integer/rational polynomial arithmetic.
No sampling, numerical optimization, or solver tolerances.
"""
from itertools import combinations
import sympy as s

a,b,c,x,y = s.symbols('a b c x y')
A=(a,b,c); H=(0,x,x+y); W=a+b+c
pairs=list(combinations(range(3),2)); Ws=[A[i]+A[j] for i,j in pairs]
# R/(a'b'c') with normalized weights a'=a/W etc. and ordered scalars
# h=(0,x,x+y), multiplied by 12 W prod_{i<j}(A_i+A_j)^3.
N=0
for p,(i,j) in enumerate(pairs):
    k=3-i-j; w=Ws[p]; delta=A[j]-A[i]
    d=H[i]-H[j]; E=w*H[k]-A[i]*H[i]-A[j]*H[j]
    numerator=d**2*(W**2*(3*w**2+delta**2)*d**2
                    +4*W*w*delta*d*E-4*w*(3*W-w)*E**2)
    N += numerator*s.prod(Ws[q]**3 for q in range(3) if q!=p)
N=s.Poly(N,a,b,c,x,y).as_expr()
P=s.Poly(N,b)
assert P.degree()==8
for j in range(2,9):
    assert all(v>=0 for v in s.Poly(P.coeff_monomial(b**j),a,c,x,y).coeffs())
const=4*a**2*c**2*(a+c)**2*(c*x-a*y)**2*(a**2*y**2+2*a*c*(x*x+x*y+y*y)+c**2*x**2)
assert s.expand(P.coeff_monomial(1)-const)==0
C=P.coeff_monomial(b)
assert s.expand(C-C.subs({a:c,c:a,x:y,y:x}, simultaneous=True))==0
u,v,z,t=s.symbols('u v z t')
Q=s.Poly(C.subs({a:u+v,c:u,x:z,y:z+t},simultaneous=True),u,v,z,t)
assert all(v>=0 for v in Q.coeffs())
Q=s.Poly(C.subs({a:u+v,c:u,x:z+t,y:z},simultaneous=True),u,v,z,t)
assert {m:v for m,v in Q.terms() if v<0}=={(4,5,1,3):-144,(3,6,1,3):-32}
G1=16*u**4*v**5*t**4-144*u**4*v**5*z*t**3+456*u**4*v**5*z**2*t**2
G2=16*u**4*v**5*t**4-32*u**3*v**6*z*t**3+24*u**2*v**7*z**2*t**2
assert 144**2<=4*16*456 and 32**2<=4*16*24
assert all(v>=0 for v in s.Poly(Q.as_expr()-G1-G2,u,v,z,t).coeffs())
# Cleared-denominator identity for generic scalar triple.
r=s.symbols('r'); HH=(r,r+x,r+x+y)
prod=s.prod(w**3 for w in Ws)
identity=12*W**3*prod*sum(A[i]*HH[i]**4 for i in range(3))
identity+=12*prod*sum(A[i]*HH[i] for i in range(3))**4
for p,(i,j) in enumerate(pairs):
    k=3-i-j; w=Ws[p]; delta=A[j]-A[i]
    hnum=A[i]*HH[i]+A[j]*HH[j]; d=HH[i]-HH[j]
    E=w*HH[k]-hnum; Lnum=3*W*hnum+W*delta*d-w*E
    other=s.prod(Ws[q]**3 for q in range(3) if q!=p)
    identity-=12*W**3*other*hnum**4+8*a*b*c*other*d*d*Lnum**2
identity-=a*b*c*N
assert s.Poly(identity,a,b,c,r,x,y).is_zero
print('PASS: exact decomposition and global residual positivity; all weight/gap order cases.')
