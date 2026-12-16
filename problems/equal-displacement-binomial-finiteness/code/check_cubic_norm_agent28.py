#!/usr/bin/env python3
"""Exact rational identities in the displacement-ratio 1:2 proof."""
from sympy import symbols, factor, expand, rem, invert, Poly, Rational

x, t = symbols('x t')
s = {p: factor(p*((p*t)**2-1)/24) for p in (1,2,3)}
h = {p: factor(p*((p*t)**2-1)*(3*(p*t)**2-7)/480) for p in (1,2,3)}
q = {p: factor((s[p]**2-h[p])/2) for p in (1,2,3)}
expected = {
    1:(t*t-1)*((499*t*t-91)*x*x+4*(13*t*t-37)*x-27*(11*t*t+1)),
    -1:(t*t-1)*(-(473*t*t-17)*x*x-4*(13*t*t-37)*x+135*(5*t*t-1)),
}
for sign in (1,-1):
    f=x**3+x**2-sign
    assert Poly(f,x).is_irreducible
    r=rem(x**6,f,x); rinv=invert(x**6,f,x)
    J=-q[1]*r-q[2]*rinv-s[1]*s[2]+sign*q[3]*(1+x)
    assert expand(5760*J-expected[sign])==0
    assert expand(rem(r*rinv-1,f,x))==0
    print('sign', sign, 'sixth power',r,'inverse',rinv,'PASS')
for m in range(1,151):
    roots=[Rational(2*i-(m-1),2) for i in range(m)]
    positive=[r for r in roots if r>0]
    assert sum(r**2 for r in positive)==Rational(m*(m*m-1),24)
    assert sum(r**4 for r in positive)==Rational(m*(m*m-1)*(3*m*m-7),480)
print('power-sum arithmetic m=1..150 PASS')
assert 8+Rational(112,9)+Rational(256,81)<32
assert 32+64+24+Rational(36,16)<128
assert (256*128+4*32)*16**6<10**12
assert 6*(2176+288+1)*18<10**6
assert 10**6+Rational(10**12,9216)<2*10**8
assert 14001**2<2*10**8
assert Rational(5760*2*10**8,10**21)<Rational(1,2*10**8)
print('explicit remainder/norm constants PASS')
