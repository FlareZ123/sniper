#!/usr/bin/env python3
"""Construct an exact minimum-edge Cheeger--Pareto equality graph for h<=1.

Usage: python -S construct-active-star-agent27.py S M [--compact] [--output FILE]
The output contains a literal simple edge list and a vertex-aligned spike
vector. Expansion and feasibility use the cited analytic all-cut theorem;
the checks here validate constructor invariants, not every vertex subset.
Only Python's standard library is required.
"""

import argparse
from collections import Counter, deque
from fractions import Fraction
from itertools import combinations
import json
from math import gcd
from pathlib import Path
import sys


SOURCE_COMMIT = "48d96f10d112cc98a08319c306c58304f227c131"
PROBLEM_PATH = "problems/cheeger-pareto-polytope"
THEOREM_PATH = PROBLEM_PATH + "/im-results/fixed-incidence-sparsity-agent27.md"
CORE_CHECKER_PATH = PROBLEM_PATH + "/sims/check-continuous-core-agent27.py"
PAIRS = tuple(combinations(range(1, 5), 2))


def rational(value):
    return {"numerator": value.numerator, "denominator": value.denominator}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def construct(s, m):
    """Return deterministic JSON-ready graph data, after invariant checks."""
    require(isinstance(s, int) and not isinstance(s, bool), "s must be an integer")
    require(isinstance(m, int) and not isinstance(m, bool), "m must be an integer")
    require(s >= 1, "s must be positive")
    require(1 <= m <= 2 * s, "the construction requires 1 <= m <= 2s")
    g = gcd(m, 2 * s)
    k, r = 2 * s // g, m // g
    labels, cells, roots, q_components = [], {}, {}, []

    def add_cell(name, count):
        start = len(labels)
        vertices = list(range(start, start + count))
        labels.extend(f"{name}.{j}" for j in range(count))
        cells[name] = vertices
        return vertices

    for i in range(1, 5):
        name = f"P{i}"
        roots[name] = add_cell(name, 4 * s)[0]
    for i, j in PAIRS:
        name = f"Q{i}{j}"
        vertices = add_cell(name, 2 * s)
        for component in range(g):
            block = vertices[component * k:(component + 1) * k]
            for offset, vertex in enumerate(block):
                labels[vertex] = f"{name}.c{component}.v{offset}"
            q_components.append({
                "cell": name,
                "component": component,
                "vertices": block,
                "center": block[0],
                "active_vertices": block[:r],
            })
    roots["H"] = add_cell("H", 2 * s)[0]

    edges = []

    def add_edge(a, b):
        edges.append([min(a, b), max(a, b)])

    for name in ["P1", "P2", "P3", "P4", "H"]:
        for vertex in cells[name][1:]:
            add_edge(roots[name], vertex)
    for component in q_components:
        center = component["center"]
        for vertex in component["vertices"][1:]:
            add_edge(center, vertex)
        i, j = (int(digit) for digit in component["cell"][1:])
        for vertex in component["active_vertices"]:
            for root in (roots[f"P{i}"], roots[f"P{j}"], roots["H"]):
                add_edge(root, vertex)
    edges.sort()
    spike = [0] * len(labels)
    spike[roots["H"]] = 6 * m
    h = Fraction(m, 2 * s)
    graph = {
        "schema": "cheeger-pareto-active-star-v1",
        "parameters": {"s": s, "m": m, "gcd": g, "k": k, "r": r},
        "expected": {
            "vertex_count": 30 * s,
            "edge_count": 30 * s + 18 * m - 6 * g - 5,
            "cheeger_constant": rational(h),
            "mass": 6 * m,
            "pareto_ratio": rational(Fraction(4, 5)),
            "intercell_edges": 18 * m,
            "internal_components": 6 * g + 5,
            "cycle_rank": 18 * m - 6 * g - 4,
        },
        "vertex_labels": labels,
        "cells": cells,
        "root_vertices": roots,
        "q_components": q_components,
        "edges": edges,
        "spike_vector": spike,
        "analytic_certification": {
            "repository": "FlareZ123/sniper",
            "commit": SOURCE_COMMIT,
            "theorem_path": THEOREM_PATH,
            "finite_core_checker_path": CORE_CHECKER_PATH,
            "h_and_feasibility_basis": "analytic all-cut theorem for 1 <= m <= 2s",
            "minimality_basis": "universal quotient and connected-cell/gcd lower bound",
            "exhaustive_cut_search_performed": False,
            "invariant_scope": "The checks below validate the constructed graph; they do not enumerate all cuts.",
        },
    }
    graph["invariant_checks"] = validate(graph)
    return graph


def validate(graph):
    """Check literal-graph invariants independently of their construction loops."""
    s, m = graph["parameters"]["s"], graph["parameters"]["m"]
    g, k, r = gcd(m, 2 * s), 2 * s // gcd(m, 2 * s), m // gcd(m, 2 * s)
    labels, cells = graph["vertex_labels"], graph["cells"]
    roots, edges, spike = graph["root_vertices"], graph["edges"], graph["spike_vector"]
    n = len(labels)
    require(n == 30 * s, "wrong vertex count")
    require(len(set(labels)) == n, "duplicate vertex label")
    require(len(spike) == n, "spike vector has wrong dimension")
    require(spike[roots["H"]] == 6 * m and sum(spike) == 6 * m,
            "wrong hub spike")
    require(all(value == 0 for vertex, value in enumerate(spike) if vertex != roots["H"]),
            "mass outside the hub root")
    vertex_cell = {}
    for name, vertices in cells.items():
        expected_size = 4 * s if name.startswith("P") else 2 * s
        require(len(vertices) == expected_size, f"wrong cell size: {name}")
        for vertex in vertices:
            require(vertex not in vertex_cell, "overlapping cells")
            vertex_cell[vertex] = name
    require(set(vertex_cell) == set(range(n)), "cells do not partition the vertices")

    adjacency = [set() for _ in range(n)]
    measured_links = Counter()
    unique_edges = set()
    internal_edge_count = 0
    for a, b in edges:
        require(0 <= a < b < n, "edge is not a canonical simple edge")
        require((a, b) not in unique_edges, "duplicate edge")
        unique_edges.add((a, b))
        adjacency[a].add(b)
        adjacency[b].add(a)
        if vertex_cell[a] == vertex_cell[b]:
            internal_edge_count += 1
        else:
            measured_links[tuple(sorted((vertex_cell[a], vertex_cell[b])))] += 1
    expected_links = {}
    for i, j in PAIRS:
        q = f"Q{i}{j}"
        for endpoint in (f"P{i}", f"P{j}", "H"):
            expected_links[tuple(sorted((endpoint, q)))] = m
    require(dict(measured_links) == expected_links, "incorrect intercell support or multiplicity")
    require(len(edges) == 30 * s + 18 * m - 6 * g - 5, "wrong total edge count")
    require(internal_edge_count == n - 6 * g - 5, "wrong internal forest count")

    def reached(start, allowed):
        seen, queue = {start}, deque([start])
        while queue:
            vertex = queue.popleft()
            for neighbor in adjacency[vertex]:
                if neighbor in allowed and neighbor not in seen:
                    seen.add(neighbor)
                    queue.append(neighbor)
        return seen

    require(len(reached(0, set(range(n)))) == n, "graph is disconnected")
    component_counts = {}
    for name, vertices in cells.items():
        allowed, remaining = set(vertices), set(vertices)
        components = []
        while remaining:
            component = reached(min(remaining), allowed)
            components.append(component)
            remaining.difference_update(component)
        component_counts[name] = len(components)
        expected_components = g if name.startswith("Q") else 1
        require(len(components) == expected_components, f"wrong component count: {name}")
        if name.startswith("Q"):
            require(all(len(component) == k for component in components), "wrong Q component size")
        for component in components:
            internal_twice = sum(len(adjacency[v] & component) for v in component)
            require(internal_twice == 2 * (len(component) - 1), "internal component is not a tree")
    require(len(graph["q_components"]) == 6 * g, "wrong Q metadata count")
    for component in graph["q_components"]:
        vertices, active = set(component["vertices"]), set(component["active_vertices"])
        require(len(vertices) == k and len(active) == r, "wrong active Q metadata")
        require(component["center"] in active and active <= vertices, "invalid active Q vertices")
        measured_active = {v for v in vertices if any(vertex_cell[u] != component["cell"] for u in adjacency[v])}
        require(measured_active == active, "active vertices disagree with literal edges")
        for vertex in active:
            require(sum(vertex_cell[u] != component["cell"] for u in adjacency[vertex]) == 3,
                    "wrong active-vertex external degree")

    tight_stars, cover = [], set()
    for i in range(1, 5):
        star_cells = [f"P{i}", "H"] + [f"Q{a}{b}" for a, b in PAIRS if i in (a, b)]
        star = {vertex for name in star_cells for vertex in cells[name]}
        cut = sum((a in star) != (b in star) for a, b in edges)
        mass = sum(spike[vertex] for vertex in star)
        require(len(star) == 12 * s and cut == 6 * m and mass == 6 * m,
                f"incorrect tight-star invariant S{i}")
        cover.update(star)
        tight_stars.append({"name": f"S{i}", "cells": star_cells,
                            "size": len(star), "cut": cut, "mass": mass})
    require(len(cover) == n, "tight stars do not cover the graph")
    return {
        "status": "PASS",
        "simple": True,
        "connected": True,
        "vertex_count": n,
        "edge_count": len(edges),
        "intercell_links": [{"cells": list(link), "edge_count": count}
                            for link, count in sorted(measured_links.items())],
        "internal_edge_count": internal_edge_count,
        "induced_cell_component_counts": component_counts,
        "tight_stars": tight_stars,
        "tight_stars_cover_all_vertices": True,
    }


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("s", type=int, help="positive scale; graph order is 30s")
    parser.add_argument("m", type=int, help="incidence count, 1 <= m <= 2s")
    parser.add_argument("--compact", action="store_true", help="emit compact JSON")
    parser.add_argument("--output", type=Path, help="write JSON here instead of stdout")
    args = parser.parse_args(argv)
    try:
        graph = construct(args.s, args.m)
    except ValueError as error:
        parser.error(str(error))
    text = json.dumps(graph, indent=None if args.compact else 2,
                      separators=(",", ":") if args.compact else None) + "\n"
    if args.output is None:
        sys.stdout.write(text)
    else:
        args.output.write_text(text, encoding="utf-8")


if __name__ == "__main__":
    main()
