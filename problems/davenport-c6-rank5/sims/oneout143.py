#!/usr/bin/env python3
"""Finite necessary constraints for rank-five k=9 core with exactly one beta-nonzero pair sum."""
from itertools import product
from collections import defaultdict, Counter
from functools import lru_cache
G=[3,5,7,8,10,12,14,16,16,16,17];b=[1]*7+[2]*4

def basis(rows,n):
 B={}
 for r in rows:
  v=[x%3 for x in r]
  for i in range(n):
   if not v[i]:continue
   if i in B:
    c=v[i];v=[(x-c*y)%3 for x,y in zip(v,B[i])]
   else:
    if v[i]==2:v=[2*x%3 for x in v]
    B[i]=v;break
 return B

def contains(B,r):
 v=[x%3 for x in r]
 for i in range(len(v)):
  if v[i]:
   if i not in B:return False
   c=v[i];v=[(x-c*y)%3 for x,y in zip(v,B[i])]
 return True
# Check the exceptional pair restriction directly, for each split of exterior beta sum 1.
for u in range(3):
 v=(1-u)%3
 R=defaultdict(set)
 for m in range(1<<9):
  g=0;c=0
  for i,h in enumerate(G[:7]+[16,17]):
   if m>>i&1:g^=h;c+=([1]*7+[u,v])[i]
  R[g].add(c%3)
 possible=[(g,x,(1-x)%3) for g in range(1,32) for x in range(3)
           if (-x)%3 not in R[g] and (x-1)%3 not in R[g]]
 assert possible==([(16,2,2),(17,2,2)] if u==v==2 else [])
S=defaultdict(list)
for m in range(1<<11):
 g=0;c=0;v=[m>>i&1 for i in range(11)]
 for i,x in enumerate(v):
  if x:g^=G[i];c+=b[i]
 S[g,c%3].append(v)
assert len(S)==96
assert len(S[0,0])==2
D={}
for (g,c),L in S.items():D[g,c]=basis(([x-y for x,y in zip(v,L[0])] for v in L[1:]),11)
assert {g for g in range(1,32) if not contains(D[g,0],[1]*11)}==set(range(18,32))
for b in (1,2):
 assert {g for g in range(1,32) if not contains(D[g,b],[1]*11)}=={16,17}
 for g in (16,17):assert all(contains(D[g,b],[int(i==j)-int(i==0) for i in range(11)]) for j in range(1,7))
for g in range(18,32):assert all(contains(D[g,0],[int(i==j)-int(i==7) for i in range(11)]) for j in [8,9])

E={g:[tuple(v[:7]+[sum(v[7:10])%3,v[10]]) for v in D[g,0].values()] for g in range(18,32)}
T=list(product(range(3),repeat=4))
DOT=[[sum(a*b for a,b in zip(x,y))%3 for y in T] for x in T]
def digit(x):return tuple(x//3**i%3 for i in range(4))
@lru_cache(maxsize=None)
def rankmask(m):return len(basis((T[i] for i in range(1,81) if m>>i&1),4))
if __name__=='__main__':
 import sys
 hist=Counter(); survivors=[]
 if len(sys.argv)>2:open(sys.argv[2],'w').close()
 for line in open(sys.argv[1]):
  rank,orb,*ys=map(int,line.split())
  if rank!=5:continue
  idx=[T.index(digit((y-1)//3)) for y in ys]
  masks=[[0]*81 for _ in range(81)]
  for l in range(1,81):
   core=[DOT[l][i] for i in idx];yv=(1-sum(core))%3
   allowed_x=set()
   for xv in range(3):
    z=core+[xv,yv]
    if any(all(sum(a*b for a,b in zip(row,z))%3==0 for row in E[g]) for g in E):allowed_x.add(xv)
   if not allowed_x:continue
   for x in range(81):
    if DOT[l][x] not in allowed_x:continue
    for y in range(81):
     if DOT[l][y]==yv:masks[x][y]|=1<<l
  h=Counter(rankmask(m) for row in masks for m in row)
  hist.update(h)
  if h[4]:
   survivors.append((ys,h[4]))
   if len(sys.argv)>2:
    with open(sys.argv[2],"a") as out:
     en=lambda t:sum(v*3**i for i,v in enumerate(t))
     for x in range(81):
      for y in range(81):
       if rankmask(masks[x][y])==4:
        print(*[en(digit((a-1)//3)) for a in ys],en(T[x]),en(T[y]),file=out)
  print('core',*ys,'rankcounts',sorted(h.items()),flush=True)
 assert dict(hist)=={0:212299,1:253406,2:179562,3:78954,4:4050}
 assert len(survivors)==76
 print('aggregate',sorted(hist.items()),'surviving patterns',len(survivors),'fullrank ext pairs',sum(n for _,n in survivors))
