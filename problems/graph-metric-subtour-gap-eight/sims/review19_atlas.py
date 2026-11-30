import networkx as nx
G=[g for g in nx.graph_atlas_g() if len(g)==7 and nx.is_connected(g)]
assert len(G)==853
for g in G:
    print(sum(1<<(max(i,j)*(max(i,j)-1)//2+min(i,j)) for i,j in g.edges()))
