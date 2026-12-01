#!/usr/bin/env python3
"""Exact algebraic identities for divisor-parity-agent17.md (SymPy)."""
import sympy as S
p,q,x,t,d=S.symbols("p q x t d")
M0=3-p
M1=(2*p-q-2)/3
M2=(2*q-p)/3
M3=-q
assert S.expand(M3-2*M2+p*M1-q*M0)==S.expand(2*(p*p+p*q-8*q)/3)
q=p*p/(8-p)
M1=(2*p-q-2)/3
M2=(2*q-p)/3
f=x**3-2*x**2+p*x-q
G=M2-(2-x)*M1+(p-2*x+x*x)*M0
disc=p**4*(5-4*p)/(p-8)**2
assert S.cancel(S.discriminant(f,x)-disc)==0
res=-p**4*(75*p*p-48*p-320)/(27*(p-8)**4)
assert S.cancel(S.resultant(f,G,x)-res)==0
assert S.expand(16*(-75*p*p+48*p+320).subs(p,(5-d*d)/4))==-75*d**4+558*d*d+4205
A,B,D=S.symbols("A B D",nonzero=True)
a,b,c=A*A,B*B,D*D
F=x**3/a**3+1/b**3-(x+1)**3/c**3
P=-x*(x+1)/(a*b*c)
f=-3*x*(x+1)*((B*D)**6*x**3+(A*D)**6-(A*B)**6*(x+1)**3)
assert S.cancel(3*P*F*(a*b*c)**4-f)==0
assert S.expand(f).coeff(x,5)==-3*B**6*D**6+3*A**6*B**6
assert S.expand(S.diff(f,x).subs(x,0))==-3*A**6*D**6+3*A**6*B**6
assert S.expand(S.diff(f,x).subs(x,-1))==-3*B**6*D**6+3*A**6*D**6
for ell,expected in [(5,6),(7,12)]:
    assert 1+sum((v*v-u**3+27)%ell==0 for u in range(ell) for v in range(ell))==expected
print("PASS: exact linear-case resultant, model conversion, branch leading coefficients, elliptic point counts")
