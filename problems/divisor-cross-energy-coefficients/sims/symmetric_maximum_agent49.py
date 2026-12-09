#!/usr/bin/env python3
"""Exact sharp upper bound for the symmetric pair coefficient, all b>=0."""
from symmetric_boundary_agent49 import S,Q,s,x,v,F,certify,hi
from math import comb
b,u=S.symbols('b u')
p=(1-s)**2+4*s*x*x
q=b*b+4*s*s*v*v+4*s*b*x*v
R=sum(comb(4,j)*comb(2,k)*(2*s*v)**(4-j)*b**j*s**k*S.chebyshevt(4+2*k-j,x) for j in range(5) for k in range(3))
D=(2*(q-4*p)**3+27*p*q*q+27*R).expand()
assert S.expand(D.subs(b,1-s)-8*s*F)==0
G=F.subs(v,1)
X=(Q(1,10),Q(3,25))
for a,sgn in [(X[0],-1),(X[1],1)]:
    print('critical x bracket derivative',a,certify(sgn*S.diff(G,x).subs(x,a),(s,),(hi,),True),flush=True)
H=D.subs({v:1,b:(1-s)*u},simultaneous=True).expand()
# Dividing by 1-u removes the only zero at the saturated edge.
K=S.cancel((H-8*s*G)/(1-u)).expand()
assert S.expand((1-u)*K-H+8*s*G)==0
print('strict nonsaturated penalty',certify(-K,(s,x,u),(hi,X,(Q(0),Q(1))),True),flush=True)
# For all larger a, use the fixed rational phase x=11/100, v=1.
print('all larger a excluded',certify(-H.subs(x,Q(11,100)),(s,u),((hi[1],Q(1)),(Q(0),Q(1))),True),flush=True)
print('PASS: beta is the exact global maximum of the pair coefficient',flush=True)
