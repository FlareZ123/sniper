"""Rational certificate for 3-piercing ratio R*=3+2*sqrt(3).
The accompanying analytic proof handles delta<=2/sqrt(3)-1 and
cos(phi)>=19/20. This certifies the two remaining compact regions.
No external dependencies; every decision uses Fraction arithmetic.
"""
from fractions import Fraction as Q
from math import isqrt

SCALE=10**12
RU=Q(6464101616,10**9)
TLO=Q(154700538,10**9)
THI=Q(154700539,10**9)
assert RU>3 and (RU-3)**2>12 and RU<7
assert 3*(1+TLO)**2<4<3*(1+THI)**2

def sqrt_down(x):
    assert x>=0
    return Q(isqrt(x.numerator*SCALE*SCALE//x.denominator),SCALE)

def sqrt_up(x):
    y=sqrt_down(x)
    return y if y*y==x else y+Q(1,SCALE)

def acos_low(x):
    # arccos(x)=2 arcsin(sqrt((1-x)/2)); positive Taylor terms.
    assert 0<=x<=1
    z=sqrt_down((1-x)/2)
    return 2*(z+z**3/6+3*z**5/40+5*z**7/112)

def grid(lo,hi,n):
    return [lo+(hi-lo)*Q(i,n) for i in range(n+1)]

def EF(d0,t,r1):
    E=acos_low(RU/(RU+d0))
    P=(1-(t+d0)/(2*(RU+d0)))*(1-(t+d0)/(2*(r1+t)))
    assert 0<P<1
    F=acos_low(sqrt_up(P))
    return 2*E+2*F

# Moderate delta, radius of piercing triangle a=3/4.
def region1(n):
    a=Q(3,4)
    ds=grid(TLO,Q(2,5),n)
    rs=grid(Q(1),RU,n)
    bounds=[]; skipped=0
    for r0,r1 in zip(rs,rs[1:]):
        t=max(Q(0),a/2+sqrt_down(r0*r0-3*a*a/4)-r0)
        for d0,d1 in zip(ds,ds[1:]):
            if t>d1:
                skipped+=1
                continue
            H=((r0+d1)**2+a*a-r0*r0)/(2*a*(r0+d1))
            assert 0<H<1
            bounds.append(EF(d0,t,r1)+acos_low(H))
    m=min(bounds)
    assert m>Q(44,21), (n,float(m))
    print('moderate:',len(bounds),'nontrivial;',skipped,'excluded; lower bound',float(m))

# Large delta and q=cos(phi)<=19/20, piercing radius a=1.
# t>2q-1, and r<=RU. Bound the exact angular sum 2E+2F+phi.
def region2(n):
    ds=grid(Q(2,5),Q(1),n)
    qs=grid(Q(1,2),Q(19,20),n)
    bounds=[]; skipped=0
    for q0,q1 in zip(qs,qs[1:]):
        t=2*q0-1
        for d0,d1 in zip(ds,ds[1:]):
            if t>d1:
                skipped+=1
                continue
            bounds.append(EF(d0,t,RU)+acos_low(q1))
    m=min(bounds)
    assert m>Q(44,21), (n,float(m))
    print('large:',len(bounds),'nontrivial;',skipped,'excluded; lower bound',float(m))

if __name__=='__main__':
    region1(50)
    region2(100)
    print('PASS: all nontrivial rational rectangles imply angular sum > 44/21 > 2*pi/3')
