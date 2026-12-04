"""Independent exact ideal-recursion diagnostic for the vertex-splitting theorem."""
from itertools import combinations
from functools import lru_cache
import networkx as nx

def gens(g,t):
 return tuple(sorted(sum(1<<i for i in s) for s in combinations(g,t) if nx.is_connected(g.subgraph(s))))

@lru_cache(maxsize=400000)
def vs(F):
 if len(F)<=1:return True
 if F[0].bit_count()==1:return True
 mask=0
 for f in F:mask|=f
 while mask:
  bit=mask&-mask;mask-=bit
  J=tuple(sorted(f^bit for f in F if f&bit));Q=tuple(f for f in F if not f&bit)
  if not J or any(not any(j&q==j for j in J) for q in Q):continue
  if vs(J) and vs(Q):return True
 return False

def reducer(g,t):
 return [v for v in g if max(map(len,nx.connected_components(g.subgraph(set(g)-{v}-set(g[v])))),default=0)<t]

def greedy(g,t):
 h=g.copy()
 while h:
  rs=reducer(h,t)
  if not rs:return False
  h.remove_node(rs[0])
 return True

def gapfree(g):
 return not any(sorted(dict(g.subgraph(s).degree()).values())==[1,1,1,1] for s in combinations(g,4))

def tgap(g,t,F):
 adj=[sum(1<<j for j in g[i]) for i in g]
 for f in F:
  mask=f
  for i in g:
   if (f>>i)&1:mask|=adj[i]
  if any(not (mask&q) for q in F):return False
 return True

def tclaw(g,t):
 return not any(g.subgraph(s).number_of_edges()==0 for v in g for s in combinations(g[v],t))

def main():
 count=good=bad=chord=0
 for g in nx.graph_atlas_g():
  for t in range(2,len(g)+1):
   F=gens(g,t);a=vs(F);b=greedy(g,t)
   assert a==b,(g,t,a,b)
   count+=1;good+=a;bad+=not a
   if nx.is_chordal(g) and tgap(g,t,F):assert a;chord+=1
 H=nx.petersen_graph();G=nx.complement(H)
 assert gapfree(G) and tclaw(G,3) and not reducer(G,3)
 assert not vs(gens(G,3))
 print('PASS',count,'graph/degree pairs;',good,'vertex-splittable;',bad,'not;',chord,'chordal t-gap-free')
 print('Petersen complement:',len(G),'vertices,',len(gens(G,3)),'cubic generators, no possible first split')
if __name__=='__main__':main()
