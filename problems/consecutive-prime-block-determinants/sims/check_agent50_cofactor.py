#!/usr/bin/env python3
"""Independent exact arithmetic regression for prime-block mutual-pair cofactors."""
from itertools import product


def parameterization():
    checked = 0
    for h, k, r, d in product(range(2, 65), range(0, 9), range(1, 32, 2), (-2, 0, 2)):
        p, q = 1 + k*h, 1 + (k+1)*h
        n, m = r*p + d*k, r*q + d*(k+1)
        for s in (-1, 1):
            t = s + d
            x1, x2 = m*p+s, n*q+t
            x3 = r*p*q + d*k*q + t
            assert x1 == x2 == x3, (h,k,r,d,s)
            assert m-n == r*h+d
            checked += 1
    print("exact cofactor parametrization cases:", checked)


def opposite_sign_pell():
    checked = 0
    for h, k, r, t in product(range(2, 130, 4), range(1, 10), range(1, 40, 2), (-1, 1)):
        s, d = -t, 2*t
        p, q = 1+k*h, 1+(k+1)*h
        n = r*p + d*k
        x = n*q+t
        c = r*h+2*t
        assert c % 4 == 0
        z = c*h//2
        v = c*(q-h//2)-t
        assert z % 2 == 0
        assert v*v == z*z+1+2*z*x
        assert (v-1)*(v+1) == z*(z+2*x)
        checked += 1
    print("opposite-sign Pell identity cases:", checked)


if __name__ == "__main__":
    parameterization()
    opposite_sign_pell()
