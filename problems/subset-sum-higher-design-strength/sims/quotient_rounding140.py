"""Exact support checks for A140 double rounding. Artificial profiles only."""
from fractions import Fraction as F
from itertools import product

count=0
for r,ell,e,j,Q in product(range(2,20),range(1,8),range(1,5),range(1,8),range(1,17)):
    s=e*j
    FF=r*r-ell*Q
    a=FF-s*(r-ell)
    z=F(FF,r*r)
    X=F(r,s*ell)
    Z=F(ell,1)/X
    C,L,T0=4*e-2*s,2*s-e,2*s*s-8*e*s+8*a
    A1=C*r+L*ell-2*a
    B2=7*s*ell-T0
    assert 1-z!=0
    exact=F(A1*B2,Q)
    expansion=(7*C*Z+(7*L*Z-C*T0)/(s*X)-F(14*a,s)/X**2-F(L*T0,s*s)/X**2+F(2*a*T0,s*s*ell)/X**2)/(1-z)
    assert exact==expansion
    Z1=F(L,6)+F(23*a,18*s)
    J1=7*C*Z1+(F(7*L*a,3)-C*T0)/s
    assert J1==F(3*C*s*(2*s+41*e)+a*(50*s+26*e),18*s)
    count+=1

# Strict bounds are checked in rational arithmetic.
z=F(99,100)
assert (F(144,100)+F(425,1000))/z<2
assert 6*F(17,10)/z**2<11
assert F(23,2)*3*F(17,10)/(100*z**3)<1
assert F(17,10)/(8*z)<1
assert 1/z**2<2
assert F(25*44,3)<367
assert 225*F(5,4)/z**4<300
assert 2+11+1+1+2+367<500
assert F(1,3)+F(500,300)==2
assert F(115,24)+F(500,300)<7
assert F(23,6)*2+F(500,3)<200
assert F(23,6)*7+F(500,3)<200
assert 2800+28+12+6<3000
assert 2800+98+14+16+8<3000
assert 5*F(17,10)*44==374
assert 15*F(17,10)/4+5*F(17,10)*F(44,100)<11
assert F(3000+385,1)/z<4000
assert F(2*43,6)<15
assert F(76,18)<5
K=200000
assert F(20,K)+F(8000,K*K)<F(1,3)
assert F(8000,K)==F(1,25)<F(1,18)
assert 3*F(1,3)*2/F(88,3)==F(3,44)
assert 3*F(47,3)/25==F(47,25)<2
assert K*F(3,44)>520
assert K*88==17600000<65**4
assert 2*158**2<15**4
assert F(27,2)*65<878
for m,expected in [(2,28),(3,36)]:
    j=m*m
    a=j*(7*m-2*j+1)
    assert a==expected
    resonance=F(3*j*(j-2)*(2*j+41),25*j+13)
    assert a!=resonance
    print("zero resultant mismatch",j,a,resonance)
print(f"PASS: {count} artificial quotient identities and exact uniform rounding margins")
