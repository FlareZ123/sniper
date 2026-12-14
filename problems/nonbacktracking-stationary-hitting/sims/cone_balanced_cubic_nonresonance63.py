#!/usr/bin/env python3
"""Symbolic certificate for all rational balanced cubic degree ratios.

Reconstructs original Green scalars, verifies all eleven generic
resultant identities, and checks the exhaustive rational-root lists.
There is no finite ratio cutoff or numerical root calculation.
"""
import json
from math import gcd
import sympy as S

u,q=S.symbols("u q")
B=1+q; A=q*B
X=u+4; p=q*u; d=B*u; e=A*u
t=1/(2*X); w=1/d; wo=1/e
eta=2/(B**2*u)
Gi=1/(1-t-w); Go=1/(1-t-wo)
ci=1/(1-2*w); co=1/(1-2*wo); c=1/(1-w-wo)
A0=(1-2*t)*t/(1+eta)
U=A0+(w-t)**2
D=(1-t-w)*(w+t-2*t*eta/(1+eta))
Q=(1-t-w)*(S.Rational(1,2)+w/(2*(1-t)))
W=A0+(wo-t)**2
Lam=Gi+(u+1)*ci+(p-1)*c
assert S.cancel((p-1)*c-q*u)==0
J=2*A*u**2+(7*A-2)*u-8
Ji=2*B*u**2+(7*B-2)*u-8
M=B**2*u+2
Gn=2*A*u*(u+4)
dc=q*u-1; dco=A*u-2; nci=B*u; dci=B*u-2
dU=4*B**2*u**2*(u+4)**2*M
dD=dU
dQ=4*B**2*u**2*(u+4)*(2*u+7)
nW=2*q**2*B**4*u**3*(u+3)+((2-A)*u+8)**2*M
dW=4*q**2*B**2*u**2*(u+4)**2*M
nL=u*(2*B*(u+4)*(B*u-2)+(B**2*u+1-q)*Ji)
nLc=u*(2*B*(u+4)*(B*u-2)+(B**2*u-2*q)*Ji)
dL=Ji*(B*u-2)
for original,ratio in [(Go,Gn/J),(c,q*u/dc),(co,A*u/dco),(ci,nci/dci),
                        (W,nW/dW),(Lam,nL/dL),(Lam-ci,nLc/dL)]:
    assert S.cancel(original-ratio)==0
for original,denominator in [(U,dU),(D,dD),(Q,dQ)]:
    numerator=S.cancel(original*denominator)
    assert S.fraction(numerator)[1]==1
    S.Poly(numerator,u,q,domain=S.ZZ)

T2=3*q**2+3*q+2
T3=11*q**3+26*q**2+13*q+2
V2=5*q**2+2*q+1
P2=7*q**2+7*q-6
P4=7*q**4+20*q**3-q**2-8*q-2
P5=9*q**5+58*q**4+74*q**3-36*q**2-35*q-6
rows=[
    ("Gn",Gn,-128*q**3*B**3),
    ("dc",dc,q**2*(7*q+1)),
    ("dco",dco,2*q*B*T2),
    ("nci",nci,-8*B**2),
    ("dci",dci,2*B*P2),
    ("dU",dU,-32768*q**2*B**7*T3),
    ("dD",dD,-32768*q**2*B**7*T3),
    ("dQ",dQ,-16384*q*B**5),
    ("nW",nW,2048*q**4*B**4*T2*V2),
    ("nL",nL,-256*B**3*P5),
    ("nLc",nLc,-1024*B**3*P4),
]
for name,f,expected in rows:
    resultant=S.resultant(J,S.expand(f),u)
    assert S.expand(resultant-expected)==0,name

assert S.discriminant(P2,q)==217
assert 14*14<217<15*15

def possible_rational_roots(poly):
    P=S.Poly(poly,q,domain=S.ZZ)
    candidates={S.Rational(num,den) for num in S.divisors(abs(P.TC()))
                for den in S.divisors(abs(P.LC())) if 0<num<den}
    return sorted(candidates)

assert possible_rational_roots(P4)==[S.Rational(1,7),S.Rational(2,7)]
assert possible_rational_roots(P5)==[S.Rational(1,9),S.Rational(2,9),
                                    S.Rational(1,3),S.Rational(2,3)]
values4=[S.factor(P4.subs(q,v)) for v in possible_rational_roots(P4)]
values5=[S.factor(P5.subs(q,v)) for v in possible_rational_roots(P5)]
assert values4==[-S.Rational(152,49),-S.Rational(1322,343)]
assert values5==[-S.Rational(67072,6561),-S.Rational(31924,2187),
                 -S.Rational(1472,81),-S.Rational(872,81)]
assert all(v!=0 for v in values4+values5)

# Independent low-degree explanations at a zero of J.
assert S.expand(J-q*Ji+2*(1-q)*(u+4))==0
assert S.cancel(J.subs(u,(q*q+4*q-1)/B**2)-P5/B**3)==0
assert S.cancel(J.subs(u,4*q/B**2)-4*P4/B**3)==0
assert S.expand(J.subs(u,-3)+3*A+2)==0
assert S.cancel((1+3*q)**2*J.subs(u,-(4+10*q)/(1+3*q))
                +2*q*q*(1+2*q+5*q*q))==0

def vanishes_mod_J(expression):
    numerator=S.fraction(S.cancel(expression))[0]
    remainder=S.rem(numerator,J,u)
    assert S.cancel(remainder)==0

vanishes_mod_J(Lam-u*(B**2*u+1-4*q-q*q)/((1-q)*(B*u-2)))
vanishes_mod_J(Lam-ci-u*(B**2*u-4*q)/((1-q)*(B*u-2)))
vanishes_mod_J(W-(u+3)*((1+3*q)*u+4+10*q)/(q*(u+4)**2*M))

print(json.dumps({
    "generic_resultants":len(rows),
    "resultants":{name:str(S.factor(expected)) for name,_,expected in rows},
    "P2_discriminant":217,
    "P4_candidates":list(map(str,possible_rational_roots(P4))),
    "P4_values":list(map(str,values4)),
    "P5_candidates":list(map(str,possible_rational_roots(P5))),
    "P5_values":list(map(str,values5)),
    "scope":"every rational 0<q<1; no sampled-ratio cutoff"
},indent=2))
print("PASS: all eleven balanced cubic nonresonances at every rational degree ratio")
