#!/usr/bin/env python3
"""Enumerate all codegree-four edge-root side types, with A-label quotient."""
from itertools import permutations, product, combinations
from collections import Counter
P=list(permutations(range(4))); pairs=list(combinations(range(4),2)); pindex={p:i for i,p in enumerate(pairs)}
def perm_edges(E,p):
 return sum(1<<pindex[tuple(sorted((p[i],p[j])))] for k,(i,j) in enumerate(pairs) if E>>k&1)
def perm_mask(m,p):return sum(1<<p[i] for i in range(4) if m>>i&1)
MP=[[perm_mask(m,p) for m in range(16)] for p in P]; EP=[[perm_edges(e,p) for e in range(64)] for p in P]
def code(E,rows):return E<<16 | sum(m<<(4*i) for i,m in enumerate(rows))
def unpack(k):return k>>16,tuple((k>>(4*i))&15 for i in range(4))
def canonicalA(E,rows):return min(code(EP[j][E],tuple(MP[j][m] for m in rows)) for j in range(24))
def canonicalQA(E,rows):return min(canonicalA(E,r) for r in set(permutations(rows)))
def valid(E,rows):
 edges=E.bit_count()+sum(m.bit_count() for m in rows)
 if not 6<=edges<=8:return False
 deg=[0]*4
 for i,j in pairs:
  if E>>pindex[i,j]&1:deg[i]+=1;deg[j]+=1
 if any(all(E>>pindex[ij]&1 for ij in combinations(T,2)) for T in combinations(range(4),3)):return False
 for m in rows:
  if any(E>>pindex[i,j]&1 and m>>i&1 and m>>j&1 for i,j in pairs):return False
 for i in range(4):
  d=deg[i]+sum(m>>i&1 for m in rows)
  if not 2<=d<=4:return False
 return True
if __name__=='__main__':
 sides=set();both=set()
 # enumerate sparse Q-A incidences; at least one per Q, <=3 each
 for rows in product(range(1,15),repeat=4):
  total=sum(m.bit_count() for m in rows)
  if not 4<=total<=8:continue
  for E in range(64):
   if not 6<=total+E.bit_count()<=8:continue
   if not valid(E,rows):continue
   k=code(E,rows)
   if k==canonicalA(E,rows):
    sides.add(k)
    if k==canonicalQA(E,rows):both.add(k)
 print('A-labeled-Q sides',len(sides),'A+Q quotient',len(both),flush=True)
 for out,ss in [('root4sideA.txt',both),('root4sideB.txt',sides)]:
  with open(out,'w') as f:
   for k in sorted(ss):f.write(f'{k}\n')
 print(Counter((E.bit_count()+sum(m.bit_count() for m in rows)-5) for E,rows in map(unpack,both)),flush=True)
