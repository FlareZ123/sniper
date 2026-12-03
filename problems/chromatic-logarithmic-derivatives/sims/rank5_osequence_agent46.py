#!/usr/bin/env python3
# Exact rank-five low-z envelope from normalized multicomplex density.
import math
from fractions import Fraction
N=4096;END=3796;r=5

def moments(d,b):
 q=[math.comb(j+r-1,r-1)*b**j*N**(d-j) for j in range(d+1)]
 A=sum(q);B=sum(j*q[j] for j in range(d+1));C=sum(j*(j+1)*q[j] for j in range(d+1))
 if not B:return Fraction(0)
 u=Fraction(B,A);v=Fraction(C,B);m=min(u,v/2)
 return m*(v-m)

def check(d,a,b):return moments(d,b)<d+Fraction(N*N,(N-a)**2)

def intervals(d):
 # Certify a union of integer grid intervals, with exact comparisons.
 # Fixed grid of width 16; only refine failed boundaries for a compact table.
 result=[]
 for a in range(0,END,16):
  b=min(END,a+16)
  if check(d,a,b):result.append((a,b))
  else:
   for s in range(a,b):
    if check(d,s,s+1):result.append((s,s+1))
 out=[]
 for a,b in result:
  if out and out[-1][1]==a:out[-1]=(out[-1][0],b)
  else:out.append((a,b))
 return out
if __name__=='__main__':
 for d in range(1,51):print(d,intervals(d))
