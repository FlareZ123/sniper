"""Literal unit-palette constructions for a one-arm decorated core. Python/networkx.
Diagnostic tests, not the proof. Run: python one_port_factors62.py
"""
import itertools
import random
import networkx as nx


def key(u, v):
    return frozenset((u, v))


def fractional_factor(H, S):
    """Returns a matching and pairwise nonadjacent odd cycles covering S, or None."""
    D = nx.Graph()
    D.add_nodes_from((side, v) for side in (0, 1) for v in H)
    for u, v in H.edges():
        w = int(u in S) + int(v in S)
        D.add_edge((0, u), (1, v), weight=w)
        D.add_edge((0, v), (1, u), weight=w)
    M = nx.max_weight_matching(D)
    if sum(int(u[1] in S) + int(v[1] in S) for u, v in M) != 2 * len(S):
        return None
    Q = nx.DiGraph()
    Q.add_nodes_from(H)
    for x, y in M:
        if x[0] == 1:
            x, y = y, x
        Q.add_edge(x[1], y[1])
    edges, odd = [], []
    for comp in nx.weakly_connected_components(Q):
        W = Q.subgraph(comp)
        start = next((v for v in W if W.in_degree(v) == 0), None)
        cyclic = start is None
        if cyclic:
            start = next(iter(W))
        seq = [start]
        while W.out_degree(seq[-1]):
            v = next(iter(W.successors(seq[-1])))
            if v == start:
                break
            seq.append(v)
        if cyclic and len(seq) % 2:
            odd.append(seq)
        else:
            edges.extend(zip(seq[::2], seq[1::2]))
    while True:
        pair = next(((i, j, u, v) for i in range(len(odd)) for j in range(i)
                     for u in odd[i] for v in odd[j] if H.has_edge(u, v)), None)
        if pair is None:
            break
        i, j, u, v = pair
        edges.append((u, v))
        for C, t in ((odd[i], u), (odd[j], v)):
            a = C.index(t)
            rest = C[a+1:] + C[:a]
            edges.extend(zip(rest[::2], rest[1::2]))
        del odd[i]; del odd[j]
    seen = set()
    for u, v in edges:
        assert H.has_edge(u, v) and u not in seen and v not in seen
        seen.update((u, v))
    for C in odd:
        assert len(C) % 2 and len(C) >= 3 and not seen.intersection(C)
        assert all(H.has_edge(u, v) for u, v in zip(C, C[1:] + C[:1]))
        seen.update(C)
    assert S <= seen
    return edges, odd


def factor_palette(H, coloring, k):
    S = {v for v in H if H.degree(v) >= 2}
    F = fractional_factor(H, S)
    if F is None:
        return None
    matching, odd = F
    E = {key(u, v): 0 for u, v in H.edges()}
    ports, units = {}, {}
    def ordinary(u, v):
        E[key(u, v)] = 1
        for x in (u, v):
            ports[x], units[x] = coloring[x], 1
    for u, v in matching:
        ordinary(u, v)
    for C in odd:
        v = next(x for x in C if coloring[x] >= 2)
        i = C.index(v)
        u = C[(i-1) % len(C)]
        j = C.index(u)
        rest = C[j+1:] + C[:j]
        for x, y in zip(rest[::2], rest[1::2]):
            ordinary(x, y)
        g = coloring[v]
        E[key(u, v)] = g
        ports[v] = 0
        ports[u], units[u] = 0, g
    # Include any unmarked core K2 in matching, before filling lone leaves.
    for u, v in H.edges():
        if u not in ports and v not in ports:
            assert H.degree(u) == H.degree(v) == 1
            ordinary(u, v)
    for u in H:
        if u in ports:
            continue
        assert H.degree(u) == 1
        v = next(iter(H[u]))
        assert v in ports
        p = [sum(E[key(v, z)] == c for z in H[v]) + (ports[v] == c) for c in range(k)]
        i = next(i for i in range(1, k) if p[i] in (1, 2))
        ports[u], units[u] = (0 if p[i] == 1 else i), 0
    return E, ports, units


def star_palette(H, coloring, k):
    A = {v for v in H if coloring[v] == 0}
    B = {v for v in H if coloring[v] == 1}
    S = set(H) - A
    nbr = {v: set(H[v]) & B for v in A}
    if any(not x for x in nbr.values()):
        return None
    J = H.copy()
    J.remove_edges_from((v, next(iter(nbr[v]))) for v in A if len(nbr[v]) == 1)
    for u, v in J.edges():
        J[u][v]['w'] = int(u in S) + int(v in S)
    M = nx.max_weight_matching(J, weight='w')
    mate = {a: b for u, v in M for a, b in ((u, v), (v, u))}
    if not S <= set(mate):
        return None
    E = {key(u, v): 0 for u, v in H.edges()}
    for u, v in M:
        E[key(u, v)] = 2
    for a in A:
        b = next(b for b in nbr[a] if mate.get(a) != b)
        E[key(a, b)] = 1
    ports = {v: (2 if v in mate else 0) if v in A else (0 if v in B else coloring[v]) for v in H}
    units = {v: 1 if v in A else 2 for v in H}
    return E, ports, units


def decorate_check(H, P, k, rng):
    E, ports, units = P
    G = nx.convert_node_labels_to_integers(H, label_attribute='old')
    new = {G.nodes[v]['old']: v for v in G}
    color = {key(new[u], new[v]): E[key(u, v)] for u, v in H.edges()}
    for v in H:
        u = new[v]
        n = rng.randrange(1, 6)
        path = [u] + list(range(len(G), len(G)+n))
        word = [ports[v]]
        if n >= 2:
            word.append(next(i for i in range(k) if i != units[v]))
        while len(word) < n:
            word.append(next(i for i in range(k) if i != word[-2]))
        for a,b,c in zip(path, path[1:], word):
            G.add_edge(a,b); color[key(a,b)] = c
    profiles = {v: [sum(color[key(v,w)] == i for w in G[v]) for i in range(k)] for v in G}
    assert all(any(abs(a-b) == 1 for a,b in zip(profiles[u], profiles[v])) for u,v in G.edges())
    return G.number_of_edges()


def coloring3(H):
    vs = sorted(H, key=H.degree, reverse=True)
    C = {}
    def go(i):
        if i == len(vs): return True
        v = vs[i]
        for c in range(3):
            if all(C.get(w) != c for w in H[v]):
                C[v] = c
                if go(i+1): return True
                del C[v]
        return False
    return dict(C) if go(0) else None


def main():
    rng = random.Random(621337)
    counts = [0,0,0]
    def test(H, C, k):
        for i, fun in enumerate((factor_palette, star_palette)):
            P = fun(H,C,k)
            if P is not None:
                counts[i] += 1
                counts[2] += decorate_check(H,P,k,rng)
    for H in nx.graph_atlas_g():
        if not H or min(dict(H.degree()).values()) == 0: continue
        C = coloring3(H)
        if C is None: continue
        for p in [(0,1,2),(1,2,0),(2,0,1)]:
            test(H,{v:p[c] for v,c in C.items()},3)
    for k in range(3,8):
        for trial in range(12):
            sizes = [rng.randrange(1,10) for _ in range(k)]
            H = nx.complete_multipartite_graph(*sizes)
            C = {v:H.nodes[v]['subset'] for v in H}
            assert factor_palette(H,C,k) is not None or any(star_palette(H,{v:(c-i)%k for v,c in C.items()},k) is not None for i in range(k))
            for i in range(k):
                test(H,{v:(c-i)%k for v,c in C.items()},k)
            p = rng.random()
            H.remove_edges_from((u,v) for u,v in list(H.edges()) if rng.random() < p)
            H.remove_nodes_from(list(nx.isolates(H)))
            if H: test(H,{v:C[v] for v in H},k)
    print('PASS factor constructions, star constructions, checked decorated edges:',*counts)

if __name__ == '__main__': main()
