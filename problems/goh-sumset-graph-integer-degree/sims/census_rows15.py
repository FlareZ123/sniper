#!/usr/bin/env python3
"""Necessary cardinality rows for the exact order-46 extremum.
Usage: python3 census_rows.py 46 or python3 census_rows.py 23.
Output columns b c s d b0 b1 c0 c1 s0 s1. For 23, d is weighted degree.
"""
import sys
from functools import lru_cache
p=23; q=46
@lru_cache(None)
def G(a,b,u):
    return min(a*b,min(a,b)*u,a*b-max(k*(min(p,a+b-k)-u) for k in range(min(a,b)+1)))
def support(a,b):return min(p,a+b-1) if min(a,b)>0 else 0
def kn(a,b):return min(((a+j-1)//j+(b+j-1)//j-1)*j for j in (1,2,p,q))
def rows46():
    for b in range(1,q):
      for c in range(2,q-b+1):
       for s in range(2*b+c-1,q):
        t=(9*s+4*b-1)//(4*b)
        if t>min(c-1,q-s):continue
        u=q-s
        if (kn(c,c)-1)*max(0,2*t-u)>c*(c-1):continue
        for c0 in range((c+1)//2,min(c,p)+1):
         c1=c-c0
         for b0 in range(max(0,b+c1-p),min(b,p-c0)+1):
          b1=b-b0;a0,a1=b0+c0,b1+c1
          even=max(support(a0,b0),support(a1,b1))
          odd=max(support(a0,b1),support(a1,b0))
          for s0 in range(max(even,s-p),min(p,s-odd)+1):
           s1=s-s0;u0,u1=p-s0,p-s1
           if c0 and min(c0-1,u0)+min(c1,u1)<t:continue
           if c1 and min(c1-1,u0)+min(c0,u1)<t:continue
           if c0*t>G(c0,c0,u0)+G(c0,c1,u1):continue
           if c1*t>G(c1,c1,u0)+G(c0,c1,u1):continue
           yield b,c,s,t,b0,b1,c0,c1,s0,s1

def rows23():
    for b in range(1,p):
      for c in range(1,p+1-b):
       for s in range(2*b+c-1,p):
        t=(9*s+4*b-1)//(4*b)
        if t<=min(2*c-1,2*(p-s)):yield b,c,s,t,b,0,c,0,s,0

if __name__=='__main__':
    qarg=int(sys.argv[1]);assert qarg in (23,46)
    rows=list(rows46() if qarg==46 else rows23())
    assert len(rows)==(3453 if qarg==46 else 100)
    for row in rows:print(*row)
