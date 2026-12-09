#!/usr/bin/env python3
"""Exact diagnostics for the stable-deficit saddle-band proof, not its premise."""
from fractions import Fraction as F
from itertools import product
from math import comb

def add(a,b):
 c=[0]*max(len(a),len(b))
 for i,x in enumerate(a): c[i]+=x
 for i,x in enumerate(b): c[i]+=x
 return c

def shift(a,j):return [0]*j+a

def weighted(a,t):return sum(x*t**i for i,x in enumerate(a))

def normdiff(a,b,t):
 return weighted([abs(x) for x in add(a,[-x for x in b])],t)

def rank_polys(N):
 v=[[1]]; A=[None,[1]]; Z=[None,[1]]
 for n in range(1,N):
  w=[[0] for _ in range(n+1)]
  for d,p in enumerate(v):
   for e in range(n+1):
    w[e]=add(w[e],shift(p,d if e<=d else n-1))
  v=w
  A.append([0]); Z.append([0])
  for d,p in enumerate(v):
   A[-1]=add(A[-1],p)
   Z[-1]=add(Z[-1],shift(p,d))
 return A,Z

def direct(n):
 A=[0]; Z=[0]
 for es in product(*(range(i) for i in range(1,n+1))):
  d=sum(es[h-1] if es[h]<=es[h-1] else h-1 for h in range(1,n))
  A=add(A,[0]*d+[1]); Z=add(Z,[0]*(d+es[-1])+[1])
 return A,Z

def trim(a):
 while len(a)>1 and a[-1]==0:a.pop()
 return a

def part(t,L):
 out=F(1)
 for i in range(1,L+1):out/=1-t**i
 return out

def choose(n,k):return comb(n,k) if 0<=k<=n else 0

if __name__=='__main__':
 N=24; A,Z=rank_polys(N); direct_checks=0
 for n in range(1,8):
  a,z=direct(n); assert trim(a)==trim(A[n][:]) and trim(z)==trim(Z[n][:]);direct_checks+=2
 tail_checks=0
 for t in map(F,['1/3','1/2','2/3','3/4','9/10']):
  delta=1-t; C=part(t,N); stable=weighted(Z[N],t)
  for n in range(2,N+1):
   assert weighted(A[n],t)<=n*stable
   assert weighted(Z[n],t)<=stable
   bound1=stable*C*(sum(h*t**(h-1) for h in range(n,N))+F(n*(n-1),2)*t**n/delta)
   assert stable-weighted(Z[n],t)<=bound1
   bound2=2*stable*C*t**(n-2)*(n*(n-1)+F((n-2)*(n-1),2)/delta)
   assert normdiff(A[n],Z[n],t)<=bound2
   assert normdiff(A[n],Z[N],t)<=5*n*n*C*t**(n-2)*stable/delta**2
   tail_checks+=5
 saddle_checks=0
 for D in range(10,101,5):
  for k in range(1,D//2+1):
   for a in range(min(D-k,D//4)):
    t=F(D-k-a,D-a); vals=[F(choose(D-d,k),choose(D,k))/t**d for d in range(D-k+1)]
    assert vals[a]==vals[a+1]==max(vals)
    for B in range(0,min(k//2,4)+1):
     for d in [0,a,min(D-k,a+1),min(D-k,2*a)]:
      left=F(choose(D-B-d,k-B),choose(D,k))
      right=F(choose(D-B,k-B),choose(D,k))*F(choose(D-d,k),choose(D,k))
      assert left>=right
      saddle_checks+=1
 print('PASS:',direct_checks,'direct rank counts,',tail_checks,'exact tail inequalities,',saddle_checks,'saddle/binomial identities')
