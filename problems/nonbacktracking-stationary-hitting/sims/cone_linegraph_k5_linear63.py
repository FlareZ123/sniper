#!/usr/bin/env python3
"""Exact scalar certificate for the all-order L(K5), b=4 obstruction.

Standard library only. The universal graph argument is the dense odd-field
residue theorem; this reconstructs the rational identities used by it.
"""
from math import gcd
from cone_half_ray_complete63 import R, F, evaluate

d=R((0,1));p=d-3;a=p-1
X,u,b,q=10,3,4,5
Y=X*a/b;v0=p*q/u;e=v0+q
t,w,v,h=1/(X+Y),1/d,1/e,X/(X+Y)
eta=1/(h*d+(1-h)*e)
Gi,Go=1/(1-t-w),1/(1-t-v)
ci,co,c=1/(1-2*w),1/(1-2*v),1/(1-w-v)
A0=(1-2*t)*t/(1+eta)
U,W=A0+(w-t)**2,A0+(v-t)**2
D=(1-t-w)*(w+t-2*t*eta/(1+eta))
Q=(1-t-w)*(h+(1-h)*w/(1-t))
Lam=Gi+(u+1)*ci+a*c;x=Lam/ci
original=dict(Gi=Gi,Go=Go,ci=ci,co=co,c=c,U=U,D=D,Q=Q,W=W,x=x)
expected=dict(Gi=5*d/(5*d-7),Go=d/(d-1),ci=d/(d-2),
              co=5*d/(5*d-6),c=5*d/(5*d-8),
              U=(50*d**2-75*d+19)/(125*d**2*(d-1)),
              D=(175*d**2-480*d+329)/(125*d**2*(d-1)),
              W=(50*d**2-115*d+59)/(125*d**2*(d-1)),
              Q=(5*d-7)*(25*d-28)/(5*d**2*(5*d-2)),
              x=(25*d**3-60*d**2+20*d+24)/((5*d-7)*(5*d-8)))
for key in original:
    assert (original[key]-expected[key]).n==(0,),key
assert evaluate((19,-75,50),1)==-6
assert evaluate((329,-480,175),1)==24
assert evaluate((59,-115,50),1)==-6
assert x.at(1)==F(3,2)
assert (v0-(5*d-15)/3).n==(0,)
# Affine identities verify the margin for every n>=1, not a sampled range.
n=R((0,1))
for epsilon in [0,1]:
    lower=2*n+(-n-epsilon)
    actual=-n-3*epsilon
    assert (lower-actual-(2*n+2*epsilon)).n==(0,)
    assert 1+2*epsilon>0 and 2+2*epsilon>0
assert [b0 for b0 in range(1,10) if 30>b0*(b0+1)]==[1,2,3,4]
assert gcd(3//gcd(3,10),3//gcd(3,4))==3
print('PASS: ten original scalar identities, exact pole residues, and universal strict margin')
print('Scope: every opposite order for L(K5), b=4; complete L(K5) corollary uses b=1,2 theorems')
