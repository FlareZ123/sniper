#!/usr/bin/env python3
"""Exact scalar bounds and finite-index all-ambient resultant certificates."""
from fractions import Fraction as F
from math import factorial
import sympy as sp

# Rouche: a=2, b>=7, s=d-1>=9.
assert F(4,125)-F(31,360)+F(7,144)==-F(11,2000)
assert F(31,72)-F(4,25)==F(487,1800)>F(1,4)
assert F(7,9)**9>F(1,10)
assert F(2**7,factorial(7))/(1-F(2,8))+F(9,8)*6*F(2**5,factorial(7))==F(29,378)<F(1,10)
# General b>=12a. R=(5/2)*a/(s-a+1).
assert F(5,19)+F(2,3)*F(5,24)**2<F(1,3)
assert F(60,17)<4
assert F(22,17)+F(2,3)<2
assert F(11,4)*F(30,11)/12==F(5,8)
assert 2*F(5,8)**12<F(1,81)
assert F(8,3)+F(5,96)<F(11,4)

d,t,z=sp.symbols('d t z')
for b in range(3,7):
    a,c=2,b+2
    D=[sp.Integer(1)];Q=[sp.Integer(0)]
    for m in range(1,c+1):
        Q.append(sp.expand(m*(D[-1]+t*Q[-1])))
        D.append(sp.expand((d-m)*D[-1]))
    A=sp.expand(Q[b]-sp.div(D[b],D[a],d)[0]*Q[a]); B=sp.expand(Q[c]-sp.div(D[c],D[b],d)[0]*Q[b])
    res=sp.Poly(sp.resultant(A,B,t).subs(d,z+c),z)
    coeff=res.all_coeffs()
    assert all(v>0 for v in coeff)
    print(f'a=2 b={b} c={c}: shifted resultant degree {res.degree()}, nonzero coefficients {sum(v!=0 for v in coeff)}, sign {sp.sign(coeff[0])}, constant {coeff[-1]}')
print('PASS: all exact scalar bounds and finite-index polynomial sign certificates')
