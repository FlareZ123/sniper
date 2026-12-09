#!/usr/bin/env python3
"""Exact minimum-degree realization of an integral tree metric.

Standard-library CLI:
    python integral_tree_metric_cli.py metric.json --degree 3 --host
    python integral_tree_metric_cli.py metric.json --bipartite --host
    python integral_tree_metric_cli.py - -d 2 < metric.json

Input is either a square JSON distance matrix or an object:
    {"distances": [[0, 1], [1, 0]], "d": 2, "labels": ["a", "b"]}
The optional object field "bipartite": true selects bipartite realizations.
CLI mode and degree arguments override the corresponding object settings.

The optimal bag weights attain the minimum for degree AT LEAST d. For
unrestricted exact degree, one extra vertex is necessary precisely when
d is below the model's minimum degree. --host emits the EXACT-degree
minimum host, including that extra vertex when needed.

All input terminal distances, reconstructed tree distances, model
distances, and (when emitted) host distances and degrees are checked
exactly with integers. A valid but bipartite-infeasible metric returns
"feasible": false. Invalid input and resource-limit errors exit with 2.
"""

from __future__ import annotations

import argparse
from collections import deque
from itertools import combinations
import json
from pathlib import Path
import sys
from typing import Any


def require_int(value: Any, name: str, minimum: int = 0) -> int:
    if isinstance(value, bool) or not isinstance(value, int) or value < minimum:
        raise ValueError(f"{name} must be an integer at least {minimum}")
    return value


def parse_problem(data: Any, degree: int | None, mode: str | None):
    if isinstance(data, list):
        matrix = data
        options = {}
    elif isinstance(data, dict):
        if "distances" not in data:
            raise ValueError("the input object needs a 'distances' matrix")
        matrix = data["distances"]
        options = data
    else:
        raise ValueError("input must be a distance matrix or a JSON object")

    if not isinstance(matrix, list) or len(matrix) < 2:
        raise ValueError("the distance matrix must contain at least two terminals")
    n = len(matrix)
    for i, row in enumerate(matrix):
        if not isinstance(row, list) or len(row) != n:
            raise ValueError("the distance matrix must be square")
        for j, entry in enumerate(row):
            require_int(entry, f"distance[{i}][{j}]")
            if i == j and entry != 0:
                raise ValueError("diagonal distances must be zero")
            if i != j and entry == 0:
                raise ValueError("distinct terminals must have positive distance")
    for i in range(n):
        for j in range(i):
            if matrix[i][j] != matrix[j][i]:
                raise ValueError("the distance matrix must be symmetric")

    if degree is None:
        degree = options.get("d", options.get("degree"))
    degree = require_int(degree, "degree d", 1)
    if mode is None:
        bipartite = options.get("bipartite", False)
        if not isinstance(bipartite, bool):
            raise ValueError("'bipartite' must be true or false")
        mode = "bipartite" if bipartite else "unrestricted"

    labels = options.get("labels", list(range(n)))
    if not isinstance(labels, list) or len(labels) != n:
        raise ValueError("'labels' must have one entry per terminal")
    if any(isinstance(v, (list, dict)) for v in labels):
        raise ValueError("terminal labels must be JSON scalar values")
    return matrix, degree, mode, labels


def weighted_distances(tree: dict[int, dict[int, int]], source: int):
    distances = {source: 0}
    stack = [source]
    while stack:
        v = stack.pop()
        for w, length in tree[v].items():
            if w not in distances:
                distances[w] = distances[v] + length
                stack.append(w)
    return distances


def weighted_path(tree: dict[int, dict[int, int]], source: int, target: int):
    parent = {source: None}
    stack = [source]
    while stack and target not in parent:
        v = stack.pop()
        for w in tree[v]:
            if w not in parent:
                parent[w] = v
                stack.append(w)
    if target not in parent:
        raise ValueError("internal reconstruction error: disconnected tree")
    path = []
    at = target
    while at is not None:
        path.append(at)
        at = parent[at]
    return path[::-1]


def additive_half_tree(matrix: list[list[int]]):
    """Additive phylogeny on 2*matrix; every edge length is an integer half-unit."""
    n = len(matrix)
    twice = [[2 * x for x in row] for row in matrix]
    tree: dict[int, dict[int, int]] = {}
    terminal: dict[int, int] = {}
    next_internal = n

    def connect(u: int, v: int, length: int):
        if length <= 0 or u == v:
            raise ValueError("matrix is not a tree metric: invalid tree edge")
        tree.setdefault(u, {})[v] = length
        tree.setdefault(v, {})[u] = length

    def attachment(start: int, end: int, distance: int):
        nonlocal next_internal
        path = weighted_path(tree, start, end)
        if distance == 0:
            return start
        remaining = distance
        for u, v in zip(path, path[1:]):
            length = tree[u][v]
            if remaining == length:
                return v
            if remaining < length:
                if remaining <= 0:
                    raise ValueError("matrix is not a tree metric: bad attachment")
                fresh = next_internal
                next_internal += 1
                del tree[u][v]
                del tree[v][u]
                connect(u, fresh, remaining)
                connect(fresh, v, length - remaining)
                return fresh
            remaining -= length
        raise ValueError("matrix is not a tree metric: attachment exceeds a path")

    def reconstruct(indices: list[int]):
        if len(indices) == 2:
            i, j = indices
            connect(i, j, twice[i][j])
            terminal[i], terminal[j] = i, j
            return
        j = indices[-1]
        earlier = indices[:-1]
        numerator, i, k = min(
            (twice[i][j] + twice[j][k] - twice[i][k], i, k)
            for i, k in combinations(earlier, 2)
        )
        if numerator < 0 or numerator % 2:
            raise ValueError("matrix is not an integral tree metric")
        limb = numerator // 2
        offset = twice[i][j] - limb
        if not 0 <= offset <= twice[i][k]:
            raise ValueError("matrix is not a tree metric: invalid limb position")
        reconstruct(earlier)
        point = attachment(terminal[i], terminal[k], offset)
        if limb == 0:
            if point in terminal.values():
                raise ValueError("matrix identifies two distinct terminals")
            terminal[j] = point
        else:
            connect(point, j, limb)
            terminal[j] = j

    reconstruct(list(range(n)))
    terminals = [terminal[i] for i in range(n)]
    for i, source in enumerate(terminals):
        distances = weighted_distances(tree, source)
        for j, target in enumerate(terminals):
            if distances[target] != twice[i][j]:
                raise ValueError(
                    "matrix is not a tree metric: additive reconstruction "
                    f"disagrees at terminals {i}, {j}"
                )
    return tree, terminals


def bfs(adjacency: list[list[int]], source: int):
    distances = [-1] * len(adjacency)
    parent = [-1] * len(adjacency)
    distances[source] = 0
    order = [source]
    queue = deque([source])
    while queue:
        v = queue.popleft()
        for w in adjacency[v]:
            if distances[w] < 0:
                distances[w] = distances[v] + 1
                parent[w] = v
                order.append(w)
                queue.append(w)
    return distances, parent, order


def check_terminal_distances(adjacency, terminals, matrix, description):
    for i, source in enumerate(terminals):
        distances, _, _ = bfs(adjacency, source)
        if any(x < 0 for x in distances):
            raise ValueError(f"internal error: {description} is disconnected")
        for j, target in enumerate(terminals):
            if distances[target] != matrix[i][j]:
                raise ValueError(
                    f"internal error: {description} distance at {i}, {j} "
                    f"is {distances[target]}, expected {matrix[i][j]}"
                )


def build_model(tree, terminals, expansion_limit: int):
    weighted_edges = [
        (u, v, length)
        for u in sorted(tree)
        for v, length in sorted(tree[u].items())
        if u < v
    ]
    half_order = 1 + sum(length for _, _, length in weighted_edges)
    if half_order > expansion_limit:
        raise ValueError(
            f"half-unit expansion needs {half_order} vertices; "
            "increase --expansion-limit to allow it"
        )
    old_to_half = {old: i for i, old in enumerate(sorted(tree))}
    half_adj = [[] for _ in old_to_half]

    def join(u, v):
        half_adj[u].append(v)
        half_adj[v].append(u)

    for old_u, old_v, length in weighted_edges:
        previous = old_to_half[old_u]
        for _ in range(length - 1):
            new = len(half_adj)
            half_adj.append([])
            join(previous, new)
            previous = new
        join(previous, old_to_half[old_v])
    half_terminals = [old_to_half[v] for v in terminals]
    depth, parent, order = bfs(half_adj, half_terminals[0])
    if any(depth[v] % 2 for v in half_terminals):
        raise ValueError("internal error: terminal half-tree parity mismatch")

    even_vertices = [v for v in order if depth[v] % 2 == 0]
    half_to_model = {v: i for i, v in enumerate(even_vertices)}
    model_edges = set()
    for v in order:
        if depth[v] % 2 == 1:
            neighbors = sorted(half_to_model[w] for w in half_adj[v])
            for u, w in combinations(neighbors, 2):
                model_edges.add((u, w))
    edges = sorted(model_edges)
    adjacency = [[] for _ in even_vertices]
    for u, v in edges:
        adjacency[u].append(v)
        adjacency[v].append(u)

    closed_order = [half_to_model[v] for v in reversed(even_vertices)]
    closed_target = [0] * len(even_vertices)
    for half, v in half_to_model.items():
        if half == half_terminals[0]:
            closed_target[v] = v
        else:
            closed_target[v] = half_to_model[parent[parent[half]]]
    model_terminals = [half_to_model[v] for v in half_terminals]
    return adjacency, edges, model_terminals, closed_order, closed_target, half_order


def optimal_weights(adjacency, degree, mode, closed_order, closed_target):
    n = len(adjacency)
    demands = [max(0, degree - len(neighbors)) for neighbors in adjacency]
    extra = [0] * n
    if mode == "unrestricted":
        for v in closed_order:
            covered = extra[v] + sum(extra[w] for w in adjacency[v])
            extra[closed_target[v]] += max(0, demands[v] - covered)
    else:
        _, parent, order = bfs(adjacency, 0)
        for v in reversed(order[1:]):
            covered = sum(extra[w] for w in adjacency[v])
            extra[parent[v]] += max(0, demands[v] - covered)
        root_residual = max(0, demands[0] - sum(extra[w] for w in adjacency[0]))
        extra[adjacency[0][0]] += root_residual

    weights = [1 + x for x in extra]
    bag_degrees = [
        sum(weights[w] for w in adjacency[v])
        + (weights[v] - 1 if mode == "unrestricted" else 0)
        for v in range(n)
    ]
    if min(bag_degrees) < degree:
        raise ValueError("internal error: covering did not meet the degree demand")
    return demands, extra, weights, bag_degrees


def odd_triple(matrix):
    for i, j, k in combinations(range(len(matrix)), 3):
        perimeter = matrix[i][j] + matrix[j][k] + matrix[k][i]
        if perimeter % 2:
            return {"terminal_indices": [i, j, k], "perimeter": perimeter}
    return None


def explicit_host(model_adj, model_edges, terminals, weights, degree, mode,
                  correction, matrix, vertex_limit, edge_limit):
    base_order = sum(weights)
    host_order = base_order + correction
    edge_count = sum(weights[u] * weights[v] for u, v in model_edges)
    if mode == "unrestricted":
        edge_count += sum(w * (w - 1) // 2 for w in weights)
    edge_count += correction * degree
    if host_order > vertex_limit:
        raise ValueError(
            f"explicit host needs {host_order} vertices; increase --host-limit"
        )
    if edge_count > edge_limit:
        raise ValueError(
            f"explicit host needs {edge_count} edges; increase --host-edge-limit"
        )

    bags = []
    offset = 0
    for weight in weights:
        bags.append(list(range(offset, offset + weight)))
        offset += weight
    adjacency = [[] for _ in range(host_order)]
    edges = []

    def join(u, v):
        edges.append([min(u, v), max(u, v)])
        adjacency[u].append(v)
        adjacency[v].append(u)

    if mode == "unrestricted":
        for bag in bags:
            for u, v in combinations(bag, 2):
                join(u, v)
    for u, v in model_edges:
        for x in bags[u]:
            for y in bags[v]:
                join(x, y)

    extra_vertex = None
    if correction:
        extra_vertex = base_order
        chosen = sorted([0] + adjacency[0])[:degree]
        if len(chosen) != degree:
            raise ValueError("internal error: padding neighborhood is too small")
        for v in chosen:
            join(extra_vertex, v)

    host_terminals = [bags[v][0] for v in terminals]
    check_terminal_distances(adjacency, host_terminals, matrix, "explicit host")
    attained_degree = min(map(len, adjacency))
    if attained_degree != degree:
        raise ValueError(
            f"internal error: host has minimum degree {attained_degree}, "
            f"expected exact degree {degree}"
        )
    if mode == "bipartite":
        colors, _, order = bfs(adjacency, 0)
        if len(order) != host_order or any(
            colors[u] % 2 == colors[v] % 2 for u, v in edges
        ):
            raise ValueError("internal error: host is not bipartite")

    return {
        "vertex_count": host_order,
        "edge_count": len(edges),
        "edges": sorted(edges),
        "bags": bags,
        "terminal_vertices": host_terminals,
        "extra_vertex_for_exact_degree": extra_vertex,
        "minimum_degree": attained_degree,
        "terminal_distances_verified": True,
        "bipartite_verified": True if mode == "bipartite" else None,
    }


def solve(data, degree=None, mode=None, include_host=False,
          expansion_limit=200_000, host_limit=10_000, host_edge_limit=1_000_000):
    matrix, degree, mode, labels = parse_problem(data, degree, mode)
    tree, terminals = additive_half_tree(matrix)
    adjacency, edges, model_terminals, order, target, half_order = build_model(
        tree, terminals, expansion_limit
    )
    check_terminal_distances(adjacency, model_terminals, matrix, "block model")
    model_degree = min(map(len, adjacency))
    model_is_tree = len(edges) == len(adjacency) - 1
    result = {
        "mode": mode,
        "d": degree,
        "terminal_labels": labels,
        "feasible": True,
        "model": {
            "vertex_count": len(adjacency),
            "edge_count": len(edges),
            "edges": [list(edge) for edge in edges],
            "terminal_vertices": model_terminals,
            "minimum_degree": model_degree,
            "is_tree": model_is_tree,
            "half_unit_tree_vertex_count": half_order,
            "terminal_distances_verified": True,
        },
    }
    if mode == "bipartite" and not model_is_tree:
        witness = odd_triple(matrix)
        if witness is None:
            raise ValueError("internal error: missing odd-perimeter witness")
        result.update({
            "feasible": False,
            "reason": "an odd-perimeter terminal triple excludes bipartite realizations",
            "odd_perimeter_witness": witness,
            "minimum_order_at_least": None,
            "minimum_order_exact": None,
        })
        return result

    demands, extra, weights, bag_degrees = optimal_weights(
        adjacency, degree, mode, order, target
    )
    correction = int(mode == "unrestricted" and degree < model_degree)
    minimum_at_least = sum(weights)
    result.update({
        "neighborhood_system": "closed" if mode == "unrestricted" else "open",
        "degree_deficits": demands,
        "optimal_added_bag_weights": extra,
        "optimal_positive_bag_weights": weights,
        "optimal_cover_cost": sum(extra),
        "minimum_order_at_least": minimum_at_least,
        "exact_degree_correction": correction,
        "minimum_order_exact": minimum_at_least + correction,
        "bag_blowup_minimum_degree": min(bag_degrees),
        "bag_weights_attain": "minimum_order_at_least",
        "exact_minimum_construction": (
            "optimal_blowup_plus_one_degree_d_vertex"
            if correction else "optimal_blowup"
        ),
        "all_orders_at_or_above_exact_minimum_are_realizable": True,
        "verification": {
            "reconstructed_half_tree_terminal_distances": True,
            "model_terminal_distances": True,
            "bag_degree_constraints": True,
        },
    })
    if include_host:
        result["host"] = explicit_host(
            adjacency, edges, model_terminals, weights, degree, mode,
            correction, matrix, host_limit, host_edge_limit
        )
    return result


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("input", nargs="?", default="-",
                        help="JSON input file, or - for standard input")
    parser.add_argument("-d", "--degree", type=int,
                        help="minimum degree d (overrides JSON d)")
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument("--bipartite", dest="mode", action="store_const",
                       const="bipartite")
    modes.add_argument("--unrestricted", dest="mode", action="store_const",
                       const="unrestricted")
    parser.add_argument("--host", action="store_true",
                        help="emit and verify an explicit exact-minimum host")
    parser.add_argument("-o", "--output", help="write JSON to this file instead of stdout")
    parser.add_argument("--expansion-limit", type=int, default=200_000,
                        help="maximum expanded half-unit tree vertices (default 200000)")
    parser.add_argument("--host-limit", type=int, default=10_000,
                        help="maximum explicit host vertices (default 10000)")
    parser.add_argument("--host-edge-limit", type=int, default=1_000_000,
                        help="maximum explicit host edges (default 1000000)")
    args = parser.parse_args(argv)
    try:
        for key in ("expansion_limit", "host_limit", "host_edge_limit"):
            require_int(getattr(args, key), key.replace("_", "-"), 1)
        text = sys.stdin.read() if args.input == "-" else Path(args.input).read_text()
        data = json.loads(text)
        result = solve(data, args.degree, args.mode, args.host,
                       args.expansion_limit, args.host_limit, args.host_edge_limit)
        rendered = json.dumps(result, indent=2, ensure_ascii=False) + "\n"
        if args.output:
            Path(args.output).write_text(rendered, encoding="utf-8")
        else:
            sys.stdout.write(rendered)
        return 0
    except (ValueError, OSError, RecursionError) as exc:
        sys.stderr.write(json.dumps({"error": str(exc)}, ensure_ascii=False) + "\n")
        return 2


if __name__ == "__main__":
    raise SystemExit(main())

