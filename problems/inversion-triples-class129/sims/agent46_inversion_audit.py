#!/usr/bin/env python3
"""Independent exact algebra audit for Class 129 and Class 1953A.
No author diagnostic imported; every assertion is a rational-function identity.
The proofs of convergence, pole orders and succession rules are in the review.
"""
import sympy as S

def zero(x):
    assert S.cancel(x) == 0, S.factor(x)

def same_up_to_scalar(lhs,rhs,vs):
    a=S.Poly(S.together(lhs).as_numer_denom()[0],*vs)
    b=S.Poly(S.together(rhs).as_numer_denom()[0],*vs)
    assert a.monoms()==b.monoms()
    ratio=a.LC()/b.LC()
    assert all(S.cancel(x-ratio*y)==0 for x,y in zip(a.coeffs(),b.coeffs()))

t,s,D,U,G,u,X,WX,WY = S.symbols('t s D U G u X WX WY')
# A recurrence: U = 1-E. Multiply its kernel at x=1 by ts(1-s)
# and substitute the independently summed diagonal recurrence.
rel=((1-s)*(1-t*s)+t*s*s)*((1-1/s)*(D-1)+t*G)-t*s*((1-s)*((1-t-2*t*s)*D+t*U)+t*s*G)
# Two roots give V(X)=(D+rho U)/u, V(Y)=(rho D+U)/u.
rho=u-1; Y=rho*X
VX=G+(1-X)*WX; VY=G+(1-Y)*WY
rel=rel.subs({D:(VX-rho*VY)/(1-rho),U:(VY-rho*VX)/(1-rho),s:u*X,t:rho/(u*(u+rho*X))},simultaneous=True)
want=(u-X)*WX-rho*(u-rho*Y)*WY-(1-rho)*(u*(1-G)+Y)
same_up_to_scalar(rel,want,(WX,WY,G))
print('A diagonal + two-root elimination: PASS')
# B recurrence, after clearing denominators, and s=phi(v).
v,w,Fv,Fw,H=S.symbols('v w Fv Fw H')
rel=(w-v)*(1-w)*(H-1)-t*v*(1-w)*(w*Fw-v*Fv)-t*v*w*(w-v)*(Fv-H)
phi=1/(1-t*v)
want=(1-v*(1-t*v)**2)*Fv-1+v*(1-t*v)-t*v*Fw
same_up_to_scalar(rel.subs(w,phi),want,(H,Fv,Fw))
print('B kernel: PASS')
# Rational maps, reflections, orbit recurrence.
x=lambda a: 1/t-a-1/(t*a)
p=lambda a: a*(1-t*a)
C=lambda a: p(a)-x(a)
zero(x(phi)-(phi-1)*x(v)); zero(phi-x(v)-phi*C(v)); zero(phi-(phi-1)*x(phi)-phi*C(1/t-v)); zero(phi+x(phi)-phi*p(v))
q,z=S.symbols('q z');tq=q/(1+q)**2;K=1+q
V=lambda z:K*(1-z/q)/(1-z)
P=lambda z:(1-z/q)*(1-q*z)/(1-z)**2
CQ=lambda z:1+z*(1-q)**2*(1-q*z)/(q*(q-z)*(1-z)**2)
zero(phi.subs({v:V(z),t:tq},simultaneous=True)-V(q*z)); zero((1/t-v).subs({v:V(z),t:tq},simultaneous=True)-V(1/z))
zero(p(v).subs({v:V(z),t:tq},simultaneous=True)-P(z)); zero(C(v).subs({v:V(z),t:tq},simultaneous=True)-CQ(z))
zero(x(v).subs({v:V(z),t:tq},simultaneous=True)+(1-q)**2*(1+q)*z/(q*q*(1-z/q)*(1-z)))
# Monic polynomial of roots and all factor checks.
poly=z**3-(1+3*q-q*q)*z*z+(q+3-1/q)*z-q
zero(CQ(z)+poly/(q*(1-z/q)*(1-z)**2))
print('Möbius and cubic: PASS')
# Ratios telescoping in first sum, and p(a) factor.
a,jv=S.symbols('a jv') # jv = q^j
xq=lambda z:-(1-q)**2*(1+q)*z/(q*q*(1-z/q)*(1-z))
Delta=S.factor((1-a*jv)/(1-a)*(xq(a*jv)-xq(a*q*jv)))
common=S.factor(Delta*(1-a*jv/q)*(1-a*q*jv)/(jv*(1+a*jv)))
assert jv not in common.free_symbols
zero(P(a*jv)*Delta/common-jv*(1+a*jv)/(1-a*jv)**2)
# Normalized 8phi7 and 6phi5 terms with common R_j stripped.
Nterm=(1-a*a*jv*jv)/(1-a*a)*((1-a)/(1-a*jv))**3*jv
Dterm=(1-a*a*jv*jv)/(1-a*a)*(1-a/q)*(1-a)*(1-a*q)/((1-a*jv/q)*(1-a*jv)*(1-a*q*jv))*jv
Nconst=S.factor(Nterm/(jv*(1+a*jv)/(1-a*jv)**2))
Dconst=S.factor(Dterm/(jv*(1+a*jv)/((1-a*jv/q)*(1-a*q*jv))))
zero(Dconst/Nconst-P(a))
# Quotients of infinite products reduced by shift identities.
zero((1-a)**2/((1-a/q)*(1-a*q))-1/P(a))
zero(P(a)*(1-q)**2/((1-a*q)*(1-q/a))+(1-q)**2*a/(q*(1-a)**2))
print('Orbit weights and finite/infinite product shifts: PASS')
# Inverse-power pole r=q^-2: exact quartic, t and modular nonresonance.
Q=q**4+3*q**3+5*q*q+3*q+1
zero(CQ(q**-2)-Q/((1+q+q*q)*(1+q)**2))
assert S.Poly(Q,q).is_irreducible
assert S.gcd(Q,S.diff(Q,q))==1
assert S.rem(q*q-q*(1+q)**2+(1+q)**4,Q,q)==0
assert Q.subs(q,3)%7==0
r3=pow(3,-2,7);B=(1+3*3-3**2-r3)%7;P3=pow(3,3,7)
assert (B,P3)==(4,6)
assert all((y*y-B*y+P3)%7 for y in range(7))
print('Inverse-power quartic and nonresonance: PASS')
