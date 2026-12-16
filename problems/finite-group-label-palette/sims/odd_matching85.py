#!/usr/bin/env python3
"""Literal signed-Euler near-half construction; Python 3 + NetworkX 3.x."""
import itertools
import random
import networkx as nx


def quotient_witness(K, normals, edges, demand):
    """K is bipartite; odd degrees there, positive even degrees at normals.
    Normal vertices are independent. J = equal d mod 4 K-edges is a matching.
    Edges are indexed, parallel copies distinguished. Return bits or None (only
    possible obstruction: J covers K and aggregate parity incompatible).
    """
    V = set(K) | set(normals)
    Q = nx.MultiGraph()
    Q.add_nodes_from(V)
    for i, (u, v) in enumerate(edges):
        Q.add_edge(u, v, key=i)
    assert nx.is_connected(Q)
    d = dict(Q.degree())
    K, normals = set(K), set(normals)
    assert all(d[v] % 2 for v in K)
    assert all(d[v] > 0 and d[v] % 2 == 0 for v in normals)
    assert all(not (u in normals and v in normals) for u, v in edges)
    assert nx.is_bipartite(Q.subgraph(K))
    J = [(u, v) for u, v in edges if u in K and v in K and d[u] % 4 == d[v] % 4]
    covered = {v for e in J for v in e}
    assert len(covered) == 2 * len(J)
    singles = sorted(K - covered)
    assert len(singles) % 2 == 0
    relation = {i: 1 for i in range(len(edges))}
    for j, (u, v) in enumerate(J):
        i = len(edges) + j
        Q.add_edge(u, v, key=i)
        relation[i] = -1
    free = []
    for u, v in zip(singles[::2], singles[1::2]):
        i = len(relation)
        Q.add_edge(u, v, key=i)
        relation[i] = 1
        free.append(i)
    tour = list(nx.eulerian_circuit(Q, keys=True))
    visits = [-1] * len(tour)
    done = set()
    for i, (_, v, _) in enumerate(tour):
        if v in normals and v not in done:
            done.add(v)
            if demand[v] != (d[v] // 2) % 2:
                visits[i] = 1
    product = 1
    for (_, _, k), visit in zip(tour, visits):
        product *= relation[k] * visit
    if product == -1:
        if not free:
            return None
        relation[free[0]] *= -1
    current = 1
    spins = {}
    for i, (_, _, k) in enumerate(tour):
        if k < len(edges):
            spins[k] = current
        current *= relation[k] * visits[i]
    assert current == 1
    red = {v: 0 for v in V}
    for i, (u, v) in enumerate(edges):
        b = (spins[i] + 1) // 2
        red[u] += b
        red[v] += b
    assert all(abs(2 * red[v] - d[v]) == 1 for v in K)
    assert all(red[v] % 2 == demand[v] for v in normals)
    assert all((d[u] + 2 * red[u]) % 8 != (d[v] + 2 * red[v]) % 8
               for u, v in edges if u in K and v in K)
    return [int(spins[i] == 1) for i in range(len(edges))]


def literal_witness(G, K):
    """Lift an exceptional odd H-component with equal-residue matching."""
    K = set(K)
    d = dict(G.degree())
    H = nx.Graph()
    H.add_nodes_from(G)
    H.add_edges_from((u, v) for u, v in G.edges if d[u] % 2 == d[v] % 2)
    assert nx.is_bipartite(H)
    c = nx.bipartite.color(H)
    assert all(len(C) % 2 == 0 for C in nx.connected_components(H))
    assert sum(c.values()) % 2 == 0
    assert sum(x // 2 for x in d.values()) % 2 == 1
    assert K in list(nx.connected_components(H))
    assert all(d[v] % 2 == 1 for v in K)
    assert sum(d[v] // 2 for v in K) % 2 == 1
    outside = list(nx.connected_components(G.subgraph(set(G) - K)))
    next_id = max(G.nodes) + 1
    loc = {v: v for v in K}
    demands = {}
    for i, C in enumerate(outside):
        n = next_id + i
        demands[n] = sum(c[v] + d[v] // 2 for v in C) % 2
        loc.update({v: n for v in C})
    original = [(u, v) for u, v in G.edges if u in K or v in K]
    edges = [(loc[u], loc[v]) for u, v in original]
    bits = quotient_witness(K, demands, edges, demands)
    assert bits is not None
    X = {frozenset(e): b for e, b in zip(original, bits)}
    rem = {v: (c[v] + d[v] // 2) % 2 for v in G if v not in K}
    for e, b in zip(original, bits):
        for v in e:
            if v not in K:
                rem[v] ^= b
    for C in outside:
        T = nx.dfs_tree(G.subgraph(C), source=min(C))
        for v in reversed(list(T.nodes)):
            parents = list(T.predecessors(v))
            if not parents:
                assert rem[v] == 0
            else:
                u = parents[0]
                X[frozenset((u, v))] = rem[v]
                rem[u] ^= rem[v]
    w = {v: (d[v] + 2 * sum(X.get(frozenset((u,v)), 0) for u in G[v])) % 8 for v in G}
    assert all(w[u] != w[v] for u, v in G.edges)
    return X


def family(p,q):
    # Odd K: complete bipartite K_{p,q} plus a true leaf on vertex 0.
    # p=2 mod 4, q=1 mod 4, p>=6, q>=5. J is exactly the leaf edge.
    assert p >= 6 and q >= 5 and p % 4 == 2 and q % 4 == 1
    G = nx.complete_bipartite_graph(p,q)
    leaf = p+q
    G.add_edge(0,leaf)
    K = set(G)
    # Exterior even cycle length divisible by 4, with (q+3)/2 vertices each
    # receiving exactly two stubs, one per B vertex and three from vertex 0.
    stubs = [0,0,0] + list(range(p,p+q))
    pairs = [(0,p),(0,p+1),(0,p+2)] + list(zip(range(p+3,p+q,2), range(p+4,p+q,2)))
    assert sorted(x for pair in pairs for x in pair) == sorted(stubs)
    n = 4*((len(pairs)+3)//4)
    first = leaf+1
    G.add_edges_from((first+i,first+(i+1)%n) for i in range(n))
    for i,(u,v) in enumerate(pairs):
        G.add_edge(u,first+i); G.add_edge(v,first+i)
    assert nx.is_connected(G)
    return G,K


def check():
    rng = random.Random(85122026)
    cases = 0
    # Targeted arbitrary multigraph quotients, with any number of normal
    # clusters, low cuts, parallel incidences, and all parity masks sampled.
    for _ in range(50000):
        a,b = rng.randint(1,5),rng.randint(1,5)
        k = a+b
        if k % 2: continue
        K = set(range(k))
        ns = set(range(k,k+rng.randint(1,4)))
        edges = [(u,v) for u in range(a) for v in range(a,k) if rng.random()<0.45]
        for n in ns:
            for _ in range(rng.randint(1,4)*2):
                edges.append((rng.randrange(k),n))
        Q = nx.MultiGraph(); Q.add_nodes_from(K|ns); Q.add_edges_from(edges)
        if not nx.is_connected(Q) or not nx.is_connected(Q.subgraph(K)): continue
        d = dict(Q.degree())
        if not all(d[v]%2 for v in K): continue
        J = [(u,v) for u,v in edges if u in K and v in K and d[u]%4==d[v]%4]
        if len({v for e in J for v in e}) != 2*len(J): continue
        for vals in itertools.product((0,1), repeat=len(ns)):
            P = dict(zip(sorted(ns),vals))
            ans = quotient_witness(K,ns,edges,P)
            if len(J)*2 < k:
                assert ans is not None
            else:
                expected = (sum(P.values()) - k//2 - sum(d[v]//2 for v in K)) % 2 == 0
                assert (ans is not None) == expected
            cases += 1
    # Independently lift entire simple graph family, arbitrary large K.
    nfamilies = nedges = 0
    for p in range(6,23,4):
        for q in range(5,22,4):
            G,K = family(p,q)
            literal_witness(G,K)
            nfamilies += 1
            nedges += G.number_of_edges()
    print(f'PASS signed quotient parity sectors={cases}; literal graph families={nfamilies}; edges={nedges}')

if __name__ == '__main__':
    check()
