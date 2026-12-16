#!/usr/bin/env python3
"""Exact enclosure of the total interval-component length in JM arXiv:2612.09143v1.

All root sign checks and final bounds use integers / Fraction. Float bisection
only proposes brackets, and an exact bisection fallback handles any failure.
The 3-letter word is outermost-to-innermost, 0=skip, 1=minus, 2=plus.
"""
from fractions import Fraction
from itertools import product
import argparse
import time

D = 1 << 52
A0 = D // 4
A1 = (D + 2) // 3


def sign_num(word, a, end):
    """Numerator of m(a/D) - branch_word(t(a/D)), positive denominator."""
    aa = a*a
    dd = D*D
    num = 2*a if end == 0 else D-a
    den = D
    left = 2*a*D
    right = (D-a)*D
    for d in reversed(word):
        if d == 0:
            num = aa*num
        elif d == 1:
            num = left*den-aa*num
        else:
            num = right*den+aa*num
        den *= dd
    return (4*a*D-2*aa-dd)*den-aa*num


def approximate(word, end):
    lo, hi = 0.25, 1/3
    for _ in range(45):
        q = (lo+hi)/2
        w = 2*q if end == 0 else 1-q
        qq = q*q
        for d in reversed(word):
            if d == 0:
                w *= qq
            elif d == 1:
                w = 2*q-qq*w
            else:
                w = 1-q+qq*w
        if (4*q-2*qq-1)/qq < w:
            lo = q
        else:
            hi = q
    return int(lo*D), int(hi*D)+1


def bracket(word, end):
    lo,hi = approximate(word,end)
    lo -= 16
    hi += 16
    if sign_num(word,lo,end) <= 0 <= sign_num(word,hi,end):
        pass
    else:
        lo,hi = A0,A1
        assert sign_num(word,lo,end) <= 0 <= sign_num(word,hi,end)
    while hi-lo>1:
        mid = (lo+hi)//2
        if sign_num(word,mid,end) < 0:
            lo=mid
        else:
            hi=mid
    assert sign_num(word,lo,end) <= 0 <= sign_num(word,hi,end)
    return lo,hi


def length_enclosure(depth):
    total_lo=total_hi=0
    for k in range(depth):
        subtotal_lo=subtotal_hi=0
        for word in product(range(3),repeat=k):
            a,b = bracket(word,0)
            c,d = bracket(word,1)
            if a>c:
                a,b,c,d=c,d,a,b
            subtotal_lo += max(0,c-b)
            subtotal_hi += max(0,d-a)
        total_lo += subtotal_lo
        total_hi += subtotal_hi
        print(f"k={k} count={3**k} numerator=[{subtotal_lo},{subtotal_hi}] approx=[{subtotal_lo/D:.12g},{subtotal_hi/D:.12g}]",flush=True)
    # q0 > 29289/100000; q* < 32104/100000, exact via polynomials.
    a=Fraction(29289,100000)
    b=Fraction(32104,100000)
    assert 4*a-2*a*a-1 < 0
    assert 2*b**3-b*b-3*b+1 < 0
    # Per component at depth k: length <= (1-3q0) q*^(2k) / 15.
    t=3*b*b
    assert t<1
    remainder=(1-3*a)*t**depth/(15*(1-t))
    lower=Fraction(total_lo,D)
    upper=Fraction(total_hi,D)+remainder
    print(f"total dyadic numerator=[{total_lo},{total_hi}], denominator={D}")
    print(f"remainder <= {remainder} ~= {float(remainder):.14g}")
    print(f"total length in [{float(lower):.15g},{float(upper):.15g}]")
    # Rational outward rounding, 12 places; output is certified by exact inequalities.
    scale=10**12
    l=lower*scale; u=upper*scale
    l=l.numerator//l.denominator; u=-(-u.numerator//u.denominator)
    print(f"certified decimal interval [{l/scale:.12f},{u/scale:.12f}]")
    return lower,upper

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--depth',type=int,default=10)
    args=p.parse_args()
    assert 1<=args.depth<=14
    start=time.monotonic()
    length_enclosure(args.depth)
    print(f"wall seconds: {time.monotonic()-start:.3f}")
