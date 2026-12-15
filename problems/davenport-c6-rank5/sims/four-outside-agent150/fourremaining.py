#!/usr/bin/env python3
"""Normalize remaining four-outside classes by exact kernel basis and coefficient radical."""
from collections import Counter,defaultdict
import itertools as it
import sys
P=[1,3,9,27,81];N=243
A=[[sum(p*((a//p+b//p)%3) for p in P) for b in range(N)] for a in range(N)]
neg=[A[x][x] for x in range(N)]
D=[[sum((a//p%3)*(b//p%3) for p in P)%3 for b in range(N)] for a in range(N)]
def cf(a):
 q=[0]*N;q[0]=1
 for x in a:
  old=q;q=[(old[t]-old[A[t][neg[x]]])%3 for t in range(N)]
 return q
def coord(bs):
 v=[0]
 for b in bs:v=v+[A[x][b] for x in v]+[A[x][neg[b]] for x in v]
 if len(set(v))!=len(v):return None
 return {x:i for i,x in enumerate(v)}
def relation(B):
 rel=[]
 for x in it.product(range(3),repeat=5):
  if not any(x):continue
  y=0
  for t,c in zip(B,x):y=A[y][t if c==1 else neg[t] if c==2 else 0]
  if y==0:rel.append(x)
 assert len(rel)==2
 return tuple(sorted((rel[0].count(1),rel[0].count(2))))
groups=defaultdict(set);hist=Counter();ids=Counter()
for line in open(sys.argv[1]):
 if not line[0].isdigit():continue
 a=P+list(map(int,line.split()[:4]));q=cf(a);l=sum(p*((q[p]-1)%3) for p in P);b=[D[l][x] for x in a]
 assert all(q[t]==(1+D[l][t])%3 for t in range(N))
 if sum(x!=0 for x in b)!=4:continue
 B=[x for x,v in zip(a,b) if v==0];E=[x for x,v in zip(a,b) if v];ones=b.count(1);c=relation(B)
 if c in ((1,1),(1,2)):continue
 H=sorted(t for t in range(N) if D[l][t]==0);qB=cf(B);R=[x for x in H if all(qB[A[t][x]]==qB[t] for t in H)];assert len(R)==1
 hist[ones,c,len(R)]+=1
 bases=[]
 for I in it.permutations(range(5),4):
  mp=coord([B[i] for i in I])
  if mp is None:continue
  extra=mp[B[10-sum(I)]];bases.append((extra,mp))
 ex=min(x[0] for x in bases);bases=[m for x,m in bases if x==ex];ids[c]=ex
 for order in it.permutations(E):
  if D[l][order[0]]!=1:continue
  e0=order[0];hs=[A[x][neg[e0] if D[l][x]==1 else e0] for x in order]
  tup=min(tuple(mp[x] for x in hs) for mp in bases)
  groups[ones,c,ex,len(R)].add(tup)
assert sum(hist.values())==26
assert {k:len(v) for k,v in groups.items()}=={(1,(1,3),13,1):27,(1,(1,4),40,1):4,(1,(2,2),14,1):33,(1,(2,3),41,1):15,(4,(1,3),13,1):36,(4,(1,4),40,1):5,(4,(2,2),14,1):48,(4,(2,3),41,1):18}
print('hist',sorted(hist.items()))
for k,v in sorted(groups.items()):print(k,'patterns',len(v),sorted(v))
with open(sys.argv[2],'w') as f:
 for (ones,c,ex,r),vs in sorted(groups.items()):
  for v in sorted(vs):print(ex,ones,*v,file=f)
