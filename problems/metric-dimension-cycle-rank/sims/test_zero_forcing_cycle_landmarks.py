#!/usr/bin/env python3
"""Exhaustive small-graph test of zero-forcing-chain cycle landmarks.

For each connected graph in the NetworkX graph atlas (up to seven vertices),
find a minimum zero-forcing set and a deterministic forcing process. Contract
its forcing chains, choose a spanning tree of the quotient, and add one
endpoint of each cotree edge to the initial set. The default rule chooses the
endpoint forced later. Several deterministic quotient spanning-tree orders and
tie-breaks are tested.

This tests a proposed construction only. A failure does not refute
dim(G) <= Z(G) + c(G), and success on the finite atlas is not a proof.
Requires NetworkX.
"""
from __future__ import annotations

from itertools import combinations
import json
import random

import networkx as nx


def force_process(graph: nx.Graph, initial: tuple[int, ...]):
    black = set(initial)
    chain = {v: i for i, v in enumerate(initial)}
    time = {v: 0 for v in initial}
    forces = []
    while len(black) < graph.number_of_nodes():
        available = []
        for u in sorted(black):
            white = sorted(v for v in graph.neighbors(u) if v not in black)
            if len(white) == 1:
                available.append((u, white[0]))
        if not available:
            return None
        u, v = available[0]
        black.add(v)
        chain[v] = chain[u]
        time[v] = len(forces) + 1
        forces.append((u, v))
    return chain, time, forces


def minimum_zero_forcing_process(graph: nx.Graph):
    vertices = tuple(sorted(graph.nodes()))
    for size in range(1, len(vertices) + 1):
        for initial in combinations(vertices, size):
            result = force_process(graph, initial)
            if result is not None:
                return initial, result
    if len(vertices) == 1:
        return (vertices[0],), force_process(graph, (vertices[0],))
    raise AssertionError("connected graph has no zero-forcing set")


def metric_dimension(graph: nx.Graph) -> int:
    vertices = list(graph.nodes())
    if len(vertices) <= 1:
        return 0
    distances = dict(nx.all_pairs_shortest_path_length(graph))
    for size in range(1, len(vertices) + 1):
        for landmarks in combinations(vertices, size):
            codes = {
                v: tuple(distances[v][s] for s in landmarks)
                for v in vertices
            }
            if len(set(codes.values())) == len(vertices):
                return size
    raise AssertionError("connected graph had no resolving set")


def resolves(graph: nx.Graph, landmarks) -> bool:
    vertices = list(graph.nodes())
    distances = dict(nx.all_pairs_shortest_path_length(graph))
    codes = {
        v: tuple(distances[v][s] for s in landmarks)
        for v in vertices
    }
    return len(set(codes.values())) == len(vertices)


def quotient_cotree_edges(graph, chain):
    return [
        (u, v) for u, v in graph.edges()
        if chain[u] != chain[v]
    ]


def kruskal_tree(edges, chain_ids, weight):
    parent = {c: c for c in chain_ids}

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    tree = []
    for edge in sorted(edges, key=weight):
        u, v = edge
        a, b = find(chain[u]), find(chain[v])
        if a != b:
            parent[a] = b
            tree.append(edge)
            if len(tree) == len(chain_ids) - 1:
                break
    if len(tree) != len(chain_ids) - 1:
        raise AssertionError("forcing-chain quotient is disconnected")
    tree_set = {frozenset(edge) for edge in tree}
    cotree = [e for e in edges if frozenset(e) not in tree_set]
    return tree, cotree


def candidate_sets(graph, initial, process):
    chain, time, forces = process
    edges = quotient_cotree_edges(graph, chain)
    chain_ids = sorted(set(chain.values()))
    rng = random.Random(20261212)

    orderings = [
        lambda e: (max(time[e[0]], time[e[1]]), min(time[e[0]], time[e[1]]), e),
        lambda e: (-max(time[e[0]], time[e[1]]), e),
        lambda e: (time[e[0]] + time[e[1]], e),
        lambda e: (abs(time[e[0]] - time[e[1]]), e),
    ]
    shuffled = list(edges)
    rng.shuffle(shuffled)
    orderings.append(lambda e: (shuffled.index(e),))

    for order in orderings:
        tree, cotree = kruskal_tree(edges, chain_ids, order)
        for tie in (0, 1):
            landmarks = set(initial)
            for u, v in cotree:
                if time[u] > time[v]:
                    landmarks.add(u)
                elif time[v] > time[u]:
                    landmarks.add(v)
                else:
                    landmarks.add(min(u, v) if tie == 0 else max(u, v))
            yield tuple(sorted(landmarks)), len(cotree), tree, cotree


def graph6(graph):
    return nx.to_graph6_bytes(graph, header=False).decode("ascii").strip()


def main():
    tested = 0
    tested_constructions = 0
    failed = []
    conjecture_counterexamples = []
    for graph in nx.graph_atlas_g():
        if graph.number_of_nodes() < 2 or not nx.is_connected(graph):
            continue
        tested += 1
        initial, process = minimum_zero_forcing_process(graph)
        z = len(initial)
        c = graph.number_of_edges() - graph.number_of_nodes() + 1
        dim = metric_dimension(graph)
        if dim > z + c:
            conjecture_counterexamples.append({
                "n": graph.number_of_nodes(), "m": graph.number_of_edges(),
                "Z": z, "c": c, "dim": dim, "graph6": graph6(graph),
            })
        found = False
        for landmarks, extra_count, tree, cotree in candidate_sets(graph, initial, process):
            tested_constructions += 1
            if len(landmarks) > z + c:
                raise AssertionError("candidate exceeded Z+c")
            if resolves(graph, landmarks):
                found = True
                break
        if not found:
            failed.append({
                "n": graph.number_of_nodes(), "m": graph.number_of_edges(),
                "Z": z, "c": c, "dim": dim,
                "initial": list(initial),
                "forces": [list(edge) for edge in process[2]],
                "graph6": graph6(graph),
            })

    print(json.dumps({
        "scope": "all connected simple graphs in NetworkX graph atlas (n <= 7)",
        "tested_graphs": tested,
        "tested_constructions": tested_constructions,
        "graphs_where_later_endpoint_rule_failed_all_tested_quotient_orders": failed,
        "counterexamples_to_dim_le_Z_plus_c": conjecture_counterexamples,
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
