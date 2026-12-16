#!/usr/bin/env python3
"""Exact scalar and resonance certificate for terminal-fraction theorem."""
from fractions import Fraction as F
from sympy import symbols, Poly, expand
q,x=symbols('q x')
c0=(q+1)/2
P=20*(q-1)*(q**3-1)*(q**3-c0)-36*(q*q-c0)*(q**3-c0)-9*(q-1)*q**5
assert Poly(expand(P.subs(q,2+x)),x).all_coeffs()==[20,251,1295,3488,5130,3887,1218,37]
r=symbols('r')
assert expand(2*(1-r)*(1+r)**2-9*r*r-(1-2*r)*(r*r+6*r+2))==0
assert expand(4-11*r+6*r*r-(1-2*r)*(4-3*r))==0
assert F(9,10)*7>6 and F(9,10)*3>1
assert F(1,18)*(2/F(3,4)+1)==F(11,54)
assert -2+4*F(2,9)+F(1,6)==-F(17,18)
assert F(9,7)*(F(1,3)+F(1,4))==F(3,4)
assert 1-F(1,32)*6/F(1,2)**2==F(1,4)
assert 4+F(7,12)/F(1,2)<6 and F(3,2)*F(7,12)==F(7,8)
def fder(q,e,c,n):
    r=1/q; tau=e/(e-1)**2; U=Up=F(0)
    for k in range(n-1,-1,-1):
        w=tau*r**(2*k+1); J=c-r**(k+1)+U
        U,Up=w/J,-w*(1+Up)/J**2
    return (c-1)*(q-c)-q*tau+(q-c)*U, q+1-2*c-U+(q-c)*Up
ql=F(36779852,10**7);qu=F(36779853,10**7);c=F(22803685,10**7)
assert 3<ql<qu<4
for q in (ql,qu):
    assert (q-1)**3>4*(q+1) and (q+1/q)/2<c<q
f,fp=fder(ql,ql,c,3)
assert f+F(9,17)*fp*fp<0
assert fder(qu,qu,c,2)[0]>0
print("PASS: interior cut identity, contraction budgets, exact resonance bracket")
