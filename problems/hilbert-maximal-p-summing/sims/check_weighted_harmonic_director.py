#!/usr/bin/env python3
"""Exact all-dimension polynomial signs and fourth-design Schur constants.
Requires SymPy; no floats or sampled dimensions. Run without python -O.
"""
from functools import lru_cache
from math import factorial
from fractions import Fraction as F
import sympy as s

n, x, t = s.symbols('n x t')

@lru_cache(None)
def D(k):
    return s.prod(n+2*i for i in range(k))

@lru_cache(None)
def monomial_eigen(r, h):
    if r < h or (r-h) % 2:
        return s.Integer(0)
    k = (r-h)//2
    return s.Rational(factorial(r), 2**k*factorial(k))/D((r+h)//2)

@lru_cache(None)
def zonal(j):
    a = s.Integer(1)
    p = x**j
    for k in range(1, j//2+1):
        a = s.cancel(-a*(j-2*k+2)*(j-2*k+1)/(2*k*(2*j-2*k+n-2)))
        p += a*x**(j-2*k)
    return p

def eigen(p, h):
    return s.factor(sum(a*monomial_eigen(r,h) for (r,),a in s.Poly(p,x).terms()))

def positive_on_n_ge_2(r):
    p,q = s.fraction(s.factor(r))
    # Reduced rational expression; normalize denominator sign at n=2.
    if q.subs(n,2) < 0:
        p,q = -p,-q
    for v in (p,q):
        cs = s.Poly(v.subs(n,t+2),t).all_coeffs()
        assert all(a >= 0 for a in cs) and cs[-1] > 0, (r,v,cs)
    return s.degree(p,n),s.degree(q,n)

checks = 0
for m in range(4,9):
    K = {}
    remainder = x**m
    for j in range(m,-1,-2):
        b = s.cancel(s.Poly(remainder,x).coeff_monomial(x**j))
        K[j] = b*zonal(j)
        remainder = s.cancel(remainder-K[j])
    assert remainder == 0
    l = {j:monomial_eigen(m,j) for j in K}
    c = monomial_eigen(2*m,0)
    gap_degrees = []
    for h in range(4,2*m+1,2):
        v = monomial_eigen(2*m,h)
        w = sum((1 if i==j else 2)*2*eigen(K[i]*K[j],h)/(l[i]+l[j])
                for i in K for j in K if i<=j and i+j>=h)
        g = s.factor(c*w/v-1)
        gap_degrees.append(positive_on_n_ge_2(g-s.Rational(1,20)))
        if m == 4:
            expect = {4:(n+2)*(n+4)*(n*n+10*n+36)/(2*(n+6)*(n+8)*(n*n+10*n+32)),
                      6:3*(n+3)/(2*(n+8)),8:s.Rational(27,8)}[h]
            assert s.cancel(g-expect)==0
            positive_on_n_ge_2(g-s.Rational(3,20))
        checks += 1
    print('m',m,'positive gap numerator/denominator degrees',gap_degrees)
assert checks==25
assert (1+F(1,50))/(1-F(1,50)) < 1+F(1,20)
assert (1+F(1,12))/(1-F(1,24)) < 1+F(3,20)
for d in range(3,7):
    c=F(105,d*(d+2)*(d+4)*(d+6)); l=F(12,d*(d+2)*(d+4))
    beta=c-F(24,d*(d+2)*(d+4)*(d+6)); alpha=l-c
    kappa=F(5*d-4,6*d)
    U2=F(d-1,d)*(2+F(d+4,6)*(1-F(2,d)))/(d*(d+2))
    U4=F(d-1,d)*F(2,d*(d+2))
    T=l*U4*(1-kappa*kappa*l/U2)/(c*c)
    assert U2>kappa*kappa*l and alpha>0 and beta>0
    assert beta>alpha*c*T/l and T<4*(1-alpha/beta)
    print('d',d,'fourth-design t=',T)
print('PASS: 25 all-dimension gap certificates, 3 stronger p=8 gaps, 2 radius checks, 4 fourth-design cases')
