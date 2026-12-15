#!/usr/bin/env python3
"""Exact scalar regressions for genus-three rank and root-cover reductions.
Not a formal proof of the general algebraic geometry or external theorems."""
import sympy as s
from math import comb
a,x,y,t,z,E=s.symbols('a x y t z E')
f=lambda u:u**4-10*u**2
B=s.prod(a+j for j in range(1,5))/24
assert s.expand(384*B-f(2*a+5)-9)==0
assert s.expand((x*x-5)**2+(y*y-5)**2-f(x)-f(y)-50)==0
for u in [0,s.sqrt(5),-s.sqrt(5)]:
    for v in [0,s.sqrt(5),-s.sqrt(5)]:
        assert s.simplify(f(u)+f(v)) in [0,-25,-50]
assert s.expand((E*z+5*(t*t+1))**2-((E+25)*t**4+50*t*t+E+25)-E*(E*z*z+10*(t*t+1)*z-(t**4+1)))==0
aa,bb,cc,v=s.symbols('aa bb cc v')
X=aa*t*t; Y=aa*t*v
assert s.expand(Y*Y-X*(X*X+bb*X+aa*cc)-aa**2*t*t*(v*v-aa*t**4-bb*t*t-cc))==0
assert s.expand(10**2-4*(-E-25)-4*(E+50))==0
assert s.expand(50**2-4*(E+25)**2+4*E*(E+50))==0
P,Q,T,Z,W=s.symbols('P Q T Z W')
quad=(T-P)*Z*Z+2*Q*Z*W+(T+P)*W*W
assert s.expand(s.discriminant(quad.subs(W,1),Z)-4*(P*P+Q*Q-T*T))==0
r=s.symbols('r')
# evaluation at [r:1] yields normal ((1-r^2)/(1+r^2),2r/(1+r^2),1)
c=(1-r*r)/(1+r*r); u=2*r/(1+r*r)
assert s.cancel(quad.subs({Z:r,W:1})-(1+r*r)*(T+c*P+u*Q))==0
assert s.cancel(c*c+u*u-1)==0
for m in range(1,500):
    assert 2*(m-1)>=m-(m%2)
# Integer budget tests cover both connected and split cases;
# the proof uses the displayed inequalities for all integers.
for g in range(11):
    for D in range(2,101):
        split=(6*D+8*g-8)//(2*D)
        assert split <= (2 if g==0 else 2*g+1)
        for b in range(D+1):
            bound=(6*D+16*g-16+2*b)//(2*D)
            assert bound <= (3 if g==0 else 4*g)
            if g==0 and bound>=3:
                assert b>=8 and D>=8
for g in range(11):
    for d in range(1,101):
        assert (4*d+4*g-4)//(2*d)<=(1 if g==0 else 2*g)
print('PASS: binomial, critical levels, quotient and isogeny identities, tangent discriminant, and exact ramification budgets')
