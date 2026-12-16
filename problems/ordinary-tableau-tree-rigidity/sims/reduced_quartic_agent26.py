#!/usr/bin/env python3
"""Replay exact reduced-quartic residual identities, no empirical fitting.

Uses the stable central class-polynomial engine at blob
1951255dc74f4fe141e96e6c34a0a0efa49cc5d2; its support-degree proof is
in constructive-census-agent26.md. Requires Python 3 and sympy.
"""
from math import comb
import sympy as sp
from central_census_agent26 import build, check_residual

n,C,K,G=build(12)
check_residual(n,C,G)
p,q=C[:2]
d,E,L,c,t=sp.symbols('d E L c t')
F=1+E*t*t+L*t**3+c*t**4
R=sp.series(-d*t**4/F-d**3*t**12/(12*F**3),t,0,13).removeO().expand()
D={0:sp.Integer(0)}
for i in range(1,len(C)+1):
    r=i+1
    D[i]=sp.expand(-R.coeff(t,r)-sum(
        sp.Rational(comb(r,h),2**(h-1)*r)*D[r-h]
        for h in range(3,r+1,2)))
assert D[3]==d and D[4]==0
assert sp.expand(D[5]-(-E-sp.Rational(5,6))*d)==0
assert sp.expand(D[6]+L*d)==0
assert sp.expand(D[8]-L*(2*E+sp.Rational(7,3))*d)==0
base={L:-16*p,E:sp.Rational(639,2)-4*n,
      q:n*n/2-sp.Rational(95,6)*n+7416,C[2]:(2*n+41)*p}
D={i:sp.expand(v.subs(base)) for i,v in D.items()}
plus={x:x+D[i+1]/2 for i,x in enumerate(C)}
minus={x:x-D[i+1]/2 for i,x in enumerate(C)}
def residual(m):
    return sp.expand((G[m].xreplace(plus)-G[m].xreplace(minus)).subs(base))
for m in range(7,11):
    assert residual(m)==0,m
r11=8*(29*p*n*n+2531*p*n-392088*p-6*C[4])
r12=sp.Rational(2,3)*(136*p**3-60*p*C[3]+912*p*c+388*p*n**3+
        27360*p*n*n-3470080*p*n+157977013*p-72*C[4]*n-210*C[4])
assert sp.expand(residual(11)-d*r11)==0
assert sp.expand(residual(12)-d*r12)==0
C5=sp.solve(r11,C[4])[0]
C4=sp.solve(r12.subs(C[4],C5),C[3])[0]
assert sp.expand(60*C4-(136*p*p+912*c+40*n**3-4027*n*n+
            1146391*n+171700093))==0
print('Reduced-quartic exact g11/g12 identities and elimination: PASS')
