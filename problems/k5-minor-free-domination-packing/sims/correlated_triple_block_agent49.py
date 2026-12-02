"""Exact coefficient and exhaustive representative-law checks (Python 3 + networkx)."""
from fractions import Fraction as F
from itertools import product, combinations
from random import Random
import networkx as nx

def f(r):
    return F(r, 3) - 1 + F(2, 3)**r

def check_coefficients():
    assert max(f(r) / (5*r-7) for r in range(2, 6)) == F(97, 2187)
    assert max(f(r) / (3*r-4) for r in range(2, 8)) == F(3044, 37179)
    assert all(f(r) <= F(2,45)*(5*r-7) for r in range(2,6))
    assert all(f(r) <= F(1,12)*(3*r-4) for r in range(2,8))

def random_model(rng, g):
    m = rng.randint(2, 6)
    G = nx.Graph()
    G.add_nodes_from(range(3*m))
    for i in range(m):
        G.add_edges_from([(3*i, 3*i+1), (3*i+1, 3*i+2)])
    for i in range(m-1):
        if rng.random() < 0.6:
            G.add_edge(3*i+2, 3*i+3)
    if m >= 3 and all(G.has_edge(3*i+2, 3*i+3) for i in range(m-1)) and rng.random() < .5:
        G.add_edge(3*m-1, 0)
    for _ in range(18):
        r = rng.randint(2, min(m, 7 if g==8 else 5))
        S = rng.sample(range(3*m), r)
        if any(nx.has_path(G,a,b) and nx.shortest_path_length(G,a,b)<g-2 for a,b in combinations(S,2)):
            continue
        c = max(G.nodes)+1
        G.add_edges_from((c,v) for v in S)
        if not nx.check_planarity(G)[0]:
            G.remove_node(c)
    return G, m

def check(G,m,g):
    B = nx.Graph(); B.add_nodes_from(range(m))
    B.add_edges_from((u//3,v//3) for u,v in G.edges if u<3*m and v<3*m and u//3 != v//3)
    matching = nx.max_weight_matching(B, maxcardinality=True)
    matched = {frozenset(pair) for pair in matching}
    used = set().union(*matched) if matched else set()
    units = list(matched) + [frozenset([i]) for i in B if i not in used]
    cent = [c for c in G if c>=3*m]
    r = {c:G.degree(c) for c in cent}
    assert 3*len(matching) >= B.number_of_edges()
    assert (g-2)*G.number_of_edges() <= g*(len(G)-2)
    total_cost = 0
    cost_cent = dict.fromkeys(cent,0)
    boundary_cost = 0
    best = 0
    special = 0
    for c in cent:
        for U in units:
            hits = [v for v in G[c] if v//3 in U]
            assert len(hits)<=2
            if len(hits)==2:
                assert g==7 and hits[0]%3 != hits[1]%3
                special+=1
    dist = dict(nx.all_pairs_shortest_path_length(G, cutoff=2))
    for choice in product(range(3), repeat=len(units)):
        P = {3*i+a for U,a in zip(units,choice) for i in U}
        deleted=set(); cost=0; bc=0
        for i,j in B.edges:
            if frozenset([i,j]) in matched:
                continue
            u=next(v for v in P if v//3==i)
            v=next(v for v in P if v//3==j)
            if nx.has_path(G.subgraph(range(3*m)),u,v) and nx.shortest_path_length(G.subgraph(range(3*m)),u,v)<=2:
                bc+=1; deleted.add(u)
        for c in cent:
            hits=sorted(set(G[c]) & P)
            z=max(0,len(hits)-1)
            cost+=z; cost_cent[c]+=z
            deleted.update(hits[1:])
        boundary_cost+=bc; total_cost+=cost+bc
        S=P-deleted
        assert all(v not in dist[u] for u,v in combinations(S,2))
        best=max(best,len(S))
    den=3**len(units)
    assert F(boundary_cost,den)==F(B.number_of_edges()-len(matching),3)
    assert all(F(cost_cent[c],den)<=f(r[c]) for c in cent)
    bound=m-F(B.number_of_edges()-len(matching),3)-sum(f(r[c]) for c in cent)
    assert F(total_cost,den)<=m-bound and best>=bound
    assert best*2>=m+1
    return den,special

if __name__=='__main__':
    check_coefficients()
    rng=Random(491202)
    total=special=0
    for g in (7,8):
        for _ in range(120):
            G,m=random_model(rng,g)
            count,sp=check(G,m,g);total+=count;special+=sp
    G=nx.path_graph(6);G.add_edges_from([(0,6),(5,6)])
    count,sp=check(G,2,7);total+=count;special+=sp
    print('PASS: exact coefficients; 241 planar models;',total,'assignments;',special,'correlated exceptional incidences')
