import itertools as it
import networkx as nx

def rank(G, b):
    n = len(G)
    H = nx.Graph()
    H.add_nodes_from(range(n+1))
    H.add_weighted_edges_from((i,n,b[i]) for i in range(n))
    H.add_weighted_edges_from((i,j,b[i]+b[j]) for i,j in G.edges())
    return sum(d['weight'] for _,_,d in nx.maximum_spanning_edges(H,data=True))-sum(b)

def count_p4(G):
    return sum(nx.is_isomorphic(G.subgraph(U),nx.path_graph(4)) for U in it.combinations(G,4))

def defect(G,b):
    return sum(rank(G,tuple(int(a>=h) for a in b)) for h in range(1,max(b,default=0)+1))-rank(G,b)

P=nx.path_graph(4)
for k in range(1,8):
    total=0
    for a,b,c,d in it.product(range(1,k+1),repeat=4):
        expected=min(b,c,max(0,min(a,d)-max(b,c)))
        assert defect(P,(a,b,c,d))==expected
        total+=expected
    assert 120*total==k*(k+2)*(k-1)*(k+1)*(2*k+1)
print('P4 all positive profiles through k=7: PASS')
for G in nx.graph_atlas_g():
    if len(G)>5: continue
    p4=count_p4(G)
    defects=[defect(G,b) for b in it.product(range(3),repeat=len(G))]
    assert min(defects)>=0
    assert bool(max(defects))==bool(p4)
    total=sum(defect(G,b) for b in it.product(range(3),repeat=len(G)) if sum(x>0 for x in b)==4)
    assert total==p4
print('All atlas graphs of order <=5 at k=2, including fifth-jet identity: PASS')
