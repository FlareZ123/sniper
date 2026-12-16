#!/usr/bin/env python3
"""Exact finite boundary of A67's primitive sparse semiprime singleton theorem."""
from math import isqrt
def prime(n):return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def T(b,k,x,y):return sum((t*y+k-t-2*j-x)%b==0 for t in range(1,k+1) for j in range(k-t+1))
N=0;good=[]
for p in (5,7,11,13):
 for k in range(p,15):
  for q in range(max(p,k)+1,k*(k+1)//2+1):
   if not prime(q):continue
   for x in range(k):
    N+=1
    if all(T(p,k,x,y)==q*T(p*q,k,x,y) for y in (0,2,-2,3)):good.append((p,q,k,x))
print(N,good)
assert N==3764 and not good
