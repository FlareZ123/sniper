#!/usr/bin/env python3
"""Exact maximal pair-sum coincidence patterns for small numbers of labels."""
from fractions import Fraction as F
from itertools import combinations,combinations_with_replacement
from math import lcm,gcd

def solve(A,b):
 n=len(A); a=[[F(x) for x in row]+[F(y)] for row,y in zip(A,b)]
 for i in range(n):
  piv=next((k for k in range(i,n) if a[k][i]),None)
  if piv is None:return None
  a[i],a[piv]=a[piv],a[i];d=a[i][i];a[i]=[x/d for x in a[i]]
  for k in range(n):
   if k==i:continue
   d=a[k][i]
   if d:a[k]=[x-d*y for x,y in zip(a[k],a[i])]
 return [row[-1] for row in a]

def patterns(d):
 n=d-1;pairs=list(combinations_with_replacement(range(d),2));rel=[];rows=set()
 for p,q in combinations(pairs,2):
  if set(p)&set(q) or p[0]==p[1] and q[0]==q[1]:continue
  a=tuple(sum(i>k for i in p)-sum(i>k for i in q) for k in range(n))
  if not min(a)<0<max(a):continue
  g=0
  for x in a:g=gcd(g,x)
  a=tuple(x//g for x in a)
  if next(x for x in a if x)<0:a=tuple(-x for x in a)
  rows.add(a);rel.append((p,q,a))
 rows=sorted(rows); unit=[tuple(int(i==j) for j in range(n)) for i in range(n)];out={}
 for r in range(n):
  for eq in combinations(rows,r):
   for fix in combinations(unit,n-r):
    g=solve(eq+fix,[0]*r+[1]*(n-r))
    if g is None or min(g)<1:continue
    scale=lcm(*(x.denominator for x in g));g=[int(x*scale) for x in g];z=[0]
    for x in g:z.append(z[-1]+x)
    pat=frozenset(i for i,(_,_,a) in enumerate(rel) if sum(x*y for x,y in zip(g,a))==0)
    if pat not in out or z[-1]<out[pat][-1]:out[pat]=z
 maximal={p:z for p,z in out.items() if not any(p<q for q in out)}
 print('d',d,'hyperplanes',len(rows),'feasible patterns',len(out),'maximal',len(maximal),'max witness',max(z[-1] for z in maximal.values()))
 return sorted(maximal.values())
if __name__=='__main__':
 for d in [4,5]:print(patterns(d))
