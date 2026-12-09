#!/usr/bin/env python3
"""Complete parity-row sieve for Z/2 x F_19.
Usage: python3 residual-order38-rows44.py ordinary > rows.txt
       python3 residual-order38-rows44.py slope > rows.txt
"""
from sys import argv,stderr
from functools import lru_cache
assert len(argv)==2 and argv[1] in ("ordinary","slope")
ordinary=argv[1]=="ordinary"
num,den=(21,11) if ordinary else (24,11)
p=19;q=2*p
def L(a,b):return min(p,a+b-1) if min(a,b)>0 else 0
@lru_cache(None)
def good(a,b,u):
    # Pollard: number of ordered representations inside u sums.
    return min(a*b,min(a,b)*u,a*b-max(k*(min(p,a+b-k)-u) for k in range(min(a,b)+1)))
count=0;rows=0;profiles=set()
for b in range(1,p):
 for c in range(2,q-b+1):
  for s in range(2*b+c-1,q):
   t=num*s//(den*b)+1
   if t>min(c-int(ordinary),q-s):continue
   count+=1;g=c-t
   for b0 in range(b+1):
    b1=b-b0
    for c0 in range((c+1)//2,c+1):
     c1=c-c0;a0=b0+c0;a1=b1+c1
     if max(a0,a1)>p:continue
     lo0=max(L(a0,b0),L(a1,b1));lo1=max(L(a0,b1),L(a1,b0))
     for s0 in range(lo0,min(p,s-lo1)+1):
      s1=s-s0
      if s1>p:continue
      u0=p-s0;u1=p-s1
      if c0 and min(c0,u0)+min(c1,u1)<t:continue
      if c1 and min(c1,u0)+min(c0,u1)<t:continue
      if c0 and good(c0,c0,u0)+good(c0,c1,u1)-int(ordinary)*max(0,c0-s0)<c0*t:continue
      if c1 and good(c1,c1,u0)+good(c0,c1,u1)-int(ordinary)*max(0,c1-s0)<c1*t:continue
      rows+=1;profiles.add((b,c,s,t,g))
      print(b,c,s,t,g,b0,c0,s0)
print("scalar",count,"profiles",len(profiles),"parity rows",rows,file=stderr)
assert (count,len(profiles),rows)==((307,185,1095) if ordinary else (251,107,363))
