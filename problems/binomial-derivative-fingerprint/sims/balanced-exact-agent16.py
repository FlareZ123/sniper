#!/usr/bin/env python3
"""Exact bounded search for balanced fingerprint/anchor gaps."""
from math import prod
import sys,time

def fp(k,r,m,C):
 return prod(range(k-r,k-r+2*m))-C*prod(range(r-m+1,r+1))
def crossing(k,r,m,C,x):
 # x > B, B = k-1-r+2*m
 return prod(x-i for i in range(k-r,k-r+2*m))-C*prod(x+j for j in range(r-m+1,r+1))
def scan(m,limit):
 hits=0;coll=0
 # Strict orientation s>0, s<A, etc. r in [m+1,(k+m-2)//2].
 for k in range(m+4,limit+1):
  C=prod(range(k+1,k+m+1));lo=m+1;hi=(k+m-2)//2
  if lo>hi:continue
  # unique sign crossing in r. Use exact integer comparisons only.
  while lo<hi:
   mid=(lo+hi)//2
   if fp(k,mid,m,C)>0:lo=mid+1
   else:hi=mid
  r=lo
  if fp(k,r,m,C):continue
  hits+=1
  # Unique real anchor; binary search exact integer crossing.
  B=k-1-r+2*m;lo=B+1;hi=B+k+m+r+B+1
  assert crossing(k,r,m,C,hi)>0
  while lo<hi:
   mid=(lo+hi)//2
   if crossing(k,r,m,C,mid)<0:lo=mid+1
   else:hi=mid
  x=lo;good=crossing(k,r,m,C,x)==0;coll+=good
  print('FINGERPRINT',m,k,r,x,good,flush=True)
 print('PASS' if not coll else 'COUNTEREXAMPLE',m,limit,'hits',hits,'positive collisions',coll,flush=True)
 return coll
if __name__=='__main__':
 for m in range(int(sys.argv[1]),int(sys.argv[2])):
  scan(m,32*m*m)
