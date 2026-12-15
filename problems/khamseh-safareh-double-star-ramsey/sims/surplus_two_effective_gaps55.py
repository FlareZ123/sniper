#!/usr/bin/env python3
"""Exact finite interval-gap arithmetic for the 18-class surplus-two proof.
No optimizer or floating-point arithmetic is used.
"""
from fractions import Fraction
from math import lcm

def endpoints(Q, d1, d2, cutoff=200):
    s = 16-Q
    L = lcm(d1,d2,s)
    m,n = L//d1,L//d2
    assert L % s == 0
    low,up = [(0,1,0)],[(0,1,0)]
    for T in (L//s, 2*L//s):
        for b in range(0,T+1,n):
            for a in range((T//m+1)*m,b+cutoff,m):
                low.append((T-b,a-b,T))
        for a in range(0,T+1,m):
            for b in range((T//n+1)*n,a+cutoff,n):
                up.append((T-a,b-a,T))
    for k in range(1,cutoff):
        if k*d2+d1<cutoff:
            low.append((d1,k*d2+d1,0))
        if k*d1+d2<cutoff:
            up.append((d2,k*d1+d2,0))
    return low,up

expected = {
    (13,1,4):(131,325,42516,366),
    (13,2,3):(396,393,155598,372),
    (14,1,3):(262,490,128338,246),
    (14,2,2):(1090,1090,1188065,229),
    (15,1,2):(887,1185,1050970,120),
}
# Universal tail, caps, integer margin and objective-gap checks.
assert Fraction(1)-Fraction(8,200)-Fraction(8,9) > Fraction(8,124)*(1+Fraction(1,200))
assert Fraction(8,2501)/(Fraction(1,2)-Fraction(8,2501)) < Fraction(1,72)
assert Fraction(8,124) < Fraction(1,3)
assert Fraction(1,250)>Fraction(8,2501)
assert 16**2*10<51**2
for (Q,d1,d2), record in expected.items():
    assert d1+d2==18-Q
    D=125*(16-Q)-1
    low,up=endpoints(Q,d1,d2)
    for a,d,t in low+up:
        assert 0<=a<d<200 and a<=8 and 0<=t<=8
    pairs=0
    min_slack=None
    for a,d,t in low:
        for b,e,u in up:
            gap=d*e-a*e-b*d
            if gap<=0:
                continue
            pairs+=1
            slack=D*gap-t*e-u*d
            assert slack>=0,(Q,d1,d2,a,d,t,b,e,u,slack)
            min_slack=slack if min_slack is None else min(min_slack,slack)
    out=(len(low),len(up),pairs,min_slack)
    assert out==record,(Q,d1,d2,out,record)
    print(Q,d1,d2, "lower/upper/pairs/min_slack", *out)
for Q,E,w in [(13,5,Fraction(1,4)),(14,4,Fraction(1,5)),(15,3,Fraction(1,7))]:
    star=Fraction(16-Q,2)
    for r in (Fraction(1,2),Fraction(1)):
        ratio=r*E/star
        smallest=ratio.numerator//ratio.denominator+1
        assert smallest*w>=r
    assert E*w<star-Fraction(8,2501)
print("PASS: effective interval gap, caps/tail, one-variable, and determinant arithmetic")
