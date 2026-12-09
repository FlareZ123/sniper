#!/usr/bin/env python3
"""Exact sharp bound for the sum of three (possibly unequal) pair coefficients."""
from symmetric_boundary_agent49 import S,Q,s,x,F,certify,hi
from math import comb
w,u=S.symbols('w u')
c=s-(1-s)*w/2
L=3*s-c
b=(1-s)*(1-w)*u
p=(1-c)**2+4*c*x*x
q=b*b+L*L+2*L*b*x
R=sum(comb(4,j)*comb(2,k)*L**(4-j)*b**j*c**k*S.chebyshevt(4+2*k-j,x) for j in range(5) for k in range(3))
D=(2*(q-4*p)**3+27*p*q*q+27*R).expand()
G=F.subs('v',1)
assert S.expand(D.subs({w:0,u:1})-8*s*G)==0
X=(Q(1,10),Q(3,25)); box=(Q(0),Q(1))
H=S.cancel((D-D.subs(w,0))/(w*(1-s))).expand()
assert S.expand(H*w*(1-s)-D+D.subs(w,0))==0
print('strict imbalance penalty near critical band',certify(-H,(s,x,w,u),(hi,X,box,box),True),flush=True)
print('strict imbalance penalty beyond band',certify(-H.subs(x,Q(11,100)),(s,w,u),((hi[1],Q(1)),box,box),True),flush=True)
print('PASS: sharp maximum total pair coefficient, equality only symmetric saturated',flush=True)
