import networkx as nx
for G in nx.graph_atlas_g():
    if 2 <= len(G) <= 6 and nx.is_connected(G):
        G=nx.convert_node_labels_to_integers(G)
        print(len(G), G.number_of_edges())
        for u,v in G.edges(): print(u,v)
