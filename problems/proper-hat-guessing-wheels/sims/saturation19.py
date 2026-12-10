#!/usr/bin/env python3
"""Exact scalar necessary length bounds and balanced interval upper constructions."""
from math import isqrt,sqrt

def step(q,s,t):
 return 0 if not t else max(0,q-1-s*q//t)

def path_lower(s):
 q=4*s;t=3*s-1;k=0
 while t>2*s:
  t=step(q,s,t);k+=1
 if t!=2*s:return 2*k+2
 return 2*k+3

def cycle_lower(s):
 if s<3:return 3
 q=4*s
 # C3 and C4 lose. For C5+, optimize exact restricted-support bootstrap
 # separately for every possible smaller endpoint success count p.
 best=10**100
 for p in range(s+1):
  A=q-1-p;B=q-1-(2*s-p);t0=A-1-s
  assert t0*B>s*A
  t=q-1-s*A//t0
  k=0
  # Terminal obstruction requires t*B > s*q.
  while t*B>s*q:
   t2=step(q,s,t)
   if t2>=t:break
   t=t2;k+=1
  if t*B<=s*q:best=min(best,k+5)
 return best

def upper(s):
 q=4*s;t=3*s-1;m=2
 while t>s:
  d=s*q//t;t=q-1-d;m+=1
  if t<=s:break
  e=min(q-1,s*q//(q-d));t=q-1-e;m+=1
 return m

def integral(n=1000000):
 return sum((sqrt(j+1)-sqrt(j))/(j+1) for j in range(n))
if __name__=='__main__':
 import sys
 vals=list(map(int,sys.argv[1:])) or [1,2,3,4,5,6,7,8,9,10,20,50,100,1000,10000]
 for s in vals:print(s,path_lower(s),cycle_lower(s),upper(s))
 print('integral partial',integral())
