#!/usr/bin/env python3
"""Independent exact positive witnesses, upper bounds, and frontier accounting."""
from itertools import combinations
from math import comb
from pathlib import Path
from collections import Counter
from profiles import pbound,profiles,BASE
import sys
T=[sum(1<<i for i in t) for t in combinations(range(10),3)]
U=[sum(1<<i for i in t) for t in combinations(range(10),4)]
W=set()
for line in (BASE/'witnesses.txt').read_text().splitlines():
 m,h=line.split();m=int(m);h=int(h,16);assert 0<=h<1<<120 and m not in W
 A={t for i,t in enumerate(T) if h>>i&1}
 B={u for u in U if not any(t&u==t for t in A)}
 assert A=={t for t in T if not any(t&u==t for u in B)}
 assert len(A)+len(B)==m,(m,len(A),len(B));W.add(m)
assert W==set(range(60,191))|{192,193,194,195,198,199,204,210} or W==set(range(59,191))|{192,193,194,195,198,199,204,210}
print('Explicit witnesses checked:',len(W),'minimum',min(W))
# Kruskal-Katona shadow lower bound: greedy 7-binomial representation.
def kk(a):
 res=0
 for k in range(7,0,-1):
  if not a:break
  j=k
  while comb(j+1,k)<=a:j+=1
  a-=comb(j,k);res+=comb(j,k-1)
 assert a==0
 return res
assert all(210+a-kk(a)<=190 for a in range(5,121))
assert 210+4-kk(4)<=192 and 210+3-kk(3)<=195
# For 0<=m<=52 all possible side counts violate a necessary incidence inequality.
for m in range(53):
 for a in range(m+1):
  b=m-a;E=7*a+b-210;F=4*b+a-120
  assert E<0 or F<0 or pbound(3*a,45,3*F)>2*E,(m,a,b)
print('All 116 upper-shadow inequalities and m <= 52 numeric exclusions checked.')
# Each provided TSV must have been produced by certify.py with checked LRAT proofs.
# A missing or nonverified mask is NOT an exclusion. The TSV is an accounting log,
# not a substitute for generating and checking the proof itself.
if len(sys.argv)>1:
 masks=set(map(int,(BASE/'links.txt').read_text().split()))
 assert Counter(x.bit_count() for x in masks)==dict(enumerate([1,1,2,5,11,25,63,148,345,771,1637,3252]))
 for spec in sys.argv[1:]:
  stage,lo,hi,*logs=spec.split(':');stage,lo,hi=map(int,(stage,lo,hi))
  active={mask for mask in masks if profiles(mask,hi,lo,stage)}
  certified=set();unknown=set();statuses=Counter()
  for log in logs:
   for line in Path(log).read_text().splitlines():
    z=line.split('\t');mask=int(z[0]);assert mask in masks;statuses[z[1]]+=1
    if z[1]=='verified':
     assert z[6].startswith('VERIFIED RUP UNSAT:')
     certified.add(mask)
    elif z[1]!='trivial':unknown.add(mask)
  missing=active-certified
  print(stage,lo,hi,'active',len(active),'verified',len(active&certified),'missing',len(missing),'statuses',dict(statuses))
  if hi<=58:assert not missing
