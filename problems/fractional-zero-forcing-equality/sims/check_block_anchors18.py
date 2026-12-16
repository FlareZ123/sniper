import networkx as nx
from functools import lru_cache
from scipy.optimize import linprog
import numpy as np

def is_block(G):
 return all(G.subgraph(B).number_of_edges()==len(B)*(len(B)-1)//2 for B in nx.biconnected_components(G))

def check(G):
 n=len(G);N=[sum(1<<j for j in G[i]) for i in range(n)]
 F=[m for m in range(1,1<<n) if all(m>>j&1 or (m&N[j]).bit_count()!=1 for j in range(n))]
 M=[f for f in sorted(F,key=int.bit_count) if not any((g&f)==g for g in F if g.bit_count()<f.bit_count())]
 @lru_cache(None)
 def pack(A):
  if not A:return 0
  b=A&-A
  return max([pack(A^b),*[1+pack(A^f) for f in M if f&b and f&A==f]])
 cnt=eq=0
 for A in range(1<<n):
  local=[f for f in M if f&A==f]
  if not local:continue
  fs=[f for f in F if f&A==f]
  valid=False
  for f in local:
   for h in range(1,1<<n):
    if h&f==h and h.bit_count()<=2 and all(not g&f or g&h for g in fs):
     valid=True;break
   if valid:break
  assert valid,(list(G.edges()),A,'greedy')
  k=pack(A)
  Z=min(s.bit_count() for s in range(1,1<<n) if all(s&f for f in local))
  assert Z<=2*k,(list(G.edges()),A,'ratio',Z,k)
  if k<Z:
   zstar=linprog(np.ones(n),A_ub=-np.array([[(f>>i)&1 for i in range(n)] for f in local]),b_ub=-np.ones(len(local)),bounds=(0,None),method='highs').fun
   assert zstar<Z-1e-8,(list(G.edges()),A,'strict eq',Z,k,zstar)
  else:eq+=1
  cnt+=1
 return cnt,eq
if __name__=='__main__':
 graphs=cases=eq=0
 for G in nx.graph_atlas_g():
  if not len(G) or not nx.is_connected(G) or not is_block(G):continue
  a,b=check(G);graphs+=1;cases+=a;eq+=b
 print('PASS',graphs,'connected block graphs;',cases,'nonempty restricted fort hypergraphs;',eq,'integer equality cases')
