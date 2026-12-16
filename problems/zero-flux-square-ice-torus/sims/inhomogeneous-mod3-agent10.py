#!/usr/bin/env python3
"""Exact Z[e^(i*pi/3)] row transfer for arbitrary local six-vertex weights."""
from collections import defaultdict
from itertools import product
import random

# z^2=z-1. Integers (x,y) represent x+y*z.
def add(x,y):return x[0]+y[0],x[1]+y[1]
def mul(x,y):
 a,b=x;c,d=y
 return a*c-b*d,a*d+b*c+b*d

def count(w,h,A,B):
 groups=[[] for _ in range(w+1)]
 for m in range(1<<w):groups[m.bit_count()].append(m)
 total=(0,0);center=(0,0)
 for p,masks in enumerate(groups):
  adj=[]
  for y in range(h):
   row={u:[] for u in masks}
   for u,v in product(masks,repeat=2):
    for s in (0,1):
     l=s;weight=(1,0)
     for x in range(w):
      bot,top=u>>x&1,v>>x&1;r=l+bot-top
      if r not in (0,1):break
      a,b=A[y*w+x],B[y*w+x]
      if bot!=top:factor=(b,a-b) if bot else (a,b-a)
      else:factor=(a if bot!=l else b,0)
      weight=mul(weight,factor);l=r
     else:
      assert l==s
      if weight!=(0,0):row[u].append((v,s,weight))
   adj.append(row)
  for u in masks:
   dp={(u,0):(1,0)}
   for row in adj:
    nxt=defaultdict(lambda:(0,0))
    for (v,t),n in dp.items():
     for z,s,weight in row[v]:key=z,(t+s)%3;nxt[key]=add(nxt[key],mul(n,weight))
    dp=nxt
   for t in range(3):
    n=dp.get((u,t),(0,0));total=add(total,n)
    if (2*p-w)%3==0 and (2*t-h)%3==0:center=add(center,n)
 return total,center

if __name__=='__main__':
 rng=random.Random(10)
 from math import prod
 for w,h in [(4,4),(4,6),(6,4)]:
  for trial in range(5):
   a=[rng.randrange(1,5) for _ in range(w*h)]
   b=[x+rng.choice((-1,1)) for x in a]
   if trial==0:b[0]=a[0]
   if trial==1:b=[max(0,x-1) for x in a]
   if trial==2:b[1]=a[1]+2
   z,z0=count(w,h,a,b)
   delta=(3*z0[0]-z[0],3*z0[1]-z[1]);expected=(2*prod(x-y for x,y in zip(a,b)),0)
   assert delta==expected,(w,h,trial,delta,expected)
   print(w,h,trial,delta)
