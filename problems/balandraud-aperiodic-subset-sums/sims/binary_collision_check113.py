#!/usr/bin/env python3
"""Finite arithmetic checks for the binary collision theorem (A113)."""
from math import isqrt
from fractions import Fraction

def F(m):
    return 1+(m+1)**2//4

def D(h,m,d):
    return 4*h+(m-d)**2+2*h*(m-d)-m*m-2*m-4

# Exact maximum origin occupancy from F(a)<h.
# Small pair lifts: h=4,6 handled separately in the proof.
pair=[]
for h in range(8,64,2):
    a=isqrt(4*h-5)-1
    assert F(a)<h and F(a+1)>=h
    d=a+2
    assert d<h-1 and D(h,64,d)>0
    pair.append((D(h,64,d),h,d))

# Three or more independent involution-pair differences.
basis=[]
for h in range(8,256,8):
    for r in range(3,8):
        k=2**r
        if h%k: continue
        a=min(h-k,isqrt(4*h-5)-1)
        d=a+2*r
        assert d<h-1 and D(h,64,d)>0
        basis.append((D(h,64,d),h,k,d))

# Rational corners in the large-order tail.
for A,B,h in [(Fraction(17,64),Fraction(3,4),64),
              (Fraction(3,16),Fraction(5,6),256),
              (Fraction(7,60),Fraction(14,15),512)]:
    C=2-2*A-2*B+A*B
    assert C*h>=2

print('pair rows',len(pair),'minimum',min(pair))
print('basis rows',len(basis),'minimum',min(basis))
print('PASS: all exact finite checks and rational tail corners')
