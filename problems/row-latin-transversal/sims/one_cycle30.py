#!/usr/bin/env python3
"""Literal matching enumeration for the one-cycle + fixed-point theorem.
No path formulas are used for computing the two-hole extension graph.
"""
from itertools import permutations
import sys

def precompute(L,f,b,deficiency):
 n=L+f; target=n-deficiency-1
 B=tuple((i+1)%L if i<L else i for i in range(n))
 # Deficiency after choosing Q: two holes each side (2), or one (1).
 E=[[0]*n for _ in range(n)]
 def rec(i,left,right,c,t):
  if t==target:
   if c!=b:return
   X=[j for j in range(n) if not (left>>j)&1]
   Y=[j for j in range(n) if not (right>>j)&1]
   for k in X:
    for h in Y:
     if deficiency==2:
      E[k][h] |= sum(1<<(x*n+y) for x in X if x!=k for y in Y if y!=h)
     else:
      E[k][h] |= sum(1<<x for x in X if x!=k)
   return
  if i==n or c>b or t-c>target-b or t+n-i<target:return
  rec(i+1,left,right,c,t)
  for h,cc in ((i,0),(B[i],1)):
   if not (right>>h)&1:
    rec(i+1,left|(1<<i),right|(1<<h),c+cc,t+1)
 rec(0,0,0,0,0)
 return E

def onehole_formula(L,f,Q,b):
 lo=max(0,b-f);hi=min(b,L-2);good=0
 if any(Q[k]==k for k in range(L,L+f)):return (1<<L)-1
 for x in range(L):
  for k,h in enumerate(Q):
   if h>=L:continue
   if k>=L:
    d=(x-h)%L
    if b-f+1<=d<=b:good|=1<<x;break
   elif k!=x:
    j=(k-x)%L;z=(h-x)%L or L
    if z<=j:l,r=j-z,L-z-1
    else:l,r=L-z,L-z+j-1
    if max(l,lo)<=min(r,hi):good|=1<<x;break
 return good

def union(E,Q):
 z=0
 for k,h in enumerate(Q):z|=E[k][h]
 return z

def main(maxn=8):
 count=[0,0];sharp=[]
 for n in range(4,maxn+1):
  for L in range(2,n+1):
   f=n-L
   for deficiency in (1,2):
    if deficiency==2 and f==0:continue
    for b in range(1,n-deficiency-1):
     a=n-deficiency-1-b
     if a<1:continue
     E=precompute(L,f,b,deficiency)
     for Q in permutations(range(n)):
      z=union(E,Q);count[deficiency-1]+=1
      if deficiency==1:
       actual=z&((1<<L)-1)
       assert actual==onehole_formula(L,f,Q,b),(n,L,b,Q,actual)
       assert L-actual.bit_count() <= (1 if f<=1 else 0),(n,L,b,Q,actual)
       if L==3 and f==1:assert actual.bit_count()==L
      else:
       rows=[(z>>(x*n))&((1<<n)-1) for x in range(n)]
       assert all(rows[x]&((1<<L)-1)==(1<<L)-1 for x in range(L)),(n,L,b,Q)
       assert all((rows[j]>>j)&1 for j in range(L,n)),(n,L,b,Q)
       uc=sum(r==(1<<n)-1 for r in rows)
       us=sum(all((r>>y)&1 for r in rows) for y in range(n))
       assert min(uc,us)>=(n+1)//2,(n,L,b,Q,uc,us)
       if f>=3:assert all(rows[x]==(1<<n)-1 for x in range(L))
       if f>=L+1:assert min(uc,us)>=n-2
  print('through',n,'literal one-hole / two-hole cases',count,flush=True)
 for L in range(3,6):
  for f in (L-1,L):
   if f<3:continue
   n=L+f;a=L-1 if f==L else L-2;b=L-2
   Q=tuple([(i+1)%L for i in range(L)]+[L+(i+1)%f for i in range(f)])
   E=precompute(L,f,b,2);z=union(E,Q)
   assert all((z>>(x*n))&((1<<n)-1)==(1<<n)-1 for x in range(L))
   P=tuple(list(range(L))+[L+(i+1)%f for i in range(f)])
   assert sum((z>>(x*n+P[x]))&1 for x in range(n))==L
   sharp.append(n)
 print('sharp distinct-color cases',sharp,'PASS')
if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 8)
