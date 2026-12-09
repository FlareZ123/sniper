"""Polynomial prescribed good maximal stable-set extension on chordal graphs.

Farber's 0-1 weighted independent domination algorithm; no external solver.
Regression against maximal independent set enumeration.
"""
import argparse
import random
import networkx as nx

def peo(G):
    left = set(G)
    labels = dict.fromkeys(G, 0)
    order = []
    while left:
        v = max(left, key=labels.__getitem__)
        left.remove(v)
        order.append(v)
        for u in G[v]:
            if u in left:
                labels[u] += 1
    order.reverse()
    position = {v: i for i,v in enumerate(order)}
    for i, v in enumerate(order):
        later = [u for u in G[v] if position[u] > i]
        if any(not G.has_edge(a,b) for k,a in enumerate(later) for b in later[:k]):
            raise ValueError('input not chordal')
    return order

def min01_independent_domination(G, weights):
    """Farber 1982, DOI 10.1016/0167-6377(82)90015-3; exact dual bound."""
    order = peo(G)
    n = len(order)
    idx = {v:i for i,v in enumerate(order)}
    N = [{i} | {idx[u] for u in G[v]} for i,v in enumerate(order)]
    w = [weights[v] for v in order]
    assert all(x in (0,1) for x in w)
    f = w.copy()
    y = [0]*n
    z = [0]*n
    g = [0]*n
    for j in range(n):
        if f[j] < 0:
            z[j] = -f[j]
            for k in N[j]:
                if k >= j:
                    f[k] += z[j]
        else:
            y[j] = min(f[k] for k in N[j] if k <= j)
            assert y[j] >= 0
            for k in N[j]:
                f[k] -= y[j]
        g[j] = f[j]
    assert min(f, default=0) >= 0
    selected = set()
    covered = set()
    for j in reversed(range(n)):
        if g[j] == 0 and j not in covered:
            selected.add(j)
            covered.update(N[j])
    assert len(covered) == n
    assert all(N[j] & selected == {j} for j in selected)
    assert sum(w[j] for j in selected) == sum(y)-sum(z)
    return {order[j] for j in selected}

def good_extension(G, forced=(), allowed=None, demands=None):
    """Maximal stable set extending forced, in allowed, good at specified edges."""
    forced = set(forced)
    allowed = set(G) if allowed is None else set(allowed)
    if not forced <= allowed or any(G.has_edge(u,v) for u in forced for v in forced if u != v):
        return None
    if demands is None:
        demands = G.edges()
    labels = [frozenset([v]) for v in G] + [frozenset([u,v]) for u,v in demands]
    H = nx.Graph()
    H.add_nodes_from(range(len(labels)))
    for i, L in enumerate(labels):
        for j in range(i):
            K = L | labels[j]
            if all(G.has_edge(u,v) for u in K for v in K if u != v):
                H.add_edge(i,j)
    F = {i for i,L in enumerate(labels) if len(L)==1 and L<=forced}
    deleted = F | {j for i in F for j in H[i]}
    H.remove_nodes_from(deleted)
    w = {i: int(len(labels[i])!=1 or not labels[i]<=allowed) for i in H}
    S = min01_independent_domination(H,w)
    if any(w[i] for i in S):
        return None
    return forced | {next(iter(labels[i])) for i in S}

def brute(G,forced=(),allowed=None,demands=None):
    F=set(forced)
    A=set(G) if allowed is None else set(allowed)
    D=list(G.edges() if demands is None else demands)
    for X in nx.find_cliques(nx.complement(G)):
        S=set(X)
        if F<=S<=A and all(u in S or v in S or (set(G[u])&set(G[v])&S) for u,v in D):
            return S
    if not G and not F:
        return set()
    return None

def random_chordal(n,rng):
    G=nx.Graph()
    for v in range(n):
        C=rng.choice(list(nx.find_cliques(G))) if G else []
        G.add_node(v)
        G.add_edges_from((v,u) for u in C if rng.random()<rng.uniform(.2,1))
    return G

def main():
    p=argparse.ArgumentParser();p.add_argument('--random',type=int,default=2000);p.add_argument('--seed',type=int,default=18);a=p.parse_args()
    rng=random.Random(a.seed)
    graphs=[G for G in nx.graph_atlas_g() if not G or nx.is_chordal(G)]
    na=len(graphs)
    graphs += [random_chordal(rng.randrange(1,13),rng) for _ in range(a.random)]
    calls=0
    for G in graphs:
        tests=[(set(),set(G),list(G.edges()))]
        tests += [({u,v},set(G),list(G.edges())) for u,v in nx.non_edges(G)]
        for _ in range(3):
            tests.append((set(rng.sample(list(G),min(len(G),rng.randrange(3)))),{u for u in G if rng.random()<.8},[e for e in G.edges() if rng.random()<.8]))
        for F,A,D in tests:
            x=good_extension(G,F,A,D);y=brute(G,F,A,D)
            assert (x is None)==(y is None),(list(G.edges()),F,A,D,x,y)
            if x is not None:
                assert F<=x<=A and all(not G.has_edge(u,v) for u in x for v in x if u!=v)
                assert all(u in x or set(G[u])&x for u in G)
                assert all(u in x or v in x or (set(G[u])&set(G[v])&x) for u,v in D)
            calls+=1
    print(f'PASS: {na} chordal atlas graphs, {a.random} random chordal graphs, {calls} exact oracle comparisons, seed {a.seed}')

if __name__=='__main__':main()
