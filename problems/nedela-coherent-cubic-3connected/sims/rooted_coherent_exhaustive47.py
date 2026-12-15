#!/usr/bin/env python3
"""Exhaustive rooted-coherent tests for cyclically 4-edge-connected cubic graphs.

The census uses the I-extension generation theorem (K4 and Q3 bases), exact
isomorphism checks after Weisfeiler-Lehman bucketing, and exhaustive partition
search.  No probabilistic claim is used for the finite census.
"""
import argparse
import random
import warnings

import networkx as nx
from networkx.algorithms.graph_hashing import weisfeiler_lehman_graph_hash

warnings.filterwarnings(
    "ignore",
    message="The hashes produced for graphs without node or edge attributes changed in v3.5.*",
)


def cyclically_four_edge_connected(G):
    """Every edge cut with cyclic induced sides has size at least four."""
    nodes = list(G)
    n = len(nodes)
    index = {v: i for i, v in enumerate(nodes)}
    adj = [0] * n
    for u, v in G.edges():
        adj[index[u]] |= 1 << index[v]
        adj[index[v]] |= 1 << index[u]
    all_vertices = (1 << n) - 1

    def has_cycle(mask):
        vertices = [i for i in range(n) if mask >> i & 1]
        if len(vertices) < 3:
            return False
        edge_count = sum((adj[i] & mask).bit_count() for i in vertices) // 2
        seen = 0
        components = 0
        for start in vertices:
            if seen >> start & 1:
                continue
            components += 1
            seen |= 1 << start
            stack = [start]
            while stack:
                u = stack.pop()
                todo = adj[u] & mask & ~seen
                while todo:
                    bit = todo & -todo
                    todo -= bit
                    v = bit.bit_length() - 1
                    seen |= bit
                    stack.append(v)
        return edge_count >= len(vertices) - components + 1

    for side in range(1, all_vertices):
        if not (side & 1):
            continue
        other = all_vertices ^ side
        cut = 0
        for u, v in G.edges():
            if ((side >> index[u]) ^ (side >> index[v])) & 1:
                cut += 1
                if cut >= 4:
                    break
        if cut < 4 and has_cycle(side) and has_cycle(other):
            return False
    return True


def add_unique(pool, G):
    digest = weisfeiler_lehman_graph_hash(G, iterations=4)
    bucket = pool.setdefault(digest, [])
    for old in bucket:
        if nx.is_isomorphic(old, G):
            return False
    bucket.append(G)
    return True


def i_extension(G, first, second):
    a, b = first
    c, d = second
    H = G.copy()
    H.remove_edge(a, b)
    H.remove_edge(c, d)
    u = max(G.nodes()) + 1
    v = u + 1
    H.add_nodes_from((u, v))
    H.add_edges_from(((a, u), (b, u), (c, v), (d, v), (u, v)))
    return H


def coherent_partitions(G):
    """Return all J masks for which A=V\\J is a tree and J has the required edge count."""
    nodes = list(G)
    n = len(nodes)
    index = {v: i for i, v in enumerate(nodes)}
    edges = [(index[a], index[b]) for a, b in G.edges()]
    adj = [0] * n
    for a, b in edges:
        adj[a] |= 1 << b
        adj[b] |= 1 << a
    if n % 4 not in (0, 2):
        return []
    wanted_j_edges = 0 if n % 4 == 2 else 1
    all_vertices = (1 << n) - 1
    result = []

    for J in range(1 << n):
        j_edges = 0
        for a, b in edges:
            if (J >> a & 1) and (J >> b & 1):
                j_edges += 1
                if j_edges > wanted_j_edges:
                    break
        if j_edges != wanted_j_edges:
            continue
        A = all_vertices ^ J
        if not A:
            continue
        induced_edges = sum(
            (adj[i] & A).bit_count() for i in range(n) if A >> i & 1
        ) // 2
        if induced_edges != A.bit_count() - 1:
            continue
        first = (A & -A).bit_length() - 1
        seen = 1 << first
        stack = [first]
        while stack:
            u = stack.pop()
            todo = adj[u] & A & ~seen
            while todo:
                bit = todo & -todo
                todo -= bit
                v = bit.bit_length() - 1
                seen |= bit
                stack.append(v)
        if seen == A:
            result.append(J)
    return result


def rooted_pair_failures(G):
    """Check all nonadjacent x,b and all oriented edges a-b."""
    nodes = list(G)
    n = len(nodes)
    index = {v: i for i, v in enumerate(nodes)}
    adj = [0] * n
    for u, v in G.edges():
        adj[index[u]] |= 1 << index[v]
        adj[index[v]] |= 1 << index[u]

    covered = set()
    for J in coherent_partitions(G):
        A = ((1 << n) - 1) ^ J
        for b in range(n):
            if not (J >> b & 1):
                continue
            for a in range(n):
                if not (adj[b] >> a & 1) or not (A >> a & 1):
                    continue
                xs = J & ~(1 << b) & ~adj[b]
                while xs:
                    bit = xs & -xs
                    xs -= bit
                    covered.add((bit.bit_length() - 1, b, a))

    failures = []
    for b in range(n):
        for a in range(n):
            if not (adj[b] >> a & 1):
                continue
            for x in range(n):
                if x != b and not (adj[b] >> x & 1) and (x, b, a) not in covered:
                    failures.append((nodes[x], nodes[b], nodes[a]))
    return failures


def check_graph(name, G):
    if not cyclically_four_edge_connected(G) or nx.node_connectivity(G) < 3:
        raise AssertionError(f"{name} is not a 3-connected cyclically 4-edge-connected cubic graph")
    failures = rooted_pair_failures(G)
    if failures:
        raise AssertionError(
            f"rooted property fails for {name}: {failures[:8]}; "
            f"edges={sorted(tuple(sorted(e)) for e in G.edges())}"
        )


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-order", type=int, default=12)
    parser.add_argument("--random-per-order", type=int, default=1)
    args = parser.parse_args()
    if args.max_order < 4 or args.max_order % 2:
        raise ValueError("--max-order must be an even integer at least 4")

    pool = {}
    add_unique(pool, nx.complete_graph(4))
    add_unique(pool, nx.cubical_graph())
    counts = {}

    # Wormald I-extension generation from K4 and Q3.
    for order in range(4, args.max_order + 1, 2):
        graphs = [g for bucket in pool.values() for g in bucket if len(g) == order]
        if not graphs:
            continue
        counts[order] = len(graphs)
        print(f"order {order}: {len(graphs)} isomorphism classes", flush=True)
        for G in graphs:
            check_graph(f"generated order-{order} graph", G)
        if order + 2 > args.max_order:
            break
        new_count = 0
        for G in graphs:
            edges = list(G.edges())
            for i, first in enumerate(edges):
                for second in edges[i + 1:]:
                    if not set(first).isdisjoint(second):
                        continue
                    H = i_extension(G, first, second)
                    if not cyclically_four_edge_connected(H) or nx.node_connectivity(H) < 3:
                        continue
                    if add_unique(pool, H):
                        new_count += 1
        print(f"  generated order {order + 2}: {new_count} new classes", flush=True)

    wagner = nx.cycle_graph(8)
    wagner.add_edges_from((i, i + 4) for i in range(4))
    named = [
        ("Petersen", nx.petersen_graph()),
        ("Heawood", nx.heawood_graph()),
        ("Dodecahedron", nx.dodecahedral_graph()),
        ("Desargues", nx.desargues_graph()),
        ("Pappus", nx.pappus_graph()),
        ("Moebius-Kantor", nx.moebius_kantor_graph()),
        ("Wagner", wagner),
        ("K3,3", nx.complete_bipartite_graph(3, 3)),
    ]
    for name, G in named:
        check_graph(name, G)
        print(f"named {name} (order {len(G)}): PASS", flush=True)

    rng = random.Random(470047)
    for order in (14, 16, 18):
        accepted = 0
        attempts = 0
        while accepted < args.random_per_order and attempts < 300:
            attempts += 1
            G = nx.random_regular_graph(3, order, seed=rng.randrange(1 << 30))
            if nx.node_connectivity(G) < 3 or not cyclically_four_edge_connected(G):
                continue
            check_graph(f"random order-{order} graph", G)
            accepted += 1
        if accepted != args.random_per_order:
            raise AssertionError(f"only found {accepted} cyclically 4-edge-connected graphs of order {order}")
        print(f"random order {order}: {accepted} full triple checks passed in {attempts} attempts", flush=True)

    print("PASS: rooted coherent-partition property holds for the full test corpus")
    print("I-extension census counts:", counts)
    print("Property: for every nonadjacent x,b and every edge a-b, some coherent partition has x,b in J and a in A.")


if __name__ == "__main__":
    main()
