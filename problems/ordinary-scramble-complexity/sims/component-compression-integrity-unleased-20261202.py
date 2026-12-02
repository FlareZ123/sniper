#!/usr/bin/env python3
"""Independent exact small-instance check of the repeated-component reduction.
Requires networkx for its graph atlas; all scramble decisions are exhaustive.
"""
import itertools as it
import random
import networkx as nx


def decision(G, k, r=None):
    if r is None:
        r = k
    n = len(G)
    if k <= 1:
        return n > 0
    if k > n:
        return False
    G = nx.convert_node_labels_to_integers(G)
    V = (1 << n) - 1
    adj = [sum(1 << v for v in G[u]) for u in range(n)]
    # Bit i of C[S] says that mask i induces a nonempty connected subgraph
    # contained in S. Compute via a subset-zeta OR, not a scramble reduction.
    C = [0] * (1 << n)
    for S in range(1, V + 1):
        reached = frontier = S & -S
        while frontier:
            bit = frontier & -frontier
            frontier ^= bit
            fresh = adj[bit.bit_length()-1] & S & ~reached
            reached |= fresh
            frontier |= fresh
        if reached == S:
            C[S] = 1 << S
        B = S
        while B:
            bit = B & -B
            B ^= bit
            C[S] |= C[S ^ bit]
    avoid = [C[V ^ sum(1 << i for i in S)]
             for S in it.combinations(range(n), k-1)]
    cuts = []
    for S in range(1, 1 << (n-1)):
        cap = sum((adj[i] & (V ^ S)).bit_count()
                  for i in range(n) if S >> i & 1)
        if cap < r:
            cuts.append((C[S], C[V ^ S]))
    cuts.sort(key=lambda pair: min(pair[0].bit_count(), pair[1].bit_count()), reverse=True)
    def rec(allowed, pos):
        if any(not (allowed & A) for A in avoid):
            return False
        while pos < len(cuts):
            L, R = cuts[pos]
            pos += 1
            if allowed & L and allowed & R:
                return rec(allowed & ~L, pos) or rec(allowed & ~R, pos)
        return True
    return rec(C[V], 0)


def graph_from_type(t, s, m, core_edges, internal_edges, attachments):
    G = nx.Graph()
    G.add_nodes_from(range(t + s*m))
    G.add_edges_from(core_edges)
    for i in range(m):
        off = t + s*i
        G.add_edges_from((off+u, off+v) for u, v in internal_edges)
        G.add_edges_from((u, off+v) for u, v in attachments)
    return G


def main():
    atlas_tests = 0
    for G in nx.graph_atlas_g():
        if len(G) < 3 or not nx.is_connected(G):
            continue
        groups = {}
        for v in G:
            groups.setdefault(frozenset(G[v]), []).append(v)
        for T in groups.values():
            for k in range(2, len(T)):
                H = G.copy()
                H.remove_nodes_from(T[k:])
                assert decision(G, k) == decision(H, k), (G.edges(), T, k)
                atlas_tests += 1
    rng = random.Random(15420261202)
    component_tests = 0
    yes = no = 0
    for _ in range(200):
        t = rng.randrange(1, 4)
        s = rng.randrange(1, 4)
        k = rng.randrange(2, 4)
        m = k + 1
        if t+s*m > 13:
            continue
        core = [e for e in it.combinations(range(t), 2) if rng.random() < .5]
        inner = [(i, i+1) for i in range(s-1)]
        inner += [e for e in it.combinations(range(s), 2) if e not in inner and rng.random()<.5]
        attach = [(u,v) for u in range(t) for v in range(s) if rng.random()<.5]
        G = graph_from_type(t,s,m,core,inner,attach)
        if not nx.is_connected(G):
            continue
        H = G.subgraph(range(t+s*k)).copy()
        g,h = decision(G,k),decision(H,k)
        assert g == h, (t,s,k,core,inner,attach)
        component_tests += 1
        yes += g
        no += not g
    # Fragile internal egg: bridge-attached triangles.
    # This exercises the special-copy case.
    J = graph_from_type(1,3,3,[],list(it.combinations(range(3),2)),[(0,0)])
    assert decision(J,2) and decision(J.subgraph(range(7)).copy(),2)
    asym_tests = 0
    for _ in range(120):
        t, s = rng.randrange(1,4), rng.randrange(1,4)
        h, r = rng.choice([(2,3),(3,2),(2,4),(4,2),(3,4),(4,3)])
        q = max(h,r)
        if t+s*(q+1) > 13:
            continue
        core = [e for e in it.combinations(range(t),2) if rng.random()<.5]
        inner = [(i,i+1) for i in range(s-1)]
        attach = [(u,v) for u in range(t) for v in range(s) if rng.random()<.5]
        G = graph_from_type(t,s,q+1,core,inner,attach)
        if not nx.is_connected(G):
            continue
        H = G.subgraph(range(t+s*q)).copy()
        assert decision(G,h,r) == decision(H,h,r)
        asym_tests += 1
    for t,s in [(1,1),(1,2),(2,2)]:
        m=t*s
        G=graph_from_type(t,s,m,list(it.combinations(range(t),2)),
                          list(it.combinations(range(s),2)),
                          list(it.product(range(t),range(s))))
        assert decision(G,m) and not decision(G,m+1)
    print(f'PASS: {atlas_tests} atlas twin truncations; {component_tests} random repeated-component truncations ({yes} YES, {no} NO); explicit bridge-attached K3 case; {asym_tests} asymmetric cases; 3 extremal examples')

if __name__ == '__main__':
    main()
