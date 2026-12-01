#!/usr/bin/env python3
"""Exact finite checks for real-rooted-edges-critic.md (requires SymPy).

The analytic simplicity, convergence and root-limit arguments are not
established by these finite checks.
"""
from functools import lru_cache
from fractions import Fraction as F
from math import comb, factorial
import sympy as s


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def cat(n):
    return comb(2*n, n)//(n+1)


def poch(a, k):
    p = F(1)
    for i in range(k):
        p *= a+i
    return p


@lru_cache(None)
def b(n, k):
    if k < 0:
        return 0
    return sum(cat(j)*C(j, u)*C(2*j+v, v)*C(n+j, 3*j+u+2*v+1)
               for j in range(k+1)
               for u in range(min(j, k-j)+1)
               for v in [k-j-u])


def delta_b(n, k, order):
    if k < 0:
        return 0
    return sum(cat(j)*C(j, u)*C(2*j+v, v)*C(n-order+j, 3*j+u+2*v+1-order)
               for j in range(k+1)
               for u in range(min(j, k-j)+1)
               for v in [k-j-u])


def main():
    pairs = 0
    for n in range(4, 40):
        for k in range(n+1):
            q = b(n-1, k)-b(n-2, k)+b(n-2, k-1)
            qm = b(n-2, k)-b(n-3, k)+b(n-3, k-1)
            assert q == delta_b(n-1, k, 1)+b(n-2, k-1)
            assert q-qm == delta_b(n-1, k, 2)+delta_b(n-2, k-1, 1)
            pairs += 1
    for k in range(31):
        target = F(cat(k), factorial(3*k+1))
        product = sum(F(1, factorial(j)*factorial(k-j)) /
                      (poch(F(2, 3), j)*poch(F(4, 3), k-j))
                      for j in range(k+1))/27**k/poch(F(2), k)
        assert target == product
        for d in (0, 1, 2):
            ab = [F(d+i, 3) for i in (1, 2, 3)]
            ab.remove(F(1))
            assert F(factorial(d), factorial(3*k+d)) == (
                1/(27**k*factorial(k)*poch(ab[0], k)*poch(ab[1], k)))
    x = s.symbols('x')
    for m in range(1, 16):
        for coeff in [lambda k: F(cat(k), factorial(3*k+1)),
                      lambda k: F(cat(k), factorial(3*k)),
                      *[lambda k, d=d: F(factorial(d), factorial(3*k+d))
                        for d in (0, 1, 2)]]:
            p = s.Poly(sum(s.Rational(coeff(k))*factorial(k)*comb(m, k)*x**k
                           for k in range(m+1)), x)
            assert p.count_roots(-s.oo, 0) == m
            assert s.gcd(p, p.diff()).degree() == 0
    print(f"PASS: {pairs} finite-difference coefficient pairs, "
          "31 Bessel and 93 triplication coefficients, "
          "75 exact negative simple Jensen root counts.")


if __name__ == '__main__':
    main()
