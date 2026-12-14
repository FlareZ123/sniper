"""Literal degree21 construction; independent computational checks.
Run: python3 check_degree21_agent115.py (requires networkx).
Analytic proof includes exact full orbits and arbitrary mixed cuts.
"""
import itertools as it
import networkx as nx
from collections import Counter

P=range(1,8)
F=list(it.product(range(2), range(5)))
W=[('w',i,j) for i,j in F]
U=[('u',c,i,j,x) for c in range(3) for i,j in F for x in P]
G=nx.Graph()
G.add_nodes_from(W+U)
for c in range(3):
    for i,j in F:
        for x in P:
            G.add_edge(('u',c,i,j,x),('w',i,j))
    for j,k,x,a in it.product(range(5),range(5),P,P):
        if (x&a).bit_count()%2:
            G.add_edge(('u',c,0,j,x),('u',c,1,k,a))
assert len(G)==220 and set(dict(G.degree()).values())=={21}
assert nx.is_connected(G)
assert not nx.is_connected(G.subgraph(U))
stat={x:max(len(set(G[y])&set(G[z])) for y,z in it.combinations(G[x],2)) for x in G}
assert min(stat[x] for x in U)>max(stat[x] for x in W)
print('order',len(G),'degrees',Counter(dict(G.degree()).values()),'core maxima',Counter(stat[x] for x in U),'hub maxima',Counter(stat[x] for x in W))
connectivity=nx.node_connectivity(G)
assert connectivity==10
print('exact connectivity via independent networkx flow',connectivity)
