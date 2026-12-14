#!/usr/bin/env python3
"""Exact symbolic checks for the Agent4 Gao mixed q/s derivative inequalities.

Checks only symbolic coefficient algebra and rational margins. The substantive
Hurwitz analytic continuation, Euler-B3 integral identity and strict real-variable
inequalities are proved in the linked Markdown manuscript, not by this script.
"""
import sympy as sp

s,q,L=sp.symbols('s q L',real=True,positive=True)
P=s*(s+1)*(s+2)/6
A=sp.expand((s+3)*P)
assert sp.expand(A-(s+sp.Rational(11,6)*s**2+s**3+s**4/6))==0
assert [sp.diff(A,s,j).subs(s,1) for j in (0,1,2)]==[4,sp.Rational(25,3),sp.Rational(35,3)]

# Elementary Euler terms T=q^-s/2+s*q^(-s-1)/12:
T=q**(-s)/2+s*q**(-s-1)/12
M=-L**2+(2*L-s*L**2)/(2*q)+(-s*(s+1)*L**2+(4*s+2)*L-2)/(12*q**2)
assert sp.simplify(sp.expand(q**s*sp.diff(T,s,2,q)).subs(sp.log(q),L)-(M+L**2))==0
assert sp.simplify(sp.diff(M,s)-(-L**2/(2*q)+(4*L-(2*s+1)*L**2)/(12*q**2)))==0

# B3 mixed derivative 0,1,2 logarithmic moments:
V0=sp.Rational(11,9)+2*L/3+sp.Rational(2,9)
V1=sp.Rational(8,3)+2*sp.Rational(22,3)*(L/3+sp.Rational(1,9))+4*(L**2/3+2*L/9+sp.Rational(2,27))
V=sp.Rational(163,27)+sp.Rational(58,9)*L+sp.Rational(4,3)*L**2
assert sp.expand(V0+V1-V)==0

B=-L**2+L/q+(2*L-2)/(12*q**2)+V/(16*q**3)
Bcol=-(1-1/(12*q**3))*L**2+(1/q+1/(6*q**2)+sp.Rational(29,72)/q**3)*L+(163-72*q)/(432*q**3)
assert sp.simplify(B-Bcol)==0
W=-sp.Rational(95,96)*L**2+sp.Rational(341,576)*L+sp.Rational(19,3456)
assert W.subs(L,sp.Rational(2,3))==-sp.Rational(137,3456)
assert sp.diff(W,L).subs(L,sp.Rational(2,3))<0

# Positive slope q-derivative at s=1:
assert A.subs(s,1)==4 and sp.diff(A,s).subs(s,1)==sp.Rational(25,3)
assert sp.expand(sp.diff(A,s).subs(s,1)/4 +A.subs(s,1)*(L/4+sp.Rational(1,16))-(L+sp.Rational(7,3)))==0
assert sp.Rational(2,3)*sp.Rational(127,128)-sp.Rational(1,4)-sp.Rational(1,16)-sp.Rational(7,384)==sp.Rational(127,384)
print("PASS: exact Euler coefficient identities and rational margins")
