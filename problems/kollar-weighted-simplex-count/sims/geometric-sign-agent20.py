#!/usr/bin/env python3
"""Exact signed ratios for negative-binomial sums with arbitrary symmetric noise.

For k>=256 the accompanying proof uses Berry--Esseen; beyond shift 2k
it uses Markov. These checks cover all remaining k and shift classes.
"""
from fractions import Fraction
from math import comb

def tails(k):
    p=[Fraction(comb(k+x-1,k-1),2**(k+x)) for x in range(3*k+2)]
    F=[Fraction(0)]
    for a in p:F.append(F[-1]+a)
    def ge(j):
        x=k+j
        return Fraction(1) if x<=0 else 1-F[x]
    def le(j):
        x=k+j
        return Fraction(0) if x<0 else F[x+1]
    return ge,le

if __name__ == "__main__":
    for k in range(1,256):
        ge,le=tails(k)
        for t in range(2*k+1):
            # Symmetrized shifts plus/minus integer t; factor 2 cancels.
            pos=ge(t+1)+ge(1-t); neg=le(t-1)+le(-t-1)
            assert 2*pos>=neg and 2*neg>=pos,(k,t,pos,neg)
            # Shift strictly between t and t+1: tie-free.
            pos=ge(t+1)+ge(-t);neg=le(t)+le(-t-1)
            assert 2*pos>=neg and 2*neg>=pos,(k,t+.5,pos,neg)
    print("PASS: 255 negative binomial excess counts, all integer/half-open shift classes up to 2k")
