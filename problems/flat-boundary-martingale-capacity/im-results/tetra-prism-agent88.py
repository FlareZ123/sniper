"""Exact symbolic check of the tetrahedral prism construction. Requires sympy."""
import sympy as S
from math import comb
p,s,t,v,q,h,A,B,C,D=S.symbols('p s t v q h A B C D')
R=B+(A-B)*p
T=D+(C-D)*p
U=A*B*T
W=C*D*R
Z=A*B*C*D
H=6*R*T-3*(U+W)+Z
x0=p*(1-A*s-C*t)
x2=R*s
x3=T*t
J=R*T-U*s-W*t
assert S.expand(S.Matrix([x0,x2,x3]).jacobian([p,s,t]).det()-J)==0
assert S.expand(S.Matrix([x0.subs(s,0),x3.subs(s,0)]).jacobian([p,t]).det()-(T-C*D*t))==0
assert S.expand(S.Matrix([x0.subs(t,0),x2.subs(t,0)]).jacobian([p,s]).det()-(R-A*B*s))==0
assert S.expand(-6*J+H-((U-Z)*(6*s-3)+(W-Z)*(6*t-3)+Z*(6*(s+t)-5)))==0
L=h*(1-h)**3/2
assert S.expand(S.diff(L,h,2)-(6*h-3)*(1-h))==0
assert L.subs(h,0)==L.subs(h,1)==0
assert S.diff(L,h).subs(h,0)==S.Rational(1,2)
assert S.diff(L,h).subs(h,1)==0
M=(1-v)*q*(1-q)/2
N=v**2*(1-v)**2/2
assert S.expand(S.diff(M,q,2)+S.diff(N,v,2)-v*(6*v-5))==0
assert S.diff(M,q).subs(q,0)==(1-v)/2
assert S.expand(S.diff(M,q).subs(q,1)+(1-v)/2)==0
assert all(S.diff(N,v).subs(v,i)==0 for i in [0,1])
w0=S.integrate((1-p)*H,(p,0,1))/(B*D)
w1=S.integrate(p*H,(p,0,1))/(A*C)
w2=A*B/2
w3=C*D/2
subs={A:S.Rational(4,5),B:S.Rational(5,6),C:S.Rational(2,3),D:S.Rational(5,7)}
weights=[S.factor(w.subs(subs)) for w in [w0,w1,w2,w3]]
assert weights==list(map(S.Rational,['751/750','703/672','1/3','5/21']))
assert 2*max(weights)<sum(weights)
R=1-C+(C-A)*p
T=1-D+(D-B)*p
alpha=(1-A)*(1-C)
beta=(1-B)*(1-D)
J=R*T-alpha*T*v*q-beta*R*v*(1-q)
assert S.expand(S.integrate(6*v*J*(1-q),(q,0,1))-v*(3*R*T-v*(alpha*T+2*beta*R)))==0
assert S.expand(S.integrate(6*v*J*q,(q,0,1))-v*(3*R*T-v*(2*alpha*T+beta*R)))==0
L0=w0*(T-beta*v)-v*(3*R*T-v*(alpha*T+2*beta*R))
L1=w1*(R-alpha*v)-v*(3*R*T-v*(2*alpha*T+beta*R))
def bern(F):
    P=S.Poly(F.subs(subs),p,v)
    assert P.degree(p)<=2 and P.degree(v)<=2
    return [[sum(P.coeff_monomial(p**i*v**j)*S.Rational(comb(k,i),comb(2,i))*S.Rational(comb(l,j),comb(2,j)) for i in range(k+1) for j in range(l+1)) for l in range(3)] for k in range(3)]
b0,b1=bern(L0),bern(L1)
expected0=[['751/2625','3761/31500','11/3150'],['14269/63000','3721/31500','211/4200'],['751/4500','977/10500','311/6300']]
expected1=[['703/2016','383/2240','17/360'],['703/2520','3217/20160','93/1120'],['703/3360','2507/20160','359/5040']]
assert b0==[list(map(S.Rational,row)) for row in expected0]
assert b1==[list(map(S.Rational,row)) for row in expected1]
assert min(sum(b0,[]))>0 and min(sum(b1,[]))>0
print("PASS: symbolic Jacobians, stress and endpoint loads, exact weights and strictly positive Bernstein tables")
