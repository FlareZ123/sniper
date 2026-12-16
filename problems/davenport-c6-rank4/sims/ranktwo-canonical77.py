#!/usr/bin/env python3
from itertools import product, permutations
from collections import Counter
from pathlib import Path
import sys
G=range(4,16)
STAB=[]
for A in permutations([1,2,3]):
 for B in permutations([1,2,3]):
  for s,t in product(range(4),repeat=2):
   sh=[0,s,t,s^t]; low=[0,*B];high=[0,*A]
   p=tuple(((high[g>>2]<<2)|(low[g&3]^sh[g>>2]))-4 for g in G)
   if p[0]==0:STAB.append(tuple(p.index(i) for i in range(12)))
assert len(set(STAB))==48
inv=(0,1,3,2,4)
def det(a,b):return ((a//5)*(b%5)-(a%5)*(b//5))%5
trans={}
for a,b in product(range(1,25),repeat=2):
 d=det(a,b)
 if d:trans[a,b]=tuple(5*(det(v,b)*inv[d]%5)+det(a,v)*inv[d]%5 for v in range(25))
from functools import lru_cache
@lru_cache(None)
def canonical_projection(y):
 ans=None;maps=[]
 for p in STAB:
  z=tuple(y[i] for i in p)
  a=next(v for v in z if v);b=next(v for v in z if det(a,v));t=trans[a,b]
  key=tuple(t[v] for v in z)
  if ans is None or key<ans:ans=key;maps=[p]
  elif key==ans:maps.append(p)
 return ans,maps
def canon(y,m):
 z,maps=canonical_projection(y)
 return z,min(''.join(m[i] for i in p) for p in maps)
Y=[tuple(map(int,s.split()[1:13])) for s in open('projections.txt')]
D={};ct=Counter()
for fn in sys.argv[1:]:
 for line in open(fn):
  n,f,d,i,m=line.split();n,f,d,i=map(int,(n,f,d,i));key=canon(Y[n],m)
  ct[f]+=1
  if key not in D:D[key]=[1<<f,{i},1]
  else:D[key][0]|=1<<f;D[key][1].add(i);D[key][2]+=1
# Deterministic canonical keys, sorted by decreasing largest majority multiplicities for initial easy cases.
items=sorted(D.items(),key=lambda z:(-sum(int(c)**2 for c in z[0][1]),z[0]))
for i,((y,m),(f,ids,n)) in enumerate(items):
 print(i,f,m,*y,n,','.join(map(str,sorted(ids))))
print('input',dict(ct),'unique',len(D),'by form mask',dict(Counter(v[0] for v in D.values())),file=sys.stderr)
