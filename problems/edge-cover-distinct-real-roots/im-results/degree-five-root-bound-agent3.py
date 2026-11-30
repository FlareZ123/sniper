#!/usr/bin/env python3
"""Exact symbolic expansion checks for the degree-five root theorem."""
import sympy as s
u,v,z,x,w=s.symbols("u v z x w")
P=(u+1)*(u+2)
Q=(v-1)*(v-2)
L=2*u*u+7*u*v-6*u+8*v*v-9*v-2
K=4*u**3+13*u*u*v+8*u*v*v+18*u*v-16*u+2*v**3+16*v-18
t=z/(1+z)
r=u*t/v
A=u*(P-t*Q)/(3*(u+v))
W=r*(-u*(u+2)*(u*u-1)+2*(u*u-u)*A+A*A)-r*r*v*(v-2)*(v*v-1)-2*r*(v*v+v)*A+A*A
assert s.cancel(W*9*(u+v)**2*v/u**2*(1+z)**3-(v*P**2-P*(u+v)*L*z-(u+v)**2*K*z*z-(u+v)**3*(u+2*v)*(2*u+v)*z**3))==0
b=(u*u+u-A)/2
e=(v*v-v+A/r)/2
C=(v-u+1)*(v-u+2)
assert s.cancel(2*((1-u+v)**2-(b+e-u*v+v-u))-(C-(P-t*Q)*(v-u*t)/(3*(u+v)*t)))==0
D=(u+v)*L+v*P
N=s.cancel(((P*D-v*P*Q)*(v*D-u*v*P)-3*(u+v)*v*P*C*D)/(v*P*(u+v)))
coeffs=[
578*x**5+3026*x**4+5763*x**3+4661*x*x+1373*x+99,
1836*x**4+7823*x**3+11547*x*x+6573*x+1019,
2204*x**3+7104*x*x+7181*x+2181,
1250*x*x+2673*x+1361,
332*x+348,32]
assert s.expand(N.subs({u:x+2,v:x+1+w})-sum(c*w**i for i,c in enumerate(coeffs)))==0
assert s.expand(N.subs({u:1,v:2+w})-(32*w**5+336*w**4+1346*w**3+2472*w*w+1934*w+468))==0
assert s.expand((D-u*P).subs({u:x+2,v:x+1}))==34*x**3+110*x*x+97*x+9
for name,expr,strict in [('L',L,False),('K',K,True)]:
    poly=s.Poly(expr.subs({u:x+1,v:w+1}),x,w)
    assert all(c>0 for c in poly.coeffs()), name
    assert (poly.nth(0,0)>0)==strict
    if not strict:
        assert poly.nth(1,0)>0 and poly.nth(0,1)>0
assert s.factor((v*P**2-P*(u+v)*L*z-(u+v)**2*K*z*z-(u+v)**3*(u+2*v)*(2*u+v)*z**3).subs({u:1,v:1}))==-36*(z+1)**2*(2*z-1)
print("All exact symbolic identities and positivity certificates passed.")
