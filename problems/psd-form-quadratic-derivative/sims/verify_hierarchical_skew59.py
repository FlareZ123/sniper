"""Exact scalar checks for hierarchical strong-skew moment lifts."""
from fractions import Fraction as F
from math import comb
from itertools import product

def B(delta,c,d):
    return 1/(c*(1-delta**2)**2)+delta**2/(2*(1-delta)**2)+delta**2/(2*(1+delta)**2)+delta**2/d

def general(R,delta,c,d,C):
    E=sum(comb(R,k)*delta**(4*(k-1)) for k in range(2,R+1))
    W=R+1+E
    assert 2*c*delta**4<=1
    assert C>=W+c*R*delta**4
    assert 16-W>=max(c,d)*E
    assert C*B(delta,c,d)<1
    print('PASS general',R+1,delta,'total extra',E,'margin',1-C*B(delta,c,d))

general(6,F(1,4),64,16,9)
general(14,F(1,10),64,64,16)

u=F(3,10);c=60;d=64;C=F(71,10)
W=7+12*u**4+8*u**8
assert W<C and c*u**4<=F(1,2)
assert 16-W-d*(W-7)>0 and C*B(u,c,d)<1
assert 1-C*B(u,c,d)==F(9578123,1589952000)
print('PASS diagonal u<=3/10, margin',1-C*B(u,c,d))

# Exact representative rational checks; general identities in proof and Lean.
for u in [F(0),F(1,10),F(1,4),F(3,10),F(-2,7)]:
    l=[1/(1-u*u),-u/(2*(1-u)),u/(2*(1+u)),u]
    for k in range(4):
        assert (-u)**k==l[0]*F(0)**k+l[1]*(1-u)**k+l[2]*(-1-u)**k+l[3]*(k==3)
for r in [F(0),F(1,7),F(1,2),F(9,10),F(1)]:
    l=[1-r*r,(r*r+r)/2,(r*r-r)/2,r**3-r]
    for k in range(4):
        assert r**k==l[0]*F(0)**k+l[1]+l[2]*(-1)**k+l[3]*(k==3)
    assert 1-sum(x*x for x in l)==r*r*(1-r*r)*(1+2*r*r)/2
print('PASS binary interpolation and reserve identities')
