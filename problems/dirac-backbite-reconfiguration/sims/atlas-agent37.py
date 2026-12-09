import networkx as nx
from collections import Counter

def canon(p): return p if p[0] < p[-1] else p[::-1]
def paths(G):
 n=len(G)
 def dfs(p,unused):
  if not unused:
   if p[0]<p[-1]:yield p
   return
  for x in G[p[-1]]:
   if x in unused:yield from dfs(p+(x,),unused-{x})
 for i in G:yield from dfs((i,),set(G)-{i})
def components(G):
 pp=set(paths(G));res=[];cycles=[];n=len(G)
 while pp:
  seed=pp.pop();q=[seed];k=0;cyc=False
  for p in q:
   k+=1;cyc|=G.has_edge(p[0],p[-1])
   for x in (p,p[::-1]):
    for i in range(2,n):
     if G.has_edge(x[0],x[i]):
      y=canon(x[:i][::-1]+x[i:])
      if y in pp:pp.remove(y);q.append(y)
  res.append(k);cycles.append(cyc)
 return sorted(res),cycles
if __name__=='__main__':
 atlas=nx.graph_atlas_g()
 with open('atlas7.g6','wb') as f:
  for G in atlas:
   if len(G)==7:f.write(nx.to_graph6_bytes(G,header=False))
 counts=Counter();found=[];best={}
 for G in atlas:
  n=len(G)
  if n<3 or not nx.is_connected(G):continue
  res,cyc=components(G)
  if not res:continue
  d=min(dict(G.degree()).values());counts[n,'traceable']+=1
  if 2*d>=n:counts[n,'Dirac']+=1
  if len(res)>1:
   counts[n,'disconnected']+=1
   if 2*d>=n:counts[n,'Dirac disconnected']+=1
   if any(cyc):counts[n,'Ham disconnected']+=1;found.append((n,d,nx.to_graph6_bytes(G,header=False).strip().decode(),res,cyc))
   if n not in best or d>best[n][0]:best[n]=(d,nx.to_graph6_bytes(G,header=False).strip().decode(),res,cyc)
 print(sorted(counts.items()));print('best',best);print('Ham disconnected',found[:30])
 assert [counts[n,'disconnected'] for n in range(3,8)]==[0,0,0,4,43]
 assert best[6][0]==1 and best[7][0]==2
