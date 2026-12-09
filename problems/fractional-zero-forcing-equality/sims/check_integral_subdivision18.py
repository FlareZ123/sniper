import networkx as nx, numpy as np
from scipy.optimize import linprog
from functools import lru_cache
from random import Random

def subdiv(H,lengths):
 G=nx.Graph();G.add_nodes_from(H);n=len(H)
 for (u,v),L in zip(H.edges(),lengths):
  p=[u]+list(range(n,n+L-1))+[v];n+=L-1;G.add_edges_from(zip(p,p[1:]))
 return G

def test(H, lengths):
 G=subdiv(H,lengths);N=len(G);nb=[sum(1<<v for v in G[u]) for u in range(N)]
 r=H.number_of_edges()-len(H)+1;bridges=list(nx.bridges(H));J=H.copy();J.remove_edges_from(bridges);parts=list(nx.connected_components(J));ix={v:i for i,S in enumerate(parts) for v in S};deg=[0]*len(parts)
 for u,v in bridges:deg[ix[u]]+=1;deg[ix[v]]+=1
 Z=r+max(2,deg.count(1))-1
 F=[m for m in range(1,1<<N) if all(m>>j&1 or (m&nb[j]).bit_count()!=1 for j in range(N))]
 A=np.array([[(m>>j)&1 for j in range(N)] for m in F],dtype=float)
 s=linprog(np.ones(N),A_ub=-A,b_ub=-np.ones(len(F)),bounds=(0,None),method='highs').fun
 if abs(s-Z)>1e-7:return False
 minimal=[]
 for m in sorted(F,key=int.bit_count):
  if not any((m&t)==t for t in minimal):minimal.append(m)
 @lru_cache(None)
 def pack(mask,k):
  if k==0:return True
  if mask.bit_count()<2*k:return False
  if not mask:return False
  bit=mask&-mask
  if pack(mask^bit,k):return True
  return any(pack(mask^m,k-1) for m in minimal if m&bit and m&mask==m)
 # singleton graph is excluded from the test set
 assert pack((1<<N)-1,Z),(list(H.edges),lengths,N,Z,s,len(minimal))
 return True
if __name__=='__main__':
 rng=Random(181226);total=eq=0
 for H in nx.graph_atlas_g():
  if not 2<=len(H)<=5 or not nx.is_connected(H):continue
  for rep in range(3):
   L=[2 if rep==0 else rng.randrange(2,4) for _ in H.edges()]
   if len(H)+sum(x-1 for x in L)>18:continue
   total+=1;eq+=test(H,L)
 print('full-subdivision diagnostic PASS',total,'cases,',eq,'equalities; all equality cases have ft=Z')
