#!/usr/bin/env python3
"""Exact positivity certificate for noncollinear six-point-complement qutrit support."""
import itertools,math
from collections import defaultdict
V=list(itertools.product(range(3),repeat=2))
idx={x:i for i,x in enumerate(V)}
ds=[(1,0),(0,1),(1,1),(1,2)]
def poly(supp):
 n=len(supp);loc={x:i for i,x in enumerate(supp)};rows=[]
 for i,c in enumerate(V):
  row={0:(loc[i],loc[i])} if i in loc else {}
  for j,d in enumerate(ds,1):
   x=idx[tuple((a+b)%3 for a,b in zip(c,d))]
   y=idx[tuple((a-b)%3 for a,b in zip(c,d))]
   if x in loc and y in loc:row[j]=(loc[x],loc[y])
  rows.append(row)
 F=defaultdict(int)
 def add(inds,coef):
  e=[0]*n
  for i in inds:e[i]+=1
  F[tuple(e)]+=coef
 for j in range(5):
  pairs=[row[j] for row in rows if j in row]
  for x in pairs:
   for y in pairs:add(x+y,90*(1 if j==0 else 4))
 for j,k in itertools.combinations(range(5),2):
  ov=[row[j]+row[k] for row in rows if j in row and k in row]
  if len(ov)==1:add(ov[0],90*(4 if j==0 else 8))
 for inds in itertools.product(range(n),repeat=4):add(inds,-19)
 return dict(F)
def certify(supp,maxnodes=10**7):
 n=len(supp);exps=[]
 for inds in itertools.combinations_with_replacement(range(n),4):
  e=[0]*n
  for i in inds:e[i]+=1
  exps.append(tuple(e))
 ei={e:i for i,e in enumerate(exps)}
 F=poly(supp);co=tuple(F.get(e,0) for e in exps)
 maps={}
 for i,j in itertools.permutations(range(n),2):
  m=[]
  for k,e in enumerate(exps):
   for h in range(e[i]+1):
    z=list(e);z[i]-=h;z[j]+=h
    m.append((k,ei[tuple(z)],math.comb(e[i],h)<<(4-e[j]-h)))
  maps[i,j]=m
 def child(c,i,j):
  v=[0]*len(c)
  for a,b,k in maps[i,j]:v[b]+=c[a]*k
  g=0
  for x in v:g=math.gcd(g,x)
  if g>1:v=[x//g for x in v]
  return tuple(v)
 verts=tuple(tuple(int(i==j) for j in range(n)) for i in range(n))
 stack=[(co,verts,0)];nodes=leaves=depth=0
 while stack:
  c,vs,d=stack.pop();nodes+=1;depth=max(d,depth)
  if min(c)>=0:leaves+=1;continue
  if nodes>=maxnodes:raise RuntimeError(('node cap',supp,nodes,leaves,depth))
  i,j=max(itertools.combinations(range(n),2),key=lambda ij:sum((vs[ij[0]][k]-vs[ij[1]][k])**2 for k in range(n)))
  vv=[tuple(2*x for x in v) for v in vs]
  mid=tuple(vs[i][k]+vs[j][k] for k in range(n))
  v1=vv.copy();v1[j]=mid;v2=vv.copy();v2[i]=mid
  stack.append((child(c,i,j),tuple(v1),d+1))
  stack.append((child(c,j,i),tuple(v2),d+1))
 print('PASS',supp,'nodes',nodes,'leaves',leaves,'maxdepth',depth)
 return nodes,leaves,depth
if __name__=='__main__':
 assert certify((0,1,2,3,4,6))==(118001,59001,36)
