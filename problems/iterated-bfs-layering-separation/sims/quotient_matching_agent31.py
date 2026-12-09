"""Check clique-matching quotient distance and sphere identities; not rank enumeration."""
import networkx as nx
from itertools import combinations
from random import Random
from collections import defaultdict

rng = Random(3120261206)
counts = [0, 0, 0, 0, 0]

def check(Q, mults, dummies):
    H = nx.Graph()
    groups = {u:[] for u in Q}
    cls = {}
    mate = {}
    def port(u):
        x = len(cls)
        cls[x] = u
        groups[u].append(x)
        H.add_node(x)
        return x
    for u,v in Q.edges():
        for _ in range(mults[u,v]):
            x,y = port(u),port(v)
            H.add_edge(x,y)
            mate[x],mate[y]=y,x
    for u in Q:
        for _ in range(dummies[u]): port(u)
        H.add_edges_from(combinations(groups[u],2))
    dist = dict(nx.all_pairs_shortest_path_length(H))
    qdist = dict(nx.all_pairs_shortest_path_length(Q))
    roots = [(x,) for x in H] + [(x,y) for x,y in mate.items() if x<y]
    for R in roots:
        rs = [cls[x] for x in R]
        D = {x:min(dist[r][x] for r in R) for x in H}
        h = {u:min(D[x] for x in C) for u,C in groups.items()}
        qd = {u:min(qdist[r][u] for r in rs) for u in Q}
        if len(R)==1:
            x=R[0]
            for u in Q:
                expect=2*qd[u]
                if x in mate:
                    expect=min(expect,1+2*qdist[cls[mate[x]]][u])
                assert h[u]==expect
            counts[1]+=1
        else:
            assert all(h[u]==2*qd[u] for u in Q)
            counts[2]+=1
        assert all(D[x] in (h[cls[x]],h[cls[x]]+1) for x in H)
        layers=defaultdict(set)
        for x,i in D.items():layers[i].add(x)
        for i,S in layers.items():
            if i==0:continue
            for J in nx.connected_components(H.subgraph(S)):
                U={cls[x] for x in J}
                if len(U)<2:continue
                assert all(h[u]==i-1 for u in U)
                assert len({qd[u] for u in U})==1
                assert all({x for x in groups[u] if D[x]==i}<=J for u in U)
                QJ=nx.Graph();QJ.add_nodes_from(U)
                QJ.add_edges_from((cls[x],cls[y]) for x,y in H.subgraph(J).edges() if cls[x]!=cls[y])
                assert {frozenset(e) for e in QJ.edges()}=={frozenset(e) for e in Q.subgraph(U).edges()}
                if next(iter({qd[u] for u in U}))>0:
                    assert all(QJ.degree(u)<Q.degree(u) for u in U)
                    counts[4]+=1
                counts[3]+=1
    counts[0]+=1

for Q in nx.graph_atlas_g():
    if len(Q)<2 or not nx.is_connected(Q):continue
    check(Q,{e:1 for e in Q.edges()},{u:(u%2) for u in Q})
for _ in range(150):
    n=rng.randrange(2,10)
    Q=nx.Graph();Q.add_nodes_from(range(n))
    for u in range(1,n): Q.add_edge(u,rng.randrange(u))
    for u,v in combinations(Q,2):
        if rng.random()<0.3: Q.add_edge(u,v)
    check(Q,{e:rng.randrange(1,4) for e in Q.edges()},{u:rng.randrange(3) for u in Q})
print('PASS graphs, vertex roots, cross-edge roots, multiclique components, positive quotient sphere components:',counts)
