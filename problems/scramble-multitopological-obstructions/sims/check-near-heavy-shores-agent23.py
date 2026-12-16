#!/usr/bin/env python3
"""Exact small-graph checks for the near-heavy directional compression lemmas.

Uses NetworkX 3.x. All cut/port-connectivity comparisons are integer exact;
randomness only selects test graphs (fixed seed).
"""
import itertools as it
import random
import networkx as nx


def smooth(H, protected):
    H = H.copy()
    while True:
        v = next((v for v in H if v not in protected and len(H[v]) == 2), None)
        if v is None:
            return H
        u, w = H[v]
        k = min(H.number_of_edges(v, u), H.number_of_edges(v, w))
        H.remove_node(v)
        H.add_edges_from([(u, w)] * k)


def trim_tree(T, marked):
    T = T.copy()
    while True:
        q = [v for v in T if T.degree(v) <= 1 and v not in marked]
        if not q:
            return T
        T.remove_nodes_from(q)


def add_path(H, P):
    for u, v in zip(P, P[1:]):
        if not H.has_edge(u, v):
            H.add_edge(u, v)


def block_piece(B, marks):
    marks = list(marks)
    H = nx.MultiGraph()
    H.add_nodes_from(marks)
    if len(marks) <= 1:
        return H
    if len(B) == 2:
        assert B.number_of_edges() >= 2
        H.add_edges_from([(marks[0], marks[1])] * 2)
        return H
    S = nx.Graph(B)
    u, v = marks[:2]
    paths = list(it.islice(nx.node_disjoint_paths(S, u, v), 2))
    assert len(paths) == 2
    for path in paths:
        add_path(H, path)
    # Use the vertices already on selected edges, not isolated future marks.
    used = {u for u in H if H.degree(u)}
    for p in marks[2:]:
        if p in used:
            continue
        T = S.copy()
        sink = max(S) + 1
        T.add_edges_from((q, sink) for q in used)
        paths = list(it.islice(nx.node_disjoint_paths(T, p, sink), 2))
        assert len(paths) == 2
        old = used.copy()
        for path in paths:
            q = next(i for i, v in enumerate(path) if v in old)
            add_path(H, path[:q+1])
            used.update(path[:q+1])
    assert set(marks) <= used
    return H


def bridgeless_gadget(B, ports):
    ports = set(ports)
    assert ports and nx.is_connected(B) and not list(nx.bridges(B))
    if len(ports) == 1:
        H = nx.MultiGraph()
        H.add_nodes_from(ports)
        return H
    S = nx.Graph(B)
    blocks = list(nx.biconnected_components(S))
    vertices = set(nx.articulation_points(S)) | ports
    T = nx.Graph()
    for i, block in enumerate(blocks):
        for v in vertices & block:
            T.add_edge(('b', i), ('v', v))
    T = trim_tree(T, {('v', p) for p in ports})
    H = nx.MultiGraph()
    for kind, i in T:
        if kind == 'b':
            marks = [v for _, v in T[(kind, i)]]
            piece = block_piece(B.subgraph(blocks[i]), marks)
            H.add_nodes_from(piece)
            H.add_edges_from(piece.edges())
    return smooth(H, ports)


def bridge_gadget(B, ports):
    ports = set(ports)
    bridges = list(nx.bridges(B))
    S = B.copy()
    S.remove_edges_from(bridges)
    comps = list(nx.connected_components(S))
    cid = {v: i for i, C in enumerate(comps) for v in C}
    T = nx.Graph()
    T.add_nodes_from(range(len(comps)))
    for u, v in bridges:
        T.add_edge(cid[u], cid[v], original=(u, v))
    marked = {cid[v] for v in ports}
    T = trim_tree(T, marked)
    H = nx.MultiGraph()
    for i in T:
        C = comps[i]
        marks = (C & ports) | {next(v for v in T.edges[i, j]['original'] if v in C) for j in T[i]}
        if i not in marked and T.degree(i) == 2:
            path = nx.shortest_path(S.subgraph(C), *marks) if len(marks) == 2 else list(marks)
            H.add_nodes_from(path)
            add_path(H, path)
        else:
            piece = bridgeless_gadget(S.subgraph(C).copy(), marks)
            H.add_nodes_from(piece)
            H.add_edges_from(piece.edges())
    H.add_edges_from(T.edges[i, j]['original'] for i, j in T.edges())
    return smooth(H, ports)


def partitions(B, ports, deleted):
    R = B.copy()
    R.remove_node(deleted)
    return {frozenset(C & ports) for C in nx.connected_components(R) if C & ports}


def extension(B, stubs):
    V = list(B)
    at = {v: i for i, v in enumerate(V)}
    E = [(at[u], at[v]) for u, v in B.edges()]
    ps = [at[v] for v in stubs]
    result = [10**9] * (1 << len(ps))
    for m in range(1 << len(V)):
        c = sum(((m >> u) ^ (m >> v)) & 1 for u, v in E)
        if c > 2:
            continue
        mask = sum(((m >> v) & 1) << j for j, v in enumerate(ps))
        for a in range(len(result)):
            result[a] = min(result[a], c + (mask ^ a).bit_count())
    return result


def main():
    rng = random.Random(231201)
    graphs = [G for G in nx.graph_atlas_g() if len(G) and nx.is_connected(G)]
    for _ in range(400):
        n = rng.randrange(3, 13)
        G = nx.random_labeled_tree(n, seed=rng.randrange(1 << 30))
        for u, v in it.combinations(range(n), 2):
            if rng.random() < .18:
                G.add_edge(u, v)
        graphs.append(G)
    bridgeless_cases = deletion_checks = extension_cases = extension_masks = 0
    max_h = max_g = 0
    for G in graphs:
        B = nx.MultiGraph(G)
        for u, v in G.edges():
            if rng.random() < .3:
                B.add_edge(u, v)
        for b in (3, 4):
            stubs = [rng.choice(list(B)) for _ in range(b)]
            ports = set(stubs)
            H = bridge_gadget(B, ports)
            assert ports <= set(H) and nx.is_connected(H)
            assert len(H) <= 132
            assert extension(B, stubs) == extension(H, stubs)
            extension_cases += 1
            extension_masks += 1 << b
            max_g = max(max_g, len(H))
            if not list(nx.bridges(B)):
                H = bridgeless_gadget(B, ports)
                assert ports <= set(H) and nx.is_connected(H) and not list(nx.bridges(H))
                assert len(H) <= (8 if b == 3 else 22)
                for v in H:
                    assert partitions(B, ports, v) == partitions(H, ports, v)
                    deletion_checks += 1
                bridgeless_cases += 1
                max_h = max(max_h, len(H))
    rounding = 0
    for b in (3, 4):
        for A, P in it.product(range(1 << b), repeat=2):
            z = (A ^ P).bit_count()
            for a, c in it.product(range(5), range(2, 5)):
                if a+c+z > 4:
                    continue
                for color in (0, 1):
                    # At least one used attachment lies on the crossing egg's side.
                    ac = sum((A >> j & 1) == color for j in range(b))
                    pc = sum((P >> j & 1) == color for j in range(b))
                    if ac == 0 or (b == 4 and pc < 2):
                        continue
                    assert a + b-ac <= 4
                    rounding += 1
    print(f'{len(graphs)} graphs; {extension_cases} extension cases, {extension_masks} masks; '
          f'{bridgeless_cases} bridgeless gadgets, {deletion_checks} deletion partitions; '
          f'{rounding} rounding states; max gadget orders {max_g}/{max_h}; all passed')


if __name__ == '__main__':
    main()
