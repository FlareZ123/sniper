#!/usr/bin/env python3
"""Necessary weighted-prime quotient rows; all tests use integer bounds."""
from fractions import Fraction
from collections import Counter
from functools import lru_cache
import sys
p,N,D=map(int,sys.argv[1:4])
@lru_cache(None)
def G(a,b,u):
 return min(a*b,min(a,b)*u,a*b-max(k*(min(p,a+b-k)-u) for k in range(min(a,b)+1)))
def mass(a,b,k):return k*min(p,a+b-k)
def test(b,c,s,T):
 t=(T+1)//2;g=c-t;u=p-s
 if t>min(c,u) or T>2*c-1:return 'degree'
 if c*t>G(c,c,u):return 'goodmass'
 if (min(p,2*c-1)-1)*max(0,2*t-u)>c*(c-1):return 'reflection'
 for l in range(max(1,g+1),c+1):
  for k in range(max(1,g),min(b,c)+1):
   r=mass(c,c,l);e=mass(b,c,k)
   if 2*g*(l-g)<=k*l and k*r+2*(l-g)*e>k*l*p:return 'mixed'
   if k>=2*g and g*(k+l)<=k*l and k*r+2*l*e>k*l*p:return 'mixed'
 if 2*t-u>g:
  r=min(p,2*c-1)
  if r+min(p,b+c-1)>p:return 'separate'
  for k in range(max(1,2*g),min(b,c)+1):
   if 2*mass(b,c,k)>k*(p-r):return 'separate'
 # A disjoint component sumset is not excluded by the overlap filters.
 if s>=3*b+c-2:return 'D'
 h=s-b-c-t
 if h<0:return 'terminal-h'
 lb=max([1]+[(max(0,k*(mass(b,b,k)+mass(b,c,k))-k*k*s)+b*c-1)//(b*c) for k in range(1,min(b,c)+1)])
 for l in range(lb,b):
  z=min(u,s-b-c-l+1)
  if z<t:continue
  for pp in range(1,min(c,b-l)+1):
   w=b-l-pp
   if w>h:continue
   y=min(c,t+h-w)
   if y<t or pp*t>G(pp,y,z):continue
   return 'O'
 return 'terminal'
cs=Counter()
for b in range(1,p):
 for c in range(1,p-b+1):
  for s in range(2*b+c-1,p):
   T=(N*s+D*b-1)//(D*b)
   if T>min(2*c-1,2*(p-s)):continue
   typ=test(b,c,s,T);cs[typ]+=1
   if typ in ['O','D']:print(b,c,s,T,typ)
print(cs,file=sys.stderr)
