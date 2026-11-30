from itertools import combinations
from math import prod
import networkx as nx

def gadget(q):
    if q in (3,5):
        return 4, {(0,1):{0},(1,2):{0},(2,3):{0},(0,3):{0,1},(1,3):{0,1}}
    return 3,{(0,1):{0},(1,2):{0,1},(0,2):{0,1,3}}

def build(qs):
    G=nx.Graph()
    for q in qs:
        k,S=gadget(q)
        G.add_nodes_from((q,i,a) for i in range(k) for a in range(q))
        for (i,j),s in S.items():
            G.add_edges_from(((q,i,a),(q,j,(b-a)%q)) for a in range(q) for b in s)
    for q,r in combinations(qs,2):
        G.add_edges_from(((q,0,a),(r,0,b)) for a in range(q) for b in range(r))
    return G

def cover(G):
    D=nx.Graph()
    D.add_nodes_from((x,s) for x in G for s in (0,1))
    D.add_edges_from(((x,s),(y,1-s)) for x,y in G.edges for s in (0,1))
    return D

def verify(qs):
    G=build(qs); D=cover(G)
    assert nx.is_connected(G) and not nx.is_bipartite(G)
    assert all(G.has_edge((q,i,(a+1)%q),(r,j,(b-1)%r)) for (q,i,a),(r,j,b) in G.edges)
    nx.set_node_attributes(D,{v:v[1] for v in D},'sheet')
    ag=sum(1 for _ in nx.algorithms.isomorphism.GraphMatcher(G,G).isomorphisms_iter())
    ad=sum(1 for _ in nx.algorithms.isomorphism.GraphMatcher(D,D,node_match=lambda a,b:a['sheet']==b['sheet']).isomorphisms_iter())
    assert ag==1 and ad==prod(qs), (qs,ag,ad)
    print(qs,len(G),ag,ad,flush=True)

if __name__=='__main__':
    for qs in [(3,),(5,),(7,),(9,),(11,),(3,5)]:
        verify(qs)
