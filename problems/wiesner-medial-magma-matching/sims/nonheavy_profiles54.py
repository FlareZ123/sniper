#!/usr/bin/env python3
"""Exhaustive mixed-profile orbit census with the nonheavy row first."""
from itertools import permutations, product
import sys
def comps(n,k):
 if k==1:
  yield (n,);return
 for i in range(n+1):
  for x in comps(n-i,k-1):yield (i,)+x
def ov(a,b):return sum(min(x,y) for x,y in zip(a,b))
def cost(a):return sum(x*(x-1)//2 for x in a)
def allrows(h,t,cap):
 m=len(h);a=sum(h)
 cand=sorted((x for x in comps(a,m) if ov(x,h)<=t),key=lambda x:(cost(x),x))
 res=set()
 def rec(ch,opts,c):
  need=m-1-len(ch)
  if not need:
   res.add(tuple(sorted(ch)));return
  for i,v in enumerate(opts):
   w=cost(v)
   if c+need*w>cap:break
   nxt=[u for u in opts[i+1:] if ov(u,v)<=t]
   if len(nxt)>=need-1:rec(ch+[v],nxt,c+w)
 rec([],cand,cost(h))
 return res
def canonical(h,t,cap):
 m=len(h);raw=allrows(h,t,cap)
 print('raw',h,len(raw),file=sys.stderr)
 for st in sorted(set(h)):
  s=h.index(st)
  groups=[[i for i in range(m) if i!=s and h[i]==j] for j in sorted(set(h))]
  perms=[]
  for pp in product(*(permutations(g) for g in groups)):
   p=list(range(m))
   for g,q in zip(groups,pp):
    for i,j in zip(g,q):p[i]=j
   perms.append(tuple(p))
  rem=set(raw);cnt=0;order=(s,)+tuple(i for i in range(m) if i!=s)
  while rem:
   v=rem.pop();cnt+=1
   orbit=[tuple(sorted(tuple(r[i] for i in p) for r in v)) for p in perms]
   for w in orbit:rem.discard(w)
   v=min(orbit)
   yield (tuple(h[i] for i in order),)+tuple(tuple(r[i] for i in order) for r in v)
  print('star',st,'group',len(perms),'profiles',cnt,file=sys.stderr)
if __name__=='__main__':
 h=tuple(map(int,sys.argv[1].split(',')));m=len(h);t=9-m;cap={6:352,7:347}[m]
 assert sum(h)==19-m and max(h)<=t
 for p in sorted(canonical(h,t,cap)):
  print(' '.join(str(x) for r in p for x in r))
