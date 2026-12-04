#!/usr/bin/env python3
"""Independent exact verifier for Agent13's 35-vertex counterexample.

Python standard library only.  This reconstructs the graphs, decomposition,
and minor models from their definitions; it does not import author code.
It also enumerates all 2**20 subsets of the underlying multigraph, using
integer Gray-code cut updates, rather than only testing a compressed profile.

Run:
    python linegraph_b_agent61.py --output linegraph-b-agent61.json
"""

from __future__ import annotations

import argparse
from collections import Counter
from itertools import combinations, product
import json
from math import comb
from pathlib import Path
from time import perf_counter


def require(condition: bool, message: str) -> None:
    if not condition:
        raise AssertionError(message)


def adjacency(n: int, edges: list[tuple[int, int]]) -> list[set[int]]:
    result = [set() for _ in range(n)]
    for u, v in edges:
        require(u != v, "Loops are not allowed")
        result[u].add(v)
        result[v].add(u)
    return result


def connected(vertices: set[int], neighbors: list[set[int]]) -> bool:
    if not vertices:
        return False
    seen = {next(iter(vertices))}
    stack = list(seen)
    while stack:
        v = stack.pop()
        for u in neighbors[v] & vertices:
            if u not in seen:
                seen.add(u)
                stack.append(u)
    return seen == vertices


def line_adjacency(edges: list[tuple[int, int]]) -> list[set[int]]:
    result = [set() for _ in edges]
    for i, j in combinations(range(len(edges)), 2):
        if set(edges[i]) & set(edges[j]):
            result[i].add(j)
            result[j].add(i)
    return result


def build() -> dict:
    roots = list(range(5))
    arms = [list(range(5 + 5 * j, 10 + 5 * j)) for j in range(3)]
    f_edges: list[tuple[int, int]] = []
    g_edges: list[tuple[int, int]] = []
    # Each entry is a set of vertices of L(G), hence a set of G-edge IDs.
    line_minor: list[set[int]] = []

    def add_g(u: int, v: int) -> int:
        g_edges.append(tuple(sorted((u, v))))
        return len(g_edges) - 1

    def add_f(u: int, v: int, branch: set[int]) -> None:
        f_edges.append(tuple(sorted((u, v))))
        line_minor.append(branch)

    for j, arm in enumerate(arms):
        for u, v in combinations(arm, 2):
            add_f(u, v, {add_g(u, v)})
        for i, a in enumerate(arm):
            r = roots[i]
            add_f(r, a, {add_g(r, a)})
            x = 20 + 5 * j + i
            add_f(r, a, {add_g(r, x), add_g(x, a)})

    require(len(f_edges) == 60, "F must have 60 edge copies")
    require(len(g_edges) == 75, "G must have 75 edges")
    require(len(set(g_edges)) == 75, "G must be simple")
    require(set(sum((list(e) for e in g_edges), [])) == set(range(35)),
            "G must have exactly the declared 35 vertices")
    g_adj = adjacency(35, g_edges)
    require(Counter(map(len, g_adj)) == Counter({6: 20, 2: 15}),
            "G has incorrect degree profile")
    require(connected(set(range(35)), g_adj), "G must be connected")

    # Central root bag plus exactly five size-six transition bags per arm.
    # At transition i, keep roots i..4 and arm vertices 0..i.
    bags: list[set[int]] = [set(roots)]
    tree_edges: list[tuple[int, int]] = []
    transitions: dict[tuple[int, int], int] = {}
    for j, arm in enumerate(arms):
        previous = 0
        for i in range(5):
            b = len(bags)
            bags.append(set(roots[i:]) | set(arm[:i + 1]))
            tree_edges.append((previous, b))
            transitions[j, i] = b
            previous = b
    for j, arm in enumerate(arms):
        for i, a in enumerate(arm):
            b = len(bags)
            bags.append({roots[i], a, 20 + 5 * j + i})
            tree_edges.append((transitions[j, i], b))
    require(len(bags) == 31 and len(tree_edges) == 30,
            "The decomposition must have 31 bags and 30 tree edges")
    tree_adj = adjacency(len(bags), tree_edges)
    require(connected(set(range(len(bags))), tree_adj),
            "The bag graph must be connected and hence a tree")
    require(max(map(len, bags)) == 6, "Decomposition must have width five")
    for u, v in g_edges:
        require(any(u in bag and v in bag for bag in bags),
                f"Uncovered edge {(u, v)}")
    for v in range(35):
        containing = {i for i, bag in enumerate(bags) if v in bag}
        require(connected(containing, tree_adj),
                f"Running intersection failed at vertex {v}")

    # One connected root-plus-first-arm branch set, and five singleton
    # vertices of the second arm, give a K6 minor in G.
    k6_minor = [set(roots) | set(arms[0])] + [{v} for v in arms[1]]
    require(sum(map(len, k6_minor)) == len(set().union(*k6_minor)),
            "K6 branch sets overlap")
    for branch in k6_minor:
        require(connected(branch, g_adj), "Disconnected K6 branch set")
    for a, b in combinations(k6_minor, 2):
        require(any(g_adj[u] & b for u in a), "Missing K6 adjacency")

    # Every G edge belongs to one of 60 branch sets.  Check connectedness
    # and BOTH directions of the asserted contracted adjacency relation.
    f_line = line_adjacency(f_edges)
    g_line = line_adjacency(g_edges)
    require(len(line_minor) == 60, "Need 60 line-graph branch sets")
    require(Counter(map(len, line_minor)) == Counter({1: 45, 2: 15}),
            "Line-graph branch-set sizes are wrong")
    require(sum(map(len, line_minor)) == len(set().union(*line_minor)) == 75,
            "Line-graph branch sets must partition all 75 vertices")
    for branch in line_minor:
        require(connected(branch, g_line), "Disconnected line-graph branch")
    for i, j in combinations(range(60), 2):
        contracted_adjacent = any(g_line[u] & line_minor[j]
                                 for u in line_minor[i])
        require(contracted_adjacent == (j in f_line[i]),
                f"Contracted adjacency mismatch at {(i, j)}")

    return {
        "f_edges": f_edges,
        "g_edges": g_edges,
        "bags": [sorted(bag) for bag in bags],
        "bag_tree_edges": tree_edges,
        "k6_minor_branch_sets": [sorted(b) for b in k6_minor],
        "line_minor_branch_sets": [sorted(b) for b in line_minor],
    }


def exhaustive_cuts(f_edges: list[tuple[int, int]]) -> dict:
    weighted: list[dict[int, int]] = [dict() for _ in range(20)]
    for u, v in f_edges:
        weighted[u][v] = weighted[u].get(v, 0) + 1
        weighted[v][u] = weighted[v].get(u, 0) + 1
    degree = [sum(neighbors.values()) for neighbors in weighted]
    require(degree == [6] * 20, "F must be six-regular")

    mask = size = cut = 0
    minima = [0] + [10**9] * 10
    witnesses = [0] * 11
    cardinalities = [0] * 21
    cardinalities[0] = 1
    # The toggled bit at Gray-code step k is the lowest set bit of k.
    for step in range(1, 1 << 20):
        bit = step & -step
        v = bit.bit_length() - 1
        internal = sum(w for u, w in weighted[v].items()
                       if mask & (1 << u))
        if mask & bit:
            size -= 1
            cut -= degree[v] - 2 * internal
        else:
            size += 1
            cut += degree[v] - 2 * internal
        mask ^= bit
        cardinalities[size] += 1
        if 1 <= size <= 10 and cut < minima[size]:
            minima[size] = cut
            witnesses[size] = mask

    require(cardinalities == [comb(20, k) for k in range(21)],
            "Incorrect number of visited subsets at some cardinality")
    require((mask, size, cut) == (1 << 19, 1, 6),
            "Wrong final Gray-code state")
    expected = [6, 8, 10, 12, 10, 12, 14, 16, 16, 18]
    require(minima[1:] == expected, "Cut profile differs from manuscript")

    # Directly recompute the cut of each reported minimizer, without updates.
    for k in range(1, 11):
        witness = witnesses[k]
        direct = sum(bool(witness & (1 << u)) != bool(witness & (1 << v))
                     for u, v in f_edges)
        require(witness.bit_count() == k and direct == minima[k],
                f"Cut minimizer failed direct check at size {k}")

    triples = [t for t in product(range(1, 11), repeat=3) if sum(t) == 20]
    cut_sum_minimum = min(sum(minima[k] for k in t) for t in triples)
    require(cut_sum_minimum == 38, "Centroid three-cut minimum must be 38")
    minimizing = [t for t in triples
                  if sum(minima[k] for k in t) == cut_sum_minimum]
    require(cut_sum_minimum // 2 - 1 == 18, "Wrong treewidth lower bound")
    require((5 + 1) * 6 // 2 - 1 == 17, "Wrong conjectured upper bound")
    return {
        "subsets_enumerated": 1 << 20,
        "cardinality_counts": cardinalities,
        "cut_minima_sizes_1_through_10": minima[1:],
        "minimizer_vertex_sets": [
            [v for v in range(20) if witnesses[k] & (1 << v)]
            for k in range(1, 11)
        ],
        "balanced_size_triples_tested": len(triples),
        "minimum_three_cut_sum": cut_sum_minimum,
        "minimizing_ordered_size_triples": minimizing,
        "minimum_centroid_load": cut_sum_minimum // 2,
        "line_graph_treewidth_lower_bound": cut_sum_minimum // 2 - 1,
        "conjectured_upper_bound": 17,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, help="Also save complete JSON")
    args = parser.parse_args()
    start = perf_counter()
    certificates = build()
    cuts = exhaustive_cuts(certificates["f_edges"])
    result = {
        "status": "PASS",
        "scope": "Independent finite checks for the 35-vertex witness",
        "proof_blob": "7000242116bdd7e786934c4c7d7ee9489d322944",
        "inherited_argument_blob": "a6b42b1240bec508592426ffbfab6270096a40c0",
        "graph_summary": {
            "simple_G_vertices": 35, "simple_G_edges": 75,
            "simple_G_degree_counts": {"6": 20, "2": 15},
            "multigraph_F_vertices": 20, "multigraph_F_edge_copies": 60,
            "decomposition_bags": 31, "decomposition_width": 5,
            "K6_minor_verified": True,
            "G_treewidth": 5,
            "line_minor_branch_sets": 60,
            "line_minor_branch_set_sizes": {"1": 45, "2": 15},
            "contracted_line_graph_exactly_LF": True,
        },
        "cuts": cuts,
        "certificates": certificates,
        "runtime_seconds": round(perf_counter() - start, 6),
    }
    if args.output:
        args.output.write_text(json.dumps(result, indent=2) + "\n")
    concise = {k: v for k, v in result.items() if k != "certificates"}
    print(json.dumps(concise, indent=2))


if __name__ == "__main__":
    main()
