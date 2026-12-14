"""Independent exact regression of CoreBad11, finite only; no proof relies on it."""
import networkx as nx


def data(G):
    n = len(G)
    G = nx.convert_node_labels_to_integers(G)
    adj = [sum(1 << v for v in G[u]) for u in range(n)]
    full = (1 << n) - 1
    a, d = -1, -n - 1
    C, K = full, full
    for s in range(1 << n):
        nb = 0
        for i in range(n):
            if s >> i & 1:
                nb |= adj[i]
        if s & nb:
            continue
        size = s.bit_count()
        delta = size - nb.bit_count()
        if size > a:
            a, C = size, s
        elif size == a:
            C &= s
        if delta > d:
            d, K = delta, s
        elif delta == d:
            K &= s
    return a, d, C, K


def stats(G):
    G = nx.convert_node_labels_to_integers(G)
    a, d, C, K = data(G)
    m = len(nx.max_weight_matching(G, maxcardinality=True))
    if a + m == len(G):
        return None
    X = {i for i in G if ((C & ~K) >> i) & 1}
    Y = {v for u in G if (C >> u) & 1 for v in G[u]} - {v for u in G if (K >> u) & 1 for v in G[u]}
    b = 0
    for u, v in list(G.edges):
        G.remove_edge(u, v)
        aa, *_ = data(G)
        mm = len(nx.max_weight_matching(G, maxcardinality=True))
        b += aa + mm != len(G)
        G.add_edge(u, v)
    p = len(X)
    assert b >= 2*p + bool(p), (G.edges, p, b)
    if p == 1:
        assert b >= 4
    if p and nx.is_connected(G):
        assert b >= 2*p + 2
    if p and b == 2*p+1:
        assert len(Y) == p
        assert all(len(set(G[y]) - Y) == 2 and set(G[y]) - Y <= X for y in Y)
        assert all(set(G[x]) <= Y for x in X)
        assert G.subgraph(Y).number_of_edges() == 1
        F = nx.MultiGraph(); F.add_nodes_from(X)
        ends = {y: tuple(set(G[y]) & X) for y in Y}
        for y, (u, v) in ends.items():
            F.add_edge(u, v, key=y)
        assert nx.is_connected(F) and F.number_of_edges() == F.number_of_nodes()
        # Removing either chord endpoint's represented edge must destroy the cycle.
        for y in next(iter(G.subgraph(Y).edges)):
            F2 = F.copy(); F2.remove_edge(*ends[y], key=y)
            assert nx.is_tree(F2)
    return p, b


def witness(p, connected):
    if p == 1:
        G = nx.complete_graph(4); G.add_edge(0, 4)
        return G
    G = nx.Graph(); G.add_nodes_from(range(2*p+3))
    for i in range(p):
        G.add_edge(i, p+i); G.add_edge((i+1) % p, p+i)
    G.add_edge(p, p+1)
    G.add_edges_from([(2*p,2*p+1),(2*p+1,2*p+2),(2*p+2,2*p)])
    if connected:
        G.add_edge(p,2*p)
    return G


if __name__ == '__main__':
    ncheck = 0; eq = 0; best = {}; bestcon = {}
    for G in nx.graph_atlas_g():
        out = stats(G)
        if out is None: continue
        p,b = out; ncheck += 1
        eq += p > 0 and b == 2*p+1
        best[p] = min(best.get(p, b), b)
        if nx.is_connected(G): bestcon[p] = min(bestcon.get(p,b), b)
    print('non-KE atlas graphs:', ncheck, 'positive-p equality cases:', eq)
    print('min bad by p:', best, 'connected:', bestcon)
    for p in range(1, 6):
        for connected in [False, True]:
            ans = stats(witness(p, connected))
            assert ans == (p, 4 if p==1 else 2*p+1+connected), ans
    print('ten exact sharpness-witness checks p=1..5 passed')
