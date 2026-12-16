#!/usr/bin/env python3
"""Independent exact beta-subset coefficient certificate, M=0..39.
No y-polynomial multiplication; uses signed subset-sum coefficients in u,v.
"""
from fractions import Fraction as F
from math import factorial
from functools import lru_cache


def parts(m,lo=2):
    if m == 0:
        yield ()
    for first in range(lo,m+1):
        for tail in parts(m-first,first):
            yield (first,)+tail


@lru_cache(None)
def subset_coeffs(xs):
    if not xs: return (1,)
    l=xs[-1]
    a=subset_coeffs(xs[:-1]); b=list(a)+[0]*l
    sign=(-1)**(l+1)
    for i,c in enumerate(a): b[i+l]+=sign*c
    return tuple(b)


def moments(xs):
    M=sum(xs); eps=sum(l%2==0 for l in xs)%2
    c=subset_coeffs(xs)
    def moment(j):
        num=0
        for h,a in enumerate(c):
            num+=a*factorial(h+j)*factorial(M-h+j)*(M-2*h if eps else 1)
        return F(4**j*num,factorial(M+2*j+1+eps))
    return moment(0),moment(1),eps


def main():
    count=0; lo=None; hi=None
    for M in range(40):
        for xs in parts(M):
            a,b,e=moments(xs)
            assert a>0 and b>0
            H=1/a-a/b+F(1,2)
            err=H-F(M+2*e,4)
            assert F(-1,8)<=err<F(1,8), (xs,err)
            assert (4*H+F(1,2))//1-2*e==M
            if lo is None or err<lo[0]: lo=(err,xs)
            if hi is None or err>hi[0]: hi=(err,xs)
            count+=1
    assert count==31185
    print('PASS',count,'independent full-beta subset-coefficient mass cases; extrema:',lo,hi)

if __name__=='__main__': main()
