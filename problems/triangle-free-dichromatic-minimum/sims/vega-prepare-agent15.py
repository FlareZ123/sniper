import networkx as nx
from pathlib import Path
for i in range(2,5):
 for mu in range(2):
  for nu in range(2):
   G=nx.Graph(); k=3*i-1
   G.add_nodes_from(range(k+8))
   G.add_edges_from((u,v) for u in range(k) for v in range(u+1,k) if i<=v-u<=2*i-1)
   a,b,c,u,v,w,x,y=range(k,k+8)
   G.add_edges_from(zip([a,v,c,u,b,w],[v,c,u,b,w,a]))
   G.add_edges_from((j,t) for j in range(k) for t in ((a,u) if j<i else (b,v) if j<2*i else (c,w)))
   G.add_edges_from((x,t) for t in [a,b,c,y]); G.add_edges_from((y,t) for t in [u,v,w]);
   if mu: G.remove_node(y)
   if nu: G.remove_node(2*i-1)
   G=nx.convert_node_labels_to_integers(G,ordering='sorted'); k=len(G)
   assert k==3*i+7-mu-nu and all(t==0 for t in nx.triangles(G).values())
   autos=list(nx.algorithms.isomorphism.GraphMatcher(G,G).isomorphisms_iter())
   f=Path(f'/tmp/vega_{i}{mu}{nu}.txt')
   f.write_text(f'{k} {G.number_of_edges()} {len(autos)}\n'+'\n'.join(f'{u} {v}' for u,v in G.edges)+'\n'+'\n'.join(' '.join(str(a[j]) for j in range(k)) for a in autos)+'\n')
   print(i,mu,nu,k,G.number_of_edges(),len(autos))
