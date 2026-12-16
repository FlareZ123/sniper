#!/usr/bin/env python3
"""Symbolic certificate for the full width-four linear tangent theorem.
Requires SymPy. All calculations are exact; finite bridge checks are secondary.
"""
from itertools import combinations
from fractions import Fraction
import sympy as sp

r, j, t, T, F, H = sp.symbols('r j t T F H')

def C(n, k):
    return sp.prod(n-l for l in range(k))/sp.factorial(k) if k >= 0 else 0

def trace_tail(r, j, A):
    V = sp.Matrix([[C(r, b-d) for b in A] for d in range(4)])
    M = sp.Matrix([[C(j, b-d) for b in A] for d in range(4)])
    return sp.factor(4-sp.trace(M*V.inv()))

def prefix_trace(t, B):
    V = sp.Matrix([[C(t, b-d) for b in B] for d in range(4)])
    return sp.factor(4-sum(V.inv()[B.index(d), d] for d in range(4) if d in B))

def assert_eq(a,b):
    assert sp.cancel(a-b) == 0, (a,b)

b5=-2*(t*t-19*t-6)/((t+2)*(t+3))
b6=-(t*t-73*t-24)/(2*(t+2)*(t+3))
b7=3*(t*t+119*t+40)/(10*(t+2)*(t+3))
g5=(4*t*t+19*t+6)/((t+1)*(t+3))
g6=2*(11*t*t+46*t+15)/(5*(t+1)*(t+3))
g7=(55*t*t+217*t+72)/(12*(t+1)*(t+3))
for v, bv, gv in [(5,b5,g5),(6,b6,g6),(7,b7,g7)]:
    assert_eq(prefix_trace(t,(2,3,4,v)),bv)
    assert_eq(prefix_trace(t,(1,3,4,v)),gv)
print('Six prefix trace identities verified')

# Symbolic comparison after t = T+20. The denominators are positive for t>=20.
for expr in [g5-4,g6-sp.Rational(22,5),g7-sp.Rational(9,2),b5+2,b6+sp.Rational(1,2),b7-sp.Rational(3,10)]:
    n,d=sp.fraction(sp.cancel(expr.subs(t,T+20)))
    assert min(sp.Poly(n,T).coeffs()) >= 0
    assert min(sp.Poly(d,T).coeffs()) > 0
print('Six scalar lower bounds verified')

f,h=sp.symbols('f h')
L=2*h/((t-1)*(f+1)); R5=(t-2)*f/(3*(h+1)); R6=(t-3)*(f-1)/(4*(h+2))
c6=b6+sp.Rational(22,5)*L+(b7+sp.Rational(9,2)*L)*R6
c5=b5+4*L+c6*R5
for label,expr in [('c6',c6),('c5',c5)]:
    n,d=sp.fraction(sp.cancel(expr.subs({t:T+20,f:F+2,h:H})))
    P=sp.Poly(n,F,H,T); Q=sp.Poly(d,F,H,T)
    assert min(Q.coeffs())>0
    neg=[(m,c) for m,c in P.terms() if c<0]
    if label=='c6':
        assert len(P.terms())==26 and not neg
    else:
        assert len(P.terms())==50 and neg==[((0,2,3),-16)]
        assert P.coeff_monomial(H**3*T**2)==960 and P.coeff_monomial(H*T**4)==60
        P=sp.Poly(n-8*H*T**2*(H-T)**2,F,H,T)
        assert min(P.coeffs())>0
    print(label,'certificate',len(P.terms()),'terms; min coefficient',min(P.coeffs()),'denominator',sp.factor(d))

# For compact endpoints (other than the two exceptions), substitute r=j+t
# and t=T+20. For the exceptions, additionally substitute j=(t+H)/15.
for A in [(2,3,5,6),(2,4,5,6),(3,4,5,6),(2,3,4,5),(2,3,4,6)]:
    n,d=sp.fraction(sp.factor(trace_tail(r,j,A).subs(r,j+t)))
    n=sp.cancel(n/t)
    assert sp.denom(n)==1
    if A in [(2,3,4,5),(2,3,4,6)]:
        n=n.subs(j,(t+H)/15);d=d.subs(j,(t+H)/15);vars=(H,T)
    else:vars=(j,T)
    P=sp.Poly(n.subs(t,T+20),*vars)
    Q=sp.Poly(d.subs(t,T+20),*vars)
    assert min(P.coeffs())>0 and min(Q.coeffs())>0
    print(A,'tail certificate',len(P.terms()),'terms; min coefficient',min(P.coeffs()))

# Exact rational constants in the low-index geometric bound.
q=Fraction(39,40)
sum_series=1/(1-q)**2-1
assert Fraction(1,8)*Fraction(64,65)*sum_series < 200
assert Fraction(29,80)*Fraction(1024,1021) < Fraction(3,8)
assert 1-Fraction(29,80)*Fraction(1024,1021)>Fraction(5,8)
assert Fraction(3,8)+Fraction(3200,2**20)<Fraction(49,100)
print('Geometric cost and final rank constants verified')

# Pointwise exact checks on the classification of prefix configurations.
from math import comb
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
p=Path(__file__).with_name('ramanujan-affine-general-holes-agent4.py')
spec=spec_from_file_location('general',p);m=module_from_spec(spec);spec.loader.exec_module(m)
count=0
for n in range(0,20):
    for B in combinations(range(n+4),4):
        V=m.inverse([[m.C(n,b-d) for b in B] for d in range(4)])
        tail=[1-(V[B.index(d)][d] if d in B else 0) for d in range(4)]
        assert all(abs(tail[d])<=comb(4,d) for d in range(4))
        assert all(sum(tail[:h+1])>=0 for h in range(3))
        assert sum(tail)>=0 or B in [(2,3,4,5),(2,3,4,6)]
        if B in [(2,3,4,5),(2,3,4,6)]:assert tail[:2]==[1,1] and min(tail[2:])>=-2
        count+=1
print('Pointwise bridge configurations checked:',count)
