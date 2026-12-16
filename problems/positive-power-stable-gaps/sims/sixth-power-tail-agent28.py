#!/usr/bin/env python3
# Exact rational arithmetic for constants in the effective 55-sixth-power proof.
from fractions import Fraction as F
from math import gcd,isqrt,factorial,ceil
s,t,L,x0=55,19,17,2720
rho,theta,delta,lam=F(5,6),F(89,100),F(22,1000),F(3,4)
assert s==2*t+L
# Simple rational upper bounds to positive rational powers.
def up_pow(x, e, scale=10**8):
    x,e=F(x),F(e)
    if e.denominator==1: return x**e.numerator
    p=x**e.numerator; d=e.denominator
    hi,lo=1,0
    v=p*scale**d
    while hi**d<=v: hi*=2
    while hi-lo>1:
        m=(hi+lo)//2
        if m**d<=v:lo=m
        else:hi=m
    return F(hi,scale)

primes=[n for n in range(2,1001) if all(n%d for d in range(2,isqrt(n)+1))]
def bp(p):
    if p==2:return [F(0),F(3,4),F(37,40)]+[F(1,2)]*3
    if p==3:return [F(3,5),F(19,20)]+[F(1,3)]*4
    if p==7:b=F(477,500)
    elif p in (13,19):b=F(9,10)
    else:
        b=min(1,F(gcd(6,p-1)-1)*10**6/isqrt(p*10**12))
    return [b]+[F(1,p)]*5

def B(p,r,l):
    e=6*(l+1)-r
    assert e<0
    den=1-up_pow(p,e)
    assert den>0
    return sum(up_pow(p,h*(l+1))*b**r for h,b in enumerate(bp(p),1))/den

def tail(r,l):
    a=F(r,2)-l-2;b=r-6*(l+1)-1
    assert min(a,b)>0
    # replacing negative exponents by their ceiling only enlarges terms
    v=2*(5**r*F(1000)**ceil(-a)/a+5*F(1000)**ceil(-b)/b)
    assert 0<v<1
    return v

def C(r,l):
    # Avoid huge fractions: product of rounded-up factors is itself upper bound.
    v=F(1);sc=10**18
    for p in primes:v*=F(ceil((1+B(p,r,l))*sc),sc)
    return ceil(v/(1-tail(r,l)))

def S(s):
    v=F(1);sc=10**18
    for p in primes:
        z=1-B(p,s,0); assert z>0,(p,float(z));v*=F((z*sc).__floor__(),sc)
    return v*(1-tail(s,0))

r=L-1
C1,C2,SL=C(r,0),C(L,lam),S(s)
print('C bounds:',C1,C2,'S lower:',float(SL))
assert C1<=32285 and C2<=59935904509
assert SL>F(1625,10000)
# For all x>=x0, A exp(-B x) <= A*(2.718281)^(-floor(B*x0)).
def expupper(B):
    assert B>0
    return F(1000000,2718281)**int(B*x0)
def V(r):return F(5,4)**r * 2/(F(r,6)-1)
# Elementary Taylor checks for the stated rational complete-sum bounds.
e10=sum(F(1,factorial(i)) for i in range(11))
assert F(2718281,10**6)<e10 and e10+F(12,11*factorial(11))<F(2718282,10**6)
pilow=F(314,100)
cosup=lambda x:1-x*x/2+x**4/24
sinlow=lambda x:x-x**3/6
assert cosup(pilow/8)<F(37,40)
assert 5+4*cosup(2*pilow/9)<9*F(19,20)**2
assert 37+12*cosup(2*pilow/7)<49*F(477,500)**2
assert 1+12*cosup(2*pilow/13)<13*F(9,10)
assert sinlow(5*pilow/19)>F(73,100)
assert 36*(9-4*F(73,100)**2)<(19*F(9,10)-1)**2
assert (F(4,3)**6)/(1-F(1,4)**6)<6
assert 2*F(2,3)**6/(1-F(1,4)**6)<F(1,4)
assert F(36,91)+F(10**6,2718282)>F(3,4)
assert lam<=F(L,6)-1 and delta<theta
# Finite bridge from the small DP to the large bitset interval.
l0,r0,cap=774712,2000000,38
for b in (11,13,16,21,28,39,58):
    assert 6*b**5<=r0-l0+1
    r0+=b**6-1;cap+=1
assert r0==42180468309 and cap==45
assert r0>=6720291839
# Weyl coefficient and interval constraints
assert (2**31)**2*192*4 < factorial(24)
assert 5*2**31*expupper(1-theta/2)<1
assert rho**(t-1)*x0>10
assert F(27,10)**int(rho**(t-1)*x0) > 400*F(5,3)**6
# Minor arcs: use monotonicity of polynomial times decaying exponential.
Bminor=L*theta/64-6*rho**t
assert Bminor>F(3*L,8*x0)
minor=F(5,3)**(6*t)*up_pow(5*x0+24,F(3*L,8))*expupper(Bminor)
broad=4*V(L)*C2*expupper(lam*delta)
broadE=2880*(L+1)**L*10**(4*L)*expupper(L*(1-theta)-2*theta)
major=60*s*F(5,3)**6*V(r)*C1*expupper(rho**(t-1)-delta)
majorE=40*s*F(5,3)**6*(r+1)**r*20**r*expupper(rho**(t-1)-3*delta+r*(1-delta))
J=F(3,4)**(L+ceil(F(L,6)))/(1+factorial(ceil(F(L,6))))
for n,e in zip(('minor','broad+completion','broad error','major','major error'),(minor,broad,broadE,major,majorE)):
    print(n,float(e));assert e<J*SL/5
assert J*SL>F(736,10000000)
print('main lower bound',float(J*SL))
# First exact ascent steps from the 15-term seed.
w=3279708162
for i in range(5):
    lo,hi=0,1
    while 6*hi**5<=w:hi*=2
    while hi-lo>1:
        b=(hi+lo)//2
        if 6*b**5<=w:lo=b
        else:hi=b
    w+=lo**6-1
    print('ascent',i+1,lo,w)
# w>e^38.62, then z=(w/6)^(1/5)>600.
# Directly certify e^38.62 < w with e<2.718282, raising to 100.
assert F(2718282,10**6)**3862 < w**100
assert w>6*600**5
# C<10.81; equivalently 6^6 (100/99)^5 < exp(10.81).
assert (6**6*F(100,99)**5)**100 < F(2718281,10**6)**1081
# Conservative width logarithm, after s-15 steps.
assert F(3862-1081,100)*F(6,5)**(s-15-5) > 6*x0+12
print('PASS: all numerical inequalities; width log >',float(F(3862-1081,100)*F(6,5)**(s-15-5)))
