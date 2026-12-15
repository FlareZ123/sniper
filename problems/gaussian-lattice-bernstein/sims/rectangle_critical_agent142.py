#!/usr/bin/env python3
"""Exact rational certificate for the rectangle Poisson/Green bound.

No numerical libraries or floating-point decisions.  Analytic derivation is
in ../im-results/critical-rectangle-agent142.md.  Decimal prints are cosmetic.
"""
from fractions import Fraction as F
from math import factorial


class I:
    def __init__(self, lo, hi=None):
        if isinstance(lo, I):
            self.lo, self.hi = lo.lo, lo.hi
        else:
            self.lo = F(lo)
            self.hi = self.lo if hi is None else F(hi)
        assert self.lo <= self.hi

    def __add__(self, other):
        b = I(other)
        return I(self.lo + b.lo, self.hi + b.hi)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-I(other))

    def __rsub__(self, other):
        return I(other) - self

    def __mul__(self, other):
        b = I(other)
        p = [a*c for a in (self.lo, self.hi) for c in (b.lo, b.hi)]
        return I(min(p), max(p))

    __rmul__ = __mul__

    def __truediv__(self, other):
        b = I(other)
        assert b.lo*b.hi > 0
        return self * I(1/b.hi, 1/b.lo)

    def __rtruediv__(self, other):
        return I(other) / self


def atan_small(x, n):
    s = sum(((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(n)), F(0))
    t = (-1)**n*x**(2*n+1)/F(2*n+1)
    return I(min(s, s+t), max(s, s+t))


def cosh_scalar(x):
    # Positive terms through degree 80; all later ratios at most x^2/(81*82).
    assert 0 <= x < 17
    term = F(1)
    s = term
    for j in range(1, 41):
        term *= x*x/F((2*j-1)*(2*j))
        s += term
    q = x*x/F(81*82)
    assert q < 1
    return I(s, s+term*q/(1-q))


def cosh(x):
    return I(cosh_scalar(x.lo).lo, cosh_scalar(x.hi).hi)


def sin(x):
    # Degree 79 Taylor polynomial at the midpoint and Lipschitz bound |sin'|<=1.
    mid = (x.lo+x.hi)/2
    s = sum(((-1)**j*mid**(2*j+1)/factorial(2*j+1) for j in range(40)), F(0))
    err = abs(mid)**80/factorial(80)+(x.hi-x.lo)/2
    return I(s-err, s+err)


# Machin identity pi=16 atan(1/5)-4 atan(1/239), alternating series.
pi = 16*atan_small(F(1,5), 24)-4*atan_small(F(1,239), 8)
assert pi.lo > F(314,100) and pi.hi < F(22,7)
a, d, v, lam = F(2), F(9,10), F(1), F(29,10)
L = v+d
A = 2+8*(a*a+d*d)/(lam*lam)
B = 8*(v-d)/(lam*lam)
C = I(L*(1+4*(2*v*v+d*d)/(3*lam*lam)))
G = 2*pi*d/L
for m in range(1,6):
    k = m*pi/L
    sign = (-1)**m
    w = 2*(-sign)/(L*k*cosh(a*k))
    C -= w*(A*(1-sign)-B*L*sign)/k
    G -= w*(2*pi*sin(d*k))

# For m>=6, ka>3.3m and e^3.3>25, hence sech(ka)<2*25^-m.
assert 2*pi.lo/L > F(33,10)
assert sum(F(33,10)**i/factorial(i) for i in range(7)) > 25
assert 2*abs(A)+abs(B)*L < 14
assert pi.lo/L > F(3,2)
# |w_m| < 4/(3m)*25^-m; cost summand <14*25^-m;
# gain summand <9*25^-m.  Dropping m denominators is conservative.
tail = F(1,25**6)/(1-F(1,25))
C += I(-14*tail, 14*tail)
G += I(-9*tail, 9*tail)
assert C.lo > 0 and C.hi < F(2370830,1000000)
assert G.lo > F(2685621,1000000)
K_upper = F(3,8)*lam*(F(2370830,2685621))**2
assert K_upper == F(8150210588905,9616746874188)
assert K_upper < F(423751,500000)
print('C interval:', float(C.lo), float(C.hi))
print('G interval:', float(G.lo), float(G.hi))
print('K upper:', K_upper, float(K_upper))
print('PASS: exact sufficient ratio below 0.847502')
