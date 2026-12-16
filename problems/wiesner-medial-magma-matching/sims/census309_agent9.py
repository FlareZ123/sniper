#!/usr/bin/env python3
import itertools as it,math,sys
C2=lambda n:n*(n-1)//2
E=[e for e0 in range(8)for tail in it.combinations_with_replacement(range(8),7)if (e:=(e0,*tail))and sum(C2(11-i)for i in e)==309 and sum(C2(i+1)for i in e)<=28]
for e in E:
 choices=[]
 for b in range(8):
  L=[]
  for x in it.combinations([a for a in range(8)if a!=b],e[b]):
   x=tuple(sorted((b,*x)));s=sum(1<<a for a in x);pair=sum(1<<(8*a+c)for a,c in it.combinations(x,2));L.append((s,pair))
  choices.append(sorted(L))
 order=sorted(range(8),key=lambda b:-e[b]);rows=[0]*8
 def rec(k,used):
  if k==8:yield tuple(rows);return
  b=order[k]
  for s,p in choices[b]:
   if not p&used:rows[b]=s;yield from rec(k+1,used|p)
 groups=[[b for b in range(1,8)if e[b]==i]for i in sorted(set(e[1:]))]
 perms=[]
 for pp in it.product(*(it.permutations(G)for G in groups)):
  perm=list(range(8))
  for G,P in zip(groups,pp):
   for a,b in zip(G,P):perm[a]=b
  trans=[sum(1<<perm[j]for j in range(8)if s>>j&1)for s in range(256)];perms.append((perm,trans))
 seen=set();count=0;labels=0
 for row in rec(0,0):
  labels+=1
  if row in seen:continue
  orbit=[]
  for p,t in perms:
   m=[0]*8
   for a in range(8):m[p[a]]=t[row[a]]
   orbit.append(tuple(m))
  seen.update(orbit);print(*min(orbit));count+=1
 assert len(seen)==labels
 print('e',e,'labeled',labels,'orbits',count,file=sys.stderr,flush=True)
