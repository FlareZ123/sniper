#!/usr/bin/env python3
"""Exact low-mass bound for Agent48's two-moment rounding theorem.

Uses direct coefficients of y (not the compressed polynomial of the Lean checker).
Run with Python 3; no dependencies. The proof covers M >= 40 analytically.
"""
from fractions import Fraction
from math import comb
from functools import lru_cache


def partitions(total, lo=2):
    if total == 0:
        yield ()
    for first in range(lo, total+1):
        for tail in partitions(total-first, first):
            yield (first,) + tail


def multiply(a, b):
    out = [0] * (len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return tuple(out)


@lru_cache(maxsize=None)
def polynomial(cycles):
    if not cycles:
        return (1,), 1, 0
    prev, den, eps = polynomial(cycles[:-1])
    l = cycles[-1]
    factor = tuple(comb(l,k) if (l+k)%2 else 0 for k in range(l))
    return multiply(prev,factor), den*2**(l-1), (eps+int(l%2==0))%2


def moments(cycles):
    a, d, eps = polynomial(cycles)
    i0 = sum(Fraction(x,d*(k+eps+1)) for k,x in enumerate(a) if x)
    i1 = sum(Fraction(2*x,d*(k+eps+1)*(k+eps+3)) for k,x in enumerate(a) if x)
    return i0, i1, eps


def run():
    count=0
    extrema=None
    for M in range(40):
        for cycles in partitions(M):
            i0,i1,eps = moments(cycles)
            assert i0>0 and i1>0
            H = 1/i0-i0/i1+Fraction(1,2)
            err = H-Fraction(M+2*eps,4)
            assert Fraction(-1,8)<=err<Fraction(1,8), (cycles,err)
            assert (4*H+Fraction(1,2))//1-2*eps==M
            if extrema is None:
                extrema=[(err,cycles),(err,cycles)]
            if err<extrema[0][0]: extrema[0]=(err,cycles)
            if err>extrema[1][0]: extrema[1]=(err,cycles)
            count+=1
    assert extrema[0]==(Fraction(-1,8),(3,))
    print('PASS',count,'sorted partitions of masses 0..39 (parts >=2).')
    print('Exact lower and upper attained errors:',extrema)


if __name__ == '__main__':
    run()
