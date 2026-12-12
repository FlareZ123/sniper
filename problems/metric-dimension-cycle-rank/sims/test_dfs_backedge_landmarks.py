#!/usr/bin/env python3
"""Test a DFS-based candidate for dim(G) <= c(G)+1 on 2-connected graphs.

For a DFS tree rooted at r, every non-tree edge in an undirected graph joins
an ancestor to a descendant. Select the deeper endpoint of every back edge,
and add r. There are at most c(G) selected endpoints. Test whether this set
resolves the graph. The graph atlas is exhaustive through seven vertices;
several root/neighbor orders are tried. This is a candidate construction,
not a theorem.
Requires NetworkX.
"""
from __future__ import annotations

from itertools import permutations
import json
import random

import networkx as nx


def metric_dimension(graph: nx.Graph) -> int:
    vertices = list(graph.nodes())
    distances = dict(nx.all_pairs_shortest_path_length(graph))
    for size in range(1, len(vertices) + 1):
        for landmarks in __import__("itertools").combinations(vertices, size):
            codes = {
                v: tuple(distances[v][s] for s in landmarks)
                for v in vertices
            }
            if len(set(codes.values())) == len(vertices):
                return size
    raise AssertionError("connected graph had no resolving set")


def resolves(graph: nx.Graph, landmarks) -> bool:
    distances = dict(nx.all_pairs_shortest_path_length(graph))
    codes = {
        v: tuple(distances[v][s] for s in landmarks)
        for v in graph.nodes()
    }
    return len(set(codes.values())) == graph.number_of_nodes()


def dfs_candidate(graph: nx.Graph, root, neighbor_orders):
    visited = {root}
    parent = {root: None}
    depth = {root: 0}
    tree_edges = []

    def visit(u):
        for v in neighbor_orders[u]:
            if v in visited:
                continue
            visited.add(v)
            parent[v] = u
            depth[v] = depth[u] + 1
            tree_edges.append((u, v))
            visit(v)

    visit(root)
    if len(visited) != graph.number_of_nodes():
        raise AssertionError("DFS did not span connected graph")

    tree_set = {frozenset(e) for e in tree_edges}
    back_edges = [
        (u, v) for u, v in graph.edges()
        if frozenset((u, v)) not in tree_set
    ]

    def ancestor(a, x):
        while x is not None:
            if x == a:
                return True
            x = parent[x]
        return False

    deeper = set()
    for u, v in back_edges:
        if ancestor(u, v):
            deeper.add(v)
        elif ancestor(v, u):
            deeper.add(u)
        else:
            return {
                "valid_dfs": False, "tree_edges": tree_edges,
                "back_edges": back_edges, "non_ancestor_edge": [u, v],
            }
    landmarks = set(deeper) | {root}
    return {
        "valid_dfs": True,
        "tree_edges": tree_edges,
        "back_edges": back_edges,
        "deeper_endpoints": sorted(deeper),
        "landmarks": sorted(landmarks),
        "resolves": resolves(graph, landmarks),
    }


def neighbor_orderings(graph, seed=20261212):
    vertices = list(graph.nodes())
    base = {u: sorted(graph.neighbors(u)) for u in vertices}
    yield base
    yield {u: list(reversed(base[u])) for u in vertices}
    rng = random.Random(seed)
    for _ in range(8):
        order = {}
        for u in vertices:
            order[u] = list(base[u])
            rng.shuffle(order[u])
        yield order


def graph6(graph):
    return nx.to_graph6_bytes(graph, header=False).decode("ascii").strip()


def main():
    tested_graphs = 0
    tested_dfs_trees = 0
    bound_counterexamples = []
    construction_failures = []
    invalid_dfs_reports = []

    for graph in nx.graph_atlas_g():
        n = graph.number_of_nodes()
        if n < 3 or not nx.is_connected(graph) or not nx.is_biconnected(graph):
            continue
        tested_graphs += 1
        c = graph.number_of_edges() - n + 1
        dim = metric_dimension(graph)
        if dim > c + 1:
            bound_counterexamples.append({
                "n": n, "m": graph.number_of_edges(), "c": c,
                "dim": dim, "graph6": graph6(graph),
            })

        any_resolving = False
        first_failure = None
        for root in sorted(graph.nodes()):
            for order in neighbor_orderings(graph):
                tested_dfs_trees += 1
                result = dfs_candidate(graph, root, order)
                if not result["valid_dfs"]:
                    invalid_dfs_reports.append({
                        "graph6": graph6(graph), "root": root, **result,
                    })
                    continue
                if len(result["deeper_endpoints"]) > c:
                    raise AssertionError("too many back-edge endpoints")
                if result["resolves"]:
                    any_resolving = True
                    break
                if first_failure is None:
                    first_failure = result
            if any_resolving:
                break
        if not any_resolving:
            construction_failures.append({
                "n": n, "m": graph.number_of_edges(), "c": c,
                "dim": dim, "graph6": graph6(graph),
                "first_failed_dfs": first_failure,
            })

    print(json.dumps({
        "scope": "all 2-connected simple graphs in NetworkX graph atlas (n <= 7)",
        "tested_graphs": tested_graphs,
        "tested_dfs_trees": tested_dfs_trees,
        "counterexamples_to_dim_le_c_plus_1": bound_counterexamples,
        "graphs_with_no_resolving_DFS_backedge_candidate_in_tested_orders": construction_failures,
        "invalid_dfs_reports": invalid_dfs_reports,
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
