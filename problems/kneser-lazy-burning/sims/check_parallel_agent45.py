#!/usr/bin/env python3
from itertools import combinations
from math import comb

def cases(k,r):
 n=k*r
 full=(1<<n)-1
 vertices=[sum(1<<j for j in c) for c in combinations(range(n),k)]
 def word(w): return sum(1<<(i*r+a) for i,a in enumerate(w))
 seeds={word([a]*k) for a in range(r-1)}
 for j in range(1,k):
  for b in range(1,r):
   w=[0]*k; w[j]=b; seeds.add(word(w))
 for j in range(1,k):
  seeds.add(sum(1<<(i*r) for i in range(k) if i!=j) | 2)
 assert len(seeds)==n-1
 def partitions(mask):
  if mask==0:
   yield (); return
  low=mask&-mask; rem=mask^low
  rest=[i for i in range(n) if rem>>i&1]
  for tail in combinations(rest,k-1):
   a=low|sum(1<<i for i in tail)
   for p in partitions(mask^a): yield (a,)+p
 ps=list(partitions(full))
 def step(B):
  C=set(B)
  for p in ps:
   missing=[a for a in p if a not in B]
   if len(missing)==1:C.add(missing[0])
  return C
 def clog(x,b):
  t=0;z=1
  while z<x:z*=b;t+=1
  return t
 T=1 if k==1 else 8+2*clog(k-1,2)+clog(k-(k+r-1)//r,r-1)
 B=seeds; t=0; counts=[len(B)]
 while len(B)<len(vertices):
  C=step(B); assert C!=B
  B=C;t+=1;counts.append(len(B))
 assert t<=T
 assert comb(n,k)==len(B)
 print(f'k={k} r={r} n={n}: vertices={len(B)}, partitions={len(ps)}, rounds={t}, bound={T}, sizes={counts}')
 return len(B),len(ps)
if __name__=='__main__':
 caseset=[(1,r) for r in range(3,10)]+[(2,r) for r in range(3,8)]+[(3,3),(3,4),(4,3),(5,3)]
 v=e=0
 for k,r in caseset:
  a,b=cases(k,r);v+=a;e+=b
 print('PASS',len(caseset),v,e)
