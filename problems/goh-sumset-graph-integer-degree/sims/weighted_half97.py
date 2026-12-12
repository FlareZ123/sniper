#!/usr/bin/env python3
"""Finite split-pool comparison for every weight parameter theta in [0,1]."""
n=0
for p in range(29,546,2):
 m=(p+1)//2;t0=(p+6)//7;b0=m+1-2*t0;s0=p+1-2*t0
 assert 1<=t0<=b0 and s0>0
 for t in range(2,p):
  b=m+2-3*t
  if b<2:continue
  n+=1;s=2*b+t
  assert b0*t0*s>b*t*s0
  assert b0*(t0-1)*s>b*(t-1)*s0
print('259 odd orders,',n,'split cap lines, strict at theta=0 and 1')
