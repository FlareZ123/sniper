#!/usr/bin/env python3
"""Exact 10g-cell skew-period quotient certificates for a collinear triple
with normalized distinct mod-five residues and a parallel pair.
Coordinates: B at y=0, C={(0,1),(b,1)}, B subset gZ, gcd(g,b)=1.
"""
from collections import Counter
from math import gcd
from random import Random

def construction(g,b,k=1):
 assert g>=1 and gcd(g,b)==1 and 1<=k<=4
 alpha=g*k
 target=(-b*pow(k,-1,5))%5
 ms=[m for m in range(g+1) if (g-2*m)%5==target]
 if not ms:return None
 m=ms[0];ds=[3]*m+[0]*(g-m)
 # x_-1=0; d_j=z_j-x_(j-1), x_j-x_(j-1)=+1 or -1
 prev=0;out=[]
 for n,d in enumerate(ds):
  x=(prev+(1 if d==0 else -1))%5
  z=(prev+d)%5
  d_next=ds[(n+1)%g]
  # row0 negative if next state 0, positive otherwise
  # row1 positive if current state 0, negative otherwise
  E=1 if d_next==3 else -1
  O=1 if d==0 else -1
  p=(x-(4 if E==-1 else 0))%5
  q=(z+(2 if O==1 else -2))%5
  # Negative tile anchored at nominal rightmost core cell, +2alpha.
  out.append((E,n*b+alpha*p+(2*alpha if E==-1 else 0),0))
  out.append((O,n*b+alpha*q+(2*alpha if O==-1 else 0),1))
  prev=x
 assert prev==target
 return (5*g,(b+2*alpha)%(5*g),2),out

def check(g,b,k=1,B=None):
 ans=construction(g,b,k)
 if ans is None:return False
 (w,s,h),tiles=ans
 def label(x,y):
  q,r=divmod(y,h);return (x-q*s)%w+w*r
 if B is None:B=[0,g*k,2*g*k]
 assert {x%(5*g) for x in B}=={0,g*k,2*g*k%(5*g)}
 A=[(x,0) for x in B]+[(0,1),(b,1)]
 C=Counter(label(x+j*u,y+j*v) for j,x,y in tiles for u,v in A)
 assert len(tiles)==2*g and len(C)==10*g and all(c==1 for c in C.values())
 return True
if __name__=='__main__':
 cnt=cells=0
 for a in range(1,151):
  for b in range(1,151):
   if gcd(a,b)!=1:continue
   if check(a,b):cnt+=1;cells+=10*a
   else:assert a<4
 rng=Random(84)
 for _ in range(1000):
  a=rng.randrange(4,300);b=rng.randrange(1,10**20)
  if gcd(a,b)!=1:continue
  assert check(a,b);cnt+=1;cells+=10*a
 print('AP PASS',cnt,'covers;',cells,'cells')
 cnt=cells=0
 for _ in range(3000):
  g=rng.randrange(4,300);b=rng.randrange(1,10**20)
  if gcd(g,b)!=1:continue
  k=rng.randrange(1,5)
  B=[g*(k*j+5*rng.randrange(-10**10,10**10)) for j in range(3)]
  assert check(g,b,k,B);cnt+=1;cells+=10*g
 print('general triple PASS',cnt,'covers;',cells,'cells')
