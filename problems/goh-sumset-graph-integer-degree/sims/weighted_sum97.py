#!/usr/bin/env python3
"""Exact scalar comparisons for the weighted AP-sumset theorem."""
from fractions import Fraction
n=0
for p in range(29,280,2):
 m=(p+1)//2;t0=(p+6)//7;b0=m+1-2*t0;s0=p+1-2*t0
 assert 1<=t0<=b0 and s0>0
 for t in range(2,p):
  b=m+2-3*t
  if b<2:continue
  n+=1;s=2*b+t
  assert b0*t0*s>b*t*s0,(p,t,b)
  assert b0*(2*t0-1)*s>b*(2*t-1)*s0,(p,t,b)
assert Fraction(4*(281+5),95)<Fraction(3*281,70)
print('126 odd orders,',n,'split cap lines, strict at both endpoints')
