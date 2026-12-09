#!/usr/bin/env python3
from itertools import combinations
from functools import lru_cache

def run():
 k=7;n=13
 I={tuple(sorted((x,y))) for P in ([0,1,2,3,4,5,6,0],[0,7,8,9,10,11,12,0]) for x,y in zip(P,P[1:])}
 edges=list(combinations(range(n),2));eid={e:i for i,e in enumerate(edges)};I={eid[e] for e in I};missing=set(range(len(edges)))-I
 adj=[[] for _ in range(n)];A=[0]*n
 for e in I:
  x,y=edges[e];adj[x].append((y,1<<e,0));adj[y].append((x,1<<e,0))
 def add(e):
  x,y=edges[e];missing.remove(e);adj[x].append((y,0,1<<e));adj[y].append((x,0,1<<e));A[x]|=1<<y;A[y]|=1<<x
 def aa(x,y):
  def dfs(v,d,seen):
   if d==1:return bool(A[v]>>y&1)
   m=A[v]&~seen
   while m:
    b=m&-m;m-=b
    if dfs(b.bit_length()-1,d-1,seen|b):return True
   return False
  return dfs(x,k,(1<<x)|(1<<y))
 def legal(e):
  x,y=edges[e]
  if aa(x,y):return True
  rect=[];o_inter=-1
  def dfs(v,d,seen,om,am):
   nonlocal o_inter
   if d==1:
    for w,o,a in adj[v]:
     if w==y:
      om2=om|o;am2=am|a|(1<<e);rect.append((om2,am2));o_inter&=om2;break
    return
   for w,o,a in adj[v]:
    if not seen>>w&1:dfs(w,d-1,seen|(1<<w),om|o,am|a)
  dfs(x,k,(1<<x)|(1<<y),0,0)
  if not rect or o_inter:return False
  rect=tuple(sorted(set(rect)))
  @lru_cache(None)
  def block(r):
   if not r:return True
   a,b=min(r,key=lambda t:t[0].bit_count()*t[1].bit_count())
   if not a or not b:return False
   while a:
    i=a&-a;a-=i;c=b
    while c:
     j=c&-c;c-=j
     z=tuple(sorted(set((u&~i,v&~j) for u,v in r if not(u&i and v&j))))
     if block(z):return True
   return False
  return not block(rect)
 rounds=["17 1c 28 2b 39 3a 49 4a 58 5b 67 6c","03 04 09 0a 19 1a 37 3c 47 4c 69 6a","02 05 08 0b 13 14 15 16 18 1b 24 25 26 27 29 2a 2c 35 36 38 3b 46 48 4b 57 59 5a 5c 68 6b 79 7a 7b 7c 8a 8b 8c 9b 9c ac"]
 for i,r in enumerate(rounds):
  E=[eid[tuple(int(c,16) for c in e)] for e in r.split()]
  assert len(E)==len(set(E))
  assert all(e in missing and legal(e) for e in E),(i,[edges[e] for e in E if e not in missing or not legal(e)])
  for e in E:add(e)
  print('certified round',i+1,len(E),flush=True)
 assert not missing
if __name__=='__main__':run()
