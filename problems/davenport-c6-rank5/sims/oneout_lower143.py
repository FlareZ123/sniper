#!/usr/bin/env python3
"""Exhaustive lower-rank exterior normalization and eligible-functional rank test."""
from oneout143 import E,T,DOT,digit,rankmask,D,S,contains
from highcore143 import rowspaces,orbit,encode
from collections import Counter
import sys
idx=[T.index(digit(x)) for x in range(81)]
# Type-B incidence: equality of u labels, and scalar constancy.
for g in (16,17):
 for b in (1,2):
  assert all(contains(D[g,b],[int(i==j)-int(i==7) for i in range(11)]) for j in [8,9])
  for x in range(3):
   v=[0]*7+[x]*3+[1]
   vals={sum(a*c for a,c in zip(row,v))%3 for row in S[g,b]}
   assert (len(vals)==1)==(x==1)
def xy_reps(d):
 h=3**d;e=h
 for x in range(h):
  for y in range(h):yield x,y
 if d<4:
  for x in range(h):yield x,e
  for y in range(3*h):yield e,y
  if d<3:yield e,3*e
def cases(core,d):
 C=[idx[z] for z in core]
 M=[[0]*81 for _ in range(81)]
 for l in range(1,81):
  c=[DOT[l][i] for i in C];yv=(1-sum(c))%3
  allowed=set()
  for xv in range(3):
   z=c+[xv,yv]
   if any(all(sum(a*b for a,b in zip(row,z))%3==0 for row in E[g]) for g in E):allowed.add(xv)
  if not any(c) and yv==1:allowed.add(1)
  if not allowed:continue
  for x in range(81):
   if DOT[l][idx[x]] not in allowed:continue
   for y in range(81):
    if DOT[l][idx[y]]==yv:M[x][y]|=1<<l
 hist=Counter();out=[]
 for x,y in xy_reps(d):
  rank=rankmask(M[x][y]);hist[rank]+=1
  if rank==4:out.append((*core,x,y))
 return hist,out
def core2():
 S=set(rowspaces(1));n=0
 while S:
  A=min(S);O=orbit(A);assert O<=S;S-=O;n+=1
  yield [2,len(O),*encode(A)]
 assert n==11
if __name__=='__main__':
 H=Counter();N=Counter()
 rows=list(core2())+[list(map(int,line.split())) for line in open(sys.argv[1])]
 for r,orb,*ys in rows:
  if r not in (2,3,4):continue
  core=[(z-1)//3 for z in ys]
  h,out=cases(core,r-1)
  H.update({(r,k):v for k,v in h.items()});N[r]+=len(out)
  for row in out:print(*row)
 assert dict(H)=={(2,0):177,(2,2):8,(2,3):39,(2,4):18,(3,0):9803,(3,1):56,(3,2):1199,(3,3):1850,(3,4):190,(4,0):150148,(4,1):7732,(4,2):68121,(4,3):18107,(4,4):1970}
 assert dict(N)=={2:18,3:190,4:1970}
 print('ranks',sorted(H.items()),'survivors',N,file=sys.stderr)
