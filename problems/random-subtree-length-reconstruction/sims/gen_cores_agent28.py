import sys,networkx as nx
for n in range(int(sys.argv[1]),int(sys.argv[2])+1):
 for G in nx.nonisomorphic_trees(n):
  if max(dict(G.degree()).values())<=2:continue
  print(n,*[x for e in G.edges() for x in e])
