#!/usr/bin/env python3
"""All normalized simple rank-three four-row target partitions with |L|=5.
The source profile is (0,1,2,2) or (1,1,1,2). Destination counts by L/O
are normalized inside each row. Simultaneous row permutations preserving
source row type and reversal (optional) reduce the full set.
"""
from itertools import product,combinations_with_replacement,permutations
from pathlib import Path
import argparse
C={}
for nl in range(3):
 C[nl]=[(ls+os,tuple(ls.count(j) for j in range(4)),tuple(os.count(j) for j in range(4))) for ls in combinations_with_replacement(range(4),nl) for os in combinations_with_replacement(range(4),3-nl)]

def gen(profile):
 # normalize row tuple by permutations of same source row type, acting
 # simultaneously on destination indices. No need for reversal reduction.
 perms=[p for p in permutations(range(4)) if all(profile[i]==profile[p[i]] for i in range(4))]
 def canon(rows):
  for p in perms:
   q=[]
   for i in range(4):
    nl=profile[i];r=rows[p[i]];inv=[p.index(j) for j in range(4)]
    q.append(tuple(sorted(inv[v] for v in r[:nl]))+tuple(sorted(inv[v] for v in r[nl:])))
   if tuple(q)<rows:return False
  return True
 def rec(i,left,lc,rows):
  if i==4:
   if canon(tuple(rows)):yield tuple(rows)
   return
  for r,L,O in C[profile[i]]:
   l=tuple(left[j]-L[j]-O[j] for j in range(4));ll=tuple(lc[j]+L[j] for j in range(4))
   if min(l)<0 or max(ll)>2:continue
   rows.append(r);yield from rec(i+1,l,ll,rows);rows.pop()
 yield from rec(0,(3,3,3,3),(0,0,0,0),[])

def encode(profile,rows):
 L=0;T=[0]*4
 for i,r in enumerate(rows):
  for j,d in enumerate(r):
   v=3*i+j;T[d]|=1<<v
   if j<profile[i]:L|=1<<v
 assert L.bit_count()==5 and all(t.bit_count()==3 for t in T)
 return L,T

def main():
 p=argparse.ArgumentParser();p.add_argument('--out',type=Path);args=p.parse_args();f=args.out.open('w') if args.out else None
 total=0
 for profile in [(0,1,2,2),(1,1,1,2)]:
  n=0
  for rows in gen(profile):
   L,T=encode(profile,rows)
   if f:print(4,L,*T,file=f)
   n+=1
  total+=n;print(profile,n)
 print('TOTAL',total)
 if f:f.close()
if __name__=='__main__':main()
