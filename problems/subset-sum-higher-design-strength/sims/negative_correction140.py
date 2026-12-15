"""Exact arithmetic support for the negative correction and uniform exponent."""
from fractions import Fraction as R
for j in range(1,501):
    alpha=-12+R(36,2*j-1); T=18-R(12,j); beta=3*alpha+T
    assert beta==-R(6*(6*j*j-17*j-2),j*(2*j-1))
    assert R(2,5)<=abs(beta)<=78
    if j>=3: assert beta<=-R(2,5)
for t in range(501):
    j=3+t
    assert 176*j*j-508*j-60==548*t+176*t*t
for s in (1,5,100,1001):
    for e in (1,3,7):
        for ell in (1,2,11):
            for h in (1,7,23):
                for r in (41,101,10003):
                    a=-h; C=4*e-2*s; L=2*s-e
                    F=s*(r-ell)-h; Q=R(r*r-F,ell)
                    A1=C*r+L*ell+2*h; N=8*r-ell-2*s
                    # Under K=-12h the following two residuals are equal.
                    B=-12*ell*s*s+s*(24*e*ell+18*ell*ell-12*h)-12*e*ell*ell+16*h*ell
                    G=12*s*s*ell*ell+s*(-30*e*ell*ell-2*ell**3+24*h*ell)+e*ell**3-32*e*h*ell+12*h*h-2*h*ell*ell
                    assert 12*h*r*r+B*r+G==ell*(A1*N-(8*C*ell-12*h)*Q)
                    assert G+ell*B+12*h*ell*ell==2*ell*s*(-3*e*ell+8*ell*ell+6*h)-11*e*ell**3-32*e*h*ell+12*h*h+26*h*ell*ell
z=R(98,100)
assert 6+R(1,10)+R(28,100)<7
assert R(225,100)/z**4<3
assert R(107,100)/z+R(115,1000)/z**3+2+R(450,100)+R(3,100)<10
assert R(1,2)-R(3,100)/z**2-R(1,1000)>R(1,4)
assert 1/z+R(1,1000)<2
assert 32+R(2,100)+16+R(32,100)+R(404,100)+R(8,100)<53
assert (144/z**2+18/z)*R(17,10)+R(293)/z<1000
assert R(80,100000)<R(1,200)
assert R(36,199)<R(181,1000)
assert R(18*20*17,10)/z<625
assert R(216*17,10)/z**2<383
assert 625+383+60+1360<2500
assert 180+602+14<1000
assert 24+24+1<1000
assert 7**9>64*200000
assert 100**5>200*158**3
print("PASS: exact negative correction quotient identities, quadratic resonance, and listed rational margins")
