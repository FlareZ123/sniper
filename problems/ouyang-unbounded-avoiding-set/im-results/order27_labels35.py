#!/usr/bin/env python3
"""Classify four-label central ternary sets in the three groups of order27.

Anchored sets are enumerated literally. A centered factorization is checked
by all 27 ternary sums. The three exceptional cyclic affine classes are
separately excluded by small27_check35.py; this file does not run occupancy.
"""
from itertools import product,combinations
from collections import Counter
from math import gcd
import json,pathlib
ROOT=pathlib.Path(__file__).parent
CENTRAL=tuple(v for v in product(range(3),repeat=4) if sum(v)==4)
DIGITS=tuple(product(range(3),repeat=3))
assert len(CENTRAL)==19 and len(DIGITS)==27

def check(factors):
 def add(a,b):
  out=0;base=1
  for d in factors:
   out+=((a%d+b%d)%d)*base;a//=d;b//=d;base*=d
  return out
 A=[[add(x,y) for y in range(27)] for x in range(27)]
 neg=[next(y for y in range(27) if A[x][y]==0) for x in range(27)]
 def image(v,s):
  x=0
  for c,t in zip(v,s):
   for _ in range(c):x=A[x][t]
  return x
 total=0;bad=[];hist=Counter()
 for rest in combinations(range(1,27),3):
  s=(0,)+rest
  if len({image(v,s) for v in CENTRAL})!=19:continue
  total+=1;centers=[]
  for z in s:
   T=[A[t][neg[z]] for t in s if t!=z]
   if len({image(v,T) for v in DIGITS})==27:centers.append(z)
  hist[len(centers)]+=1
  if not centers:bad.append(s)
 orbits={}
 if factors==(27,):
  units=[u for u in range(27) if gcd(u,27)==1]
  for s in bad:
   key=min(tuple(sorted((u*(x-z))%27 for x in s)) for z in s for u in units)
   orbits[key]=orbits.get(key,0)+1
  assert orbits=={(0,1,3,8):72,(0,1,3,10):72,(0,1,3,11):72}
 else:assert not bad
 return {'factors':factors,'anchored_central_sets':total,'factorization_center_histogram':dict(sorted(hist.items())),'nonfactorization_sets':len(bad),'nonfactorization_cyclic_orbits': [{'labels':s,'anchored_count':v} for s,v in sorted(orbits.items())]}

if __name__=='__main__':
 results=[check(f) for f in [(27,),(3,9),(3,3,3)]]
 assert [r['anchored_central_sets'] for r in results]==[648,1008,1872]
 (ROOT/'order27_labels35.json').write_text(json.dumps(results,indent=2)+'\n')
 print(json.dumps(results,indent=2))
