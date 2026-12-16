#!/usr/bin/env python3
"""Exact symbolic regression for the explicit all-beta Blaschke recurrence.
Run with Python 3 and sympy. These finite checks are not the all-n proof.
"""
import sympy as sp

z, a = sp.symbols("z a")

def R(m):
    def S(j):
        return sum(z**i for i in range(j))
    D = (S(m+1) + a*a*z*S(m-1))/(a*S(m))
    W = [sp.Integer(2), D]
    for k in range(2, m+2):
        W.append(sp.cancel(D*W[-1]-z*W[-2]))
    return sp.cancel(S(m)*(W[m+1]-a*(z+1)*W[m]+a*a*z*W[m-1])
                     /(2*(a*a-1)*z**m))

if __name__ == "__main__":
    for m in range(2, 7):
        r = R(m)
        num, den = sp.fraction(r)
        assert sp.degree(num,z) == m*(m+1)
        assert sp.degree(den,z) == m*m
        assert sp.cancel(r-r.subs(z,1/z)) == 0
        print(m, "degree", sp.degree(num,z), sp.degree(den,z),
              "reciprocal identity verified")
