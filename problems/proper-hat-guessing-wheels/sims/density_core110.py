#!/usr/bin/env python3
"""Finite, independent density check via subdivisions of tricyclic kernels.
No canonical graph enumeration or local profile filter is used.
"""
from itertools import combinations, combinations_with_replacement
from collections import Counter
from bicycle11_110 import sig

# Previously checked hereditary exclusions; triangles and pentagons are analytic.
FORBIDDEN={('theta',2,2,2),('theta',1,3,3),('theta',2,2,4),('figure8',4,4),('theta',2,2,5)}

def connected(n,E):
 N=[set() for _ in range(n)]
 for u,v in E:N[u].add(v);N[v].add(u)
 seen={0};q=[0]
 for u in q:
  for v in N[u]-seen:seen.add(v);q.append(v)
 return len(seen)==n

def comps(n,k):
 if k==1:
  if n>=1:yield (n,)
 else:
  for a in range(1,n-k+2):
   for tail in comps(n-a,k-1):yield (a,)+tail

def expand(K,edges,lengths):
 n=K;E=[]
 for (u,v),l in zip(edges,lengths):
  path=[u]+list(range(n,n+l-1))+[v];n+=l-1
  E.extend(tuple(sorted((a,b))) for a,b in zip(path,path[1:]))
 if any(a==b for a,b in E) or len(set(E))!=len(E):return None
 assert n==len(E)-2
 return n,tuple(sorted(E))

def cycles35(n,E):
 N=[set() for _ in range(n)]
 for u,v in E:N[u].add(v);N[v].add(u)
 for start in range(n):
  def dfs(path):
   if len(path) in (3,5) and start in N[path[-1]]:return True
   if len(path)>=5:return False
   return any(dfs(path+[v]) for v in N[path[-1]] if v>start and v not in path)
  if dfs([start]):return True
 return False

def main():
 c=Counter();uncovered=[];survivors=[]
 for K in range(2,5):
  choices=list(combinations_with_replacement(range(K),2))
  for es in combinations_with_replacement(choices,K+2):
   deg=Counter(v for e in es for v in e)
   if any(deg[v] not in (3,4) for v in range(K)) or not connected(K,es):continue
   c['kernels']+=1
   for m in range(K+2,12):
    for lens in comps(m,K+2):
     # Reordering parallel paths does not change the expanded graph.
     if any(es[i]==es[i+1] and lens[i]>lens[i+1] for i in range(len(es)-1)):continue
     out=expand(K,es,lens)
     if out is None:continue
     n,E=out;c['simple expansions']+=1
     if cycles35(n,E):c['cycle3or5']+=1;continue
     hit=None
     for k in range(6,min(len(E),9)+1):
      for sub in combinations(E,k):
       if (s:=sig(sub)) in FORBIDDEN:hit=s;break
      if hit:break
     if hit:c[hit]+=1
     else:uncovered.append((K,es,lens,n,E))
 print('counts', sorted(c.items(),key=lambda x:str(x[0])))
 print('uncovered',len(uncovered))
 for x in uncovered[:50]:print(x)
 assert not uncovered
if __name__=='__main__':main()
