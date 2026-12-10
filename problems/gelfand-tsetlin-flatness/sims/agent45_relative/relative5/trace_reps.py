#!/usr/bin/env python3
# Lex-normal commuting-residue classes of the left word and right pair,
# followed by simultaneous residue negation (odd characteristic).
from sys import argv
from pathlib import Path
from collections import Counter
from functools import lru_cache
p=5
@lru_cache(None)
def normal(w):
 a=[]
 for r in map(int,w):
  i=len(a)
  while i>0 and (a[i-1]-r)%p not in (0,1,p-1) and a[i-1]>r:i-=1
  # Inserting only past larger letters is not sufficient in general;
  # scan the entire commuting suffix to find the earliest larger letter.
  j=len(a);i=j
  while j>0 and (a[j-1]-r)%p not in (0,1,p-1):
   j-=1
   if a[j]>r:i=j
  a.insert(i,r)
 return ''.join(map(str,a))
def rep(w,n):
 t=''.join(str((-int(x))%p) for x in w)
 return min(normal(w[:n])+normal(w[n:]),normal(t[:n])+normal(t[n:]))
n=int(argv[1]);root=Path(argv[2]);out=Path(argv[3]);groups={}
with (root/f'plan{n+2}.dat').open() as f:
 np,no,ns=map(int,next(f).split())
 for _ in range(ns):
  w,c=next(f).split();c=int(c);r=rep(w,n)
  if r not in groups:groups[r]=[w,c,1]
  else:
   assert groups[r][1]==c,(w,r,groups[r],c)
   groups[r][2]+=1
   groups[r][0]=min(w,groups[r][0])
with out.open('w') as f:
 for w,c,k in sorted(groups.values()):print('BAD',w,f'0/{c}',file=f)
with out.with_suffix('.weights').open('w') as f:
 for w,c,k in sorted(groups.values()):print(w,c,k,file=f)
print('full sectors',ns,'representative sectors',len(groups),'full size',no,'representative size',sum(c for w,c,k in groups.values()),'weighted size',sum(c*k for w,c,k in groups.values()))
assert sum(c*k for w,c,k in groups.values())==no
