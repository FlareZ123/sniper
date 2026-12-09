#!/usr/bin/env python3
"""Independent diagnostic for the shifted planar double; requires networkx.
The mathematical proof is analytic, not inferred from these finite tests.
"""
import itertools
import random
import networkx as nx


def shifted_double(j, D, rng=None):
    assert j >= 2 and D >= 3
    x = (j - 2) // (D - 2) + 1
    T = nx.Graph()
    A = list(range(x))
    T.add_nodes_from(A)
    B = list(range(x, 2*x-1))
    for i, b in enumerate(B):
        T.add_edges_from(((i, b), (i+1, b)))
    leaves = [3-T.degree(a) for a in A]
    left = j+1-sum(leaves)
    indices = A.copy()
    if rng:
        rng.shuffle(indices)
    for i in indices:
        z = min(left, D-T.degree(i)-leaves[i])
        leaves[i] += z
        left -= z
    assert left == 0
    next_v = 2*x-1
    for a, k in zip(A, leaves):
        for _ in range(k):
            T.add_edge(a, next_v)
            B.append(next_v)
            next_v += 1
    n = len(T)
    assert n == j+2*x and len(B) == x+j
    # Cyclic boundary order of a rooted plane tree, all ports in one sector
    # before the children of a B vertex. Leaves have two consecutive ports.
    ports = []
    def dfs(u, parent):
        if u >= x:
            ports.extend([u]*(3-T.degree(u)))
        children = [v for v in T[u] if v != parent]
        if rng:
            rng.shuffle(children)
        for v in children:
            dfs(v, u)
    dfs(0, -1)
    P = len(ports)
    assert P == x+2*j+1
    G = nx.Graph()
    G.add_nodes_from(range(2*n))
    G.add_edges_from(T.edges())
    G.add_edges_from((u+n, v+n) for u, v in T.edges())
    wires = [(u, n+ports[(i+1)%P]) for i,u in enumerate(ports)]
    assert len(set(wires)) == P
    G.add_edges_from(wires)
    X = set(A) | {b+n for b in B}
    Y = set(B) | {a+n for a in A}
    assert len(X) == len(Y) == n
    assert all((u in X) != (v in X) for u,v in G.edges())
    assert min(dict(G.degree()).values()) == 3
    assert max(dict(G.degree()).values()) <= D
    # Independently build the claimed gap-dual from literal edge cuts.
    chords = set()
    for u,v in T.edges():
        T.remove_edge(u,v)
        C = nx.node_connected_component(T,u)
        T.add_edge(u,v)
        mask = [w in C for w in ports]
        gaps = [i for i in range(P) if mask[i-1] != mask[i]]
        assert len(gaps) == 2 and min(sum(mask), P-sum(mask)) >= 2
        chord = tuple(gaps)
        assert chord not in chords
        chords.add(chord)
    shifted = {tuple(sorted(((a-1)%P, (b-1)%P))) for a,b in chords}
    assert chords.isdisjoint(shifted)
    dual = nx.cycle_graph(P)
    dual.add_edges_from(chords | shifted)
    assert dual.number_of_edges() == G.number_of_edges()
    assert P == G.number_of_edges()-G.number_of_nodes()+2
    return G, dual, X, j


def equality_check(G, X, j):
    """Exhaustive Fortuin-Kasteleyn sum over all F for small instances.
    Every g>=j and g>0 must be exactly j and have exactly two blocks.
    Verify sum of coefficients equals a strictly positive integer.
    """
    E = list(G.edges())
    n = len(G)
    ans = count = 0
    for mask in range(1<<len(E)):
        parent = list(range(n))
        delta = [1 if v in X else -1 for v in range(n)]
        def root(v):
            while parent[v] != v:
                v = parent[v]
            return v
        for k,(u,v) in enumerate(E):
            if mask>>k&1:
                a,b = root(u),root(v)
                if a != b:
                    parent[b] = a
                    delta[a] += delta[b]
        ds = [delta[v] for v in range(n) if parent[v] == v]
        from math import gcd
        g = gcd(*ds)
        if g >= j:
            assert g == j and sorted(ds) == [-j,j]
            ans += (-1)**mask.bit_count()
            count += 1
    assert ans > 0
    return ans,count


def main():
    rng = random.Random(3404085)
    tested = full = 0
    for j in range(2, 46):
        for D in range(3, 13):
            G, dual, X, _ = shifted_double(j,D,rng)
            assert nx.check_planarity(G)[0] and nx.check_planarity(dual)[0]
            # Exact min-cut on bounded smaller cases, independent of proof.
            if j <= 15:
                assert nx.node_connectivity(G) == 3
                assert nx.node_connectivity(dual) >= 3
                full += 1
            tested += 1
    for j,D in [(2,3),(3,4),(4,5)]:
        G,_,X,_ = shifted_double(j,D)
        print('exact signed coefficient:',j,D,equality_check(G,X,j))
    print(f'PASS {tested} graph/dual assemblies, {full} pairs of exact vertex-connectivity checks')

if __name__ == '__main__':
    main()
