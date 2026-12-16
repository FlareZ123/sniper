# Reproduce local negative and positive controls for mtf-orientation-agent15.cpp.
import networkx as nx,random
from pathlib import Path
rng=random.Random(15)
def emit(G,f):
 G=nx.convert_node_labels_to_integers(G)
 print(len(G),*[sum(1<<j for j in G[i]) for i in G],file=f)
with open('/tmp/mtf_orientation_tests.txt','w') as f:
 for i in range(2,7):
  k=3*i-1
  G=nx.Graph();G.add_nodes_from(range(k))
  G.add_edges_from((u,v) for u in G for v in G if i<=v-u<=2*i-1)
  for _ in range(8):
   p=[1]*k
   for _ in range(19-k):p[rng.randrange(k)]+=1
   part=[i for i in range(k) for _ in range(p[i])]
   H=nx.Graph();H.add_nodes_from(range(19))
   H.add_edges_from((i,j) for i in range(19) for j in range(i+1,19) if G.has_edge(part[i],part[j]))
   emit(H,f)
 for _ in range(100):
  G=nx.Graph();G.add_nodes_from(range(19))
  E=[(i,j) for i in G for j in G if i<j];rng.shuffle(E)
  for i,j in E:
   if not set(G[i])&set(G[j]):G.add_edge(i,j)
  emit(G,f)
G=nx.Graph();G.add_nodes_from(range(20))
G.add_edges_from((i,j) for i in G for j in G if (i//4-j//4)%5 in [1,4])
with open('/tmp/mtf_orientation_positive.txt','w') as f:emit(G,f)
