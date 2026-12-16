import networkx as nx
from itertools import combinations

def conflicts(G,X):
 return {(a,b) for a,b in combinations(sorted(X),2) if G.has_edge(a,b) or set(G[a])&set(G[b])}

def covsets(G,X):
 return {v:frozenset(({v}|set(G[v]))&X) for v in G}

def lift_test(G,H,X,orig):
 assert conflicts(G,X)==conflicts(H,X)
 cg,ch=covsets(G,X),covsets(H,X)
 assert all(ch[v]<=cg[orig[v]] for v in H)

def pivot(G,X,b):
 A=set(G[b]);assert A<=X
 if not any(G.has_edge(a,c) for a,c in combinations(A,2)):return None
 H=G.copy();H.remove_node(b)
 P=[(a,c) for a,c in combinations(A,2) if not H.has_edge(a,c) and not (set(H[a])&set(H[c]))]
 p=next((v for v in A if all(v in e for e in P)),None)
 if p is None:return None
 M={v:v for v in H};i=max(G)+1
 for a,c in P:
  H.add_edges_from([(a,i),(i,c)]);M[i]=b;i+=1
 lift_test(G,H,X,M)
 assert sum(nx.triangles(H).values())<sum(nx.triangles(G).values())
 if nx.check_planarity(G)[0]:assert nx.check_planarity(H)[0]
 return H

def twins(G,X):
 C={v:({v}|set(G[v]))&X for v in X}
 F=[(a,b) for a,b in G.edges() if a in X and b in X and C[a]==C[b]]
 if not F:return None
 H=G.copy();M={v:v for v in H};i=max(G)+1
 for a,b in F:
  H.remove_edge(a,b);H.add_edges_from([(a,i),(i,b)]);M[i]=a;i+=1
 lift_test(G,H,X,M)
 return H

def main():
 count=[0,0,0]
 for A in nx.graph_atlas_g():
  n=len(A)
  if n>6 or not n:continue
  for m in range(1,1<<n):
   X={i for i in A if m>>i&1};G=A.copy();G.remove_edges_from([(a,b) for a,b in G.edges() if a not in X and b not in X]);count[0]+=1
   if twins(G,X) is not None:count[1]+=1
   for b in set(G)-X:
    if pivot(G,X,b) is not None:count[2]+=1
 print('marked instances, simultaneous twin subdivisions, pivot replacements:',count)
 G=nx.Graph([(0,1),(1,2),(2,3),(4,1),(4,2),(4,5),(4,6)])
 X=set(G)-{4}
 assert nx.check_planarity(G)[0] and pivot(G,X,4) is None and twins(G,X) is None
 H=G.copy();H.remove_edge(1,2);H.add_edges_from([(1,7),(7,2)])
 assert conflicts(G,X)!=conflicts(H,X)
 print('degree-four obstruction checked')
if __name__=='__main__':main()
