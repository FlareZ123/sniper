#!/usr/bin/env python3
"""Exact scalar margins in the uniform growing-gap rank-three theorem.

These verify the universal exponent arithmetic after shifting N,L >= 3,
not the complex-analytic or algebraic-root arguments themselves.
"""
from fractions import Fraction as F
import sympy as sp
N,L,u,v=sp.symbols('N L u v')
E=10**6*N**3*L
margins={
 'small products (M=J+N)': E-9-40*N**2*L,
 'leading coefficient': E-8-5*L,
 'Cauchy localization': E-10*N**2-200*N**3*L,
 'radial separation': 10*N**2*L-5*L*N**2-4*L,
 'unit Taylor radius': 200*N**2*L-4-2*L,
 'rho <= 9/8': E-20-4*N,
 'moment prefactor': 70000*N**3-30-65536*N**3-18-5*N,
 'weighted variation': E-2*(70000*N**3+10*N**2*L+1),
 'exterior angular margin': 40*N**2*L-20*N-20,
 'Lipschitz margin': 100*N**2*L-4,
 'binomial contribution': 5*E-2*(26+400*N**2*L+4*L),
 'finite complementary tail': E-19-100*N**2*L-4*L,
 'infinite complementary tail': 40*N**2*L-51-5*L,
}
for label,expr in margins.items():
 p=sp.Poly(expr.subs({N:u+3,L:v+3}),u,v)
 assert p.coeff_monomial(1)>0 and all(c>0 for c in p.coeffs()),label
assert F(65,24)**2>1
assert ((F(65,24)**2-1)**2/4)-10>F(1,100)
assert 8*(1+5**3)<1024 and 8*(1+48**3)<2**20
assert 1024*9+2**20*17<2**30
assert 12*27*256<2**17 and 21*24*16*16<2**17
assert 17*256*720*8**6<2**42
assert 800**2<2**20 and 10800<128**2
print(f'PASS: {len(margins)} universal exponent margins and all fixed rational constants')
