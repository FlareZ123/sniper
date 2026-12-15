#!/usr/bin/env python3
"""Exact scalar certificate for agent142's quartic supporting-polynomial bands.
No external dependencies. This verifies identities and comparisons, not Fock analysis.
"""
from fractions import Fraction as F


class Poly:
    """Sparse exact polynomial in a fixed six-variable ring."""
    N = 6

    def __init__(self, value=0):
        if isinstance(value, Poly):
            self.terms = dict(value.terms)
        elif isinstance(value, dict):
            self.terms = {k: F(v) for k, v in value.items() if v}
        else:
            self.terms = {(0,) * self.N: F(value)} if value else {}

    @classmethod
    def var(cls, j):
        e = tuple(int(i == j) for i in range(cls.N))
        return cls({e: 1})

    def __add__(self, other):
        d = self.terms.copy()
        for k, v in Poly(other).terms.items():
            d[k] = d.get(k, 0) + v
        return Poly(d)

    __radd__ = __add__

    def __neg__(self):
        return Poly({k: -v for k, v in self.terms.items()})

    def __sub__(self, other):
        return self + (-Poly(other))

    def __rsub__(self, other):
        return Poly(other) - self

    def __mul__(self, other):
        d = {}
        for k, v in self.terms.items():
            for h, z in Poly(other).terms.items():
                m = tuple(a + b for a, b in zip(k, h))
                d[m] = d.get(m, 0) + v*z
        return Poly(d)

    __rmul__ = __mul__

    def __pow__(self, n):
        assert isinstance(n, int) and n >= 0
        p = Poly(1)
        for _ in range(n):
            p = p*self
        return p

    def __eq__(self, other):
        return self.terms == Poly(other).terms


def verify_identities():
    q, c, A, u, w, ell = (Poly.var(j) for j in range(6))
    x, y = A + u, 1 + w
    s, U, Z = w*(w+2), u**2, w**2
    f = lambda X, Y: q*(X**4+Y**4)+c*X**2*Y**2-c*X**2+(ell+c)*Y**2
    fx = 4*q*A**3  # at (A,1), cross and quadratic derivatives cancel
    fy = 4*q+2*c*A**2+2*(ell+c)
    G = f(x,y)-f(A,1)-fx*u-fy*w
    L0 = ell+c+2*q
    expected = ((6*q*U+c*Z)*A**2+2*u*(2*q*U+c*s)*A
                +q*U**2+c*U*s+q*s**2+L0*Z)
    assert G == expected, 'quartic tangent gap identity'
    D = ((6*q*U+c*Z)*(q*U**2+c*U*s+q*s**2+L0*Z)
         - U*(2*q*U+c*s)**2)
    expected_D = (2*q**2*U**3+(2*q*c*s+c*q*Z)*U**2
                  +Z*(6*q**2*(w+2)**2-2*c**2*(w+2)+6*q*L0)*U
                  +c*Z*(q*s**2+L0*Z))
    assert D == expected_D, 'quartic discriminant identity'
    # Radial band: q=1/2, c=1, epsilon is the unused variable q.
    eps = q
    radial = lambda X,Y: F(1,2)*(X**2+Y**2)**2+(-1+eps)*X**2+(ell+1-eps)*Y**2
    rf = radial(x,y)-radial(A,1)-(2*A**3+2*eps*A)*u-(2*A**2+4+2*ell-2*eps)*w
    expected_rf = F(1,2)*(x**2+y**2-A**2-1)**2+(A**2+eps)*u**2+(ell+A**2+2-eps)*w**2
    assert rf == expected_rf, 'radial tangent gap identity'
    print('PASS: all three polynomial identities (exact sparse coefficient equality)')


def verify_bands():
    eps = F(1,1000)
    pi_upper = F(22,7)
    bands = [(F(0),F(5,2),F(1,2)),
             (F(5,2),F(21,5),F(2,5)),
             (F(21,5),F(11,2),F(3,8)),
             (F(11,2),F(32,5),F(9,25)),
             (F(32,5),None,F(7,20))]
    for lo,hi,q in bands:
        c=4-6*q
        B=4*q+2*c-2*eps
        assert c>0 and B>0
        if lo:
            ell=lo-2*eps
            L0=ell+c+2*q
            assert ell+4>c*c/q
            assert L0>c**4/(36*q**3)
        t=max(lo,3*B/2)
        if hi is not None:
            t=min(hi,t)
        K2=9*t*(2+B/t)**4/(64*pi_upper**4)
        assert K2>F(9,16)
        print(f'q={q}: exact min at ell={t}; squared ratio > 9/16 ({float(K2)**.5:.9f})')
    print('PASS: strict uniform 3/4 lower barrier for all five bands')


if __name__ == '__main__':
    verify_identities()
    verify_bands()
