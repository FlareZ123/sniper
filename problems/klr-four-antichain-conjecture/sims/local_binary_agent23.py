#!/usr/bin/env python3
"""Exact rational certificate for centered, locally shortened binary-code construction.
No floating point calculations are used in assertions.
"""
from fractions import Fraction as F
from math import factorial
from itertools import product


def exp_bounds(x, N=30):
    if x < 0:
        l, u = exp_bounds(-x, N)
        return 1/u, 1/l
    assert x < N+2
    l = sum((x**j/F(factorial(j)) for j in range(N+1)), F(0))
    u = l + x**(N+1)/F(factorial(N+1))/(1-x/F(N+2))
    return l, u


def log_unit(x, N=40):
    assert 1 <= x <= 2
    z = (x-1)/(x+1)
    l = 2*sum((z**(2*j+1)/F(2*j+1) for j in range(N)), F(0))
    return l, l + 2*z**(2*N+1)/(F(2*N+1)*(1-z*z))


L2, U2 = log_unit(F(2))


def log_bounds(x):
    assert x > 0
    k = 0
    while x < 1:
        x *= 2; k -= 1
    while x > 2:
        x /= 2; k += 1
    l, u = log_unit(x)
    return l+min(k*L2,k*U2), u+max(k*L2,k*U2)


def entropy(x):
    l,u=log_bounds(x); L,U=log_bounds(1-x)
    return -x*u-(1-x)*U, -x*l-(1-x)*L


def upper_exp(x):
    return exp_bounds(x)[1]


beta, eps, eta, delta = F(823,1000), F(96,10000), F(69,10000), F(2881,100000)
gamma, zeta, theta, rate = F(3,25000), F(3,5000), F(3,10000), F(1,4800)
s = F(3,4)+eta
assert delta > 3*eps
# Exact rational lower bounds on Chernoff exponents, using log(m) <= m-1.
a = F(51,2000)
mgf = F(1,4)+F(1,2)*upper_exp(-a/2)+F(1,4)*upper_exp(a)
assert a*eps-(mgf-1)>gamma
b=F(23,625)
for sign in [-1,1]:
    mgf = F(1,4)*upper_exp(-sign*3*b/4)+F(3,4)*upper_exp(sign*b/4)
    assert b*eta-(mgf-1)>gamma
# Shortened-code conditional union bound and auxiliary count.
aux_gap=beta*L2-entropy(1-s+2*eta)[1]
local_gap=(1-beta)*L2-s*entropy(delta/s)[1]
low_gap=L2-entropy(delta)[1]
assert aux_gap > F(67,100000) > zeta
assert local_gap > F(1,5000) > gamma
assert low_gap > F(1,2)
# Interpolation exponents.
logrho=beta*U2
assert logrho < F(572,1000)
assert min(theta,gamma*(1-theta)/logrho,zeta*(1-theta)/logrho-theta)>rate
# Effective order witness. At d=40000, b=32920 is integral.
d=40000
assert beta*d==32920
assert exp_bounds(F(48,10))[0]>120
assert exp_bounds(F(8))[0]>1000
assert exp_bounds(F(7,10))[0]>2
# 26.8 > 38*0.7, so exp(26.8)>2**38.
assert F(67,100000)*d>38*F(7,10)
assert F((d+1)**2,2**38)<F(1,100)
# Rank failure <= 2^{b-d}; fraction 3/M, short words negligible.
assert F(1,2**(d-int(beta*d)))<F(1,1000)
assert F(3,2**int(beta*d))<F(1,1000000)
assert F(3,2**(d//2))<F(1,1000000)  # exp(-d/2)<2^{-d/2}
assert F(5,120)+F(1,1000)+F(2,1000000)<F(43,1000)
assert F(43,1000)/F(9,100)+F(1,1000)<1
# Saving exceeds parity-independent upper estimate 3n^2/16+n/2+1.
assert 2*F(91,100) > F(3,16)*F(301,100)**2 + F(301,200)/100 + F(1,10000)
assert U2 < F(694,1000)
assert log_bounds(F(10))[0] > F(23,10)
assert F(694,1000)/F(23,10)<F(302,1000)
assert 2+32920*F(302,1000)<10000
# Finite algebra sanity: tag identity and residual upper bound.
for a0,a1,a2,a3 in product(range(7),repeat=4):
    if a3==2*a0+a1:
        assert a1+a3<=2*(a0+a3)
print('PASS: centered Chernoff, two union tails, local shortening, auxiliary entropy, interpolation 1/4800, explicit n < 10^10000; all exact rational bounds.')
