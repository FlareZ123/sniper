#!/usr/bin/env python3
"""Exact all-subset certificate for the 281-edge (n=90,h=3/2) equality graph.

Only Python's standard library is used.  The 10 named roots are enumerated;
every component outside the roots has order one or six.  An exact integer
cardinality dynamic program therefore covers every one of the 2**90 cuts.
No numerical optimizer, omitted search range, or probabilistic step is used.
Run with --output PATH to preserve the literal graph and complete report.
"""
from __future__ import annotations

import argparse
from collections import Counter, deque
from hashlib import sha256
from itertools import combinations
import json
from pathlib import Path
import time

PAIRS = tuple(combinations(range(4), 2))


def canonical_bytes(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":")) + "\n").encode()


def construct():
    p = [list(range(12*i, 12*i+12)) for i in range(4)]
    q = {ij: list(range(48+6*t, 54+6*t)) for t, ij in enumerate(PAIRS)}
    h = list(range(84, 90))
    edges = []
    for cell in p:
        edges.extend((root, leaf) for root in cell[:2] for leaf in cell[2:])
    for ij, cell in q.items():
        edges.extend((cell[0], vertex) for vertex in cell[1:])
        for plus, minus in (p[ij[0]][:2], p[ij[1]][:2], h[:2]):
            edges.extend((cell[t], plus) for t in (1, 2, 3, 4, 5))
            edges.extend((cell[t], minus) for t in (0, 1, 3, 5))
    edges.append((h[0], h[1]))
    edges.extend((root, leaf) for root in h[:2] for leaf in h[2:])
    edges = sorted(tuple(sorted(edge)) for edge in edges)
    labels = [f"P{i}.{j}" for i in range(4) for j in range(12)]
    labels += [f"Q{i}{j}.{k}" for i, j in PAIRS for k in range(6)]
    labels += [f"H.{k}" for k in range(6)]
    mass = [0]*90
    mass[h[0]], mass[h[1]] = 30, 24
    roots = [vertex for cell in p for vertex in cell[:2]] + h[:2]
    cells = {f"P{i}": cell for i, cell in enumerate(p)}
    cells.update({f"Q{i}{j}": cell for (i, j), cell in q.items()})
    cells["H"] = h
    return {"vertices": labels, "edges": edges, "cells": cells,
            "roots": roots, "mass_vector": mass,
            "parameters": {"n": 90, "m": 9, "h_numerator": 3,
                           "h_denominator": 2, "expected_edges": 281}}


def literal_cut(edges, selected):
    return sum((u in selected) != (v in selected) for u, v in edges)


def verify(graph):
    n = len(graph["vertices"])
    edges = [tuple(edge) for edge in graph["edges"]]
    roots = graph["roots"]
    mass = graph["mass_vector"]
    assert n == 90 and len(edges) == 281 and len(set(edges)) == 281
    assert all(0 <= u < v < n for u, v in edges)
    assert len(roots) == len(set(roots)) == 10
    assert sum(mass) == 54
    assert all(value == 0 for v, value in enumerate(mass) if v not in roots)
    adjacency = [set() for _ in range(n)]
    for u, v in edges:
        adjacency[u].add(v)
        adjacency[v].add(u)
    seen, queue = {0}, deque([0])
    while queue:
        u = queue.popleft()
        for v in adjacency[u] - seen:
            seen.add(v)
            queue.append(v)
    assert len(seen) == n
    cell_of = {}
    for name, vertices in graph["cells"].items():
        for vertex in vertices:
            assert vertex not in cell_of
            cell_of[vertex] = name
    assert set(cell_of) == set(range(n))
    links = Counter()
    internal = Counter()
    for u, v in edges:
        cu, cv = cell_of[u], cell_of[v]
        if cu == cv:
            internal[cu] += 1
        else:
            links[tuple(sorted((cu, cv)))] += 1
    expected_links = {}
    for i, j in PAIRS:
        for neighbor in (f"P{i}", f"P{j}", "H"):
            expected_links[tuple(sorted((f"Q{i}{j}", neighbor)))] = 9
    assert dict(links) == expected_links
    assert all(internal[f"P{i}"] == 20 for i in range(4))
    assert all(internal[f"Q{i}{j}"] == 5 for i, j in PAIRS)
    assert internal["H"] == 9

    # This decomposition is found from the literal graph, not assumed from
    # the constructor.  Distinct residual components have no joining edge.
    root_set = set(roots)
    remaining = set(range(n)) - root_set
    components = []
    while remaining:
        start = min(remaining)
        component, queue = {start}, deque([start])
        while queue:
            u = queue.popleft()
            for v in (adjacency[u] & remaining) - component:
                component.add(v)
                queue.append(v)
        remaining -= component
        components.append(sorted(component))
    assert Counter(map(len, components)) == {1: 44, 6: 6}
    root_edges = [(u, v) for u, v in edges if u in root_set and v in root_set]
    component_data = []
    for component in components:
        cs = set(component)
        component_edges = [(u, v) for u, v in edges if u in cs or v in cs]
        assert all((u in cs or u in root_set) and (v in cs or v in root_set)
                   for u, v in component_edges)
        component_data.append((component, component_edges))

    inf = 10**9
    min_by_size = [inf]*(n+1)
    min_mass_slack = inf
    min_scaled_expansion_slack = inf
    min_hub_cut = [inf]*4
    digest = sha256()
    checked_entries = 0
    for root_mask in range(1 << len(roots)):
        selected_roots = {v for i, v in enumerate(roots) if (root_mask >> i) & 1}
        root_count = len(selected_roots)
        root_mass = sum(mass[v] for v in selected_roots)
        dp = [inf]*(n+1)
        dp[root_count] = literal_cut(root_edges, selected_roots)
        processed = root_count
        for component, component_edges in component_data:
            size = len(component)
            local = [inf]*(size+1)
            for mask in range(1 << size):
                chosen = {v for i, v in enumerate(component) if (mask >> i) & 1}
                boundary = literal_cut(component_edges, selected_roots | chosen)
                local[len(chosen)] = min(local[len(chosen)], boundary)
            new = [inf]*(n+1)
            for total in range(root_count, processed+1):
                if dp[total] == inf:
                    continue
                for added, boundary in enumerate(local):
                    new[total+added] = min(new[total+added], dp[total]+boundary)
            dp = new
            processed += size
        assert processed == root_count + 80
        hub_mask = int(84 in selected_roots) + 2*int(85 in selected_roots)
        for size, boundary in enumerate(dp):
            if boundary == inf:
                continue
            min_by_size[size] = min(min_by_size[size], boundary)
            digest.update(f"{root_mask},{size},{boundary}\n".encode())
            if size > 45:
                continue
            checked_entries += 1
            min_hub_cut[hub_mask] = min(min_hub_cut[hub_mask], boundary)
            mass_slack = boundary-root_mass
            assert mass_slack >= 0, (root_mask, size, boundary, root_mass)
            min_mass_slack = min(min_mass_slack, mass_slack)
            if size > 0:
                slack = 2*boundary-3*size
                assert slack >= 0, (root_mask, size, boundary)
                min_scaled_expansion_slack = min(min_scaled_expansion_slack, slack)
    assert min_by_size == list(reversed(min_by_size))
    assert min_scaled_expansion_slack == min_mass_slack == 0

    tight_stars = []
    cover = set()
    for i in range(4):
        selected = set(graph["cells"][f"P{i}"]) | set(graph["cells"]["H"])
        for a, b in PAIRS:
            if i in (a, b):
                selected.update(graph["cells"][f"Q{a}{b}"])
        boundary = literal_cut(edges, selected)
        load = sum(mass[v] for v in selected)
        assert len(selected) == 36 and boundary == load == 54
        tight_stars.append({"index": i, "vertices": sorted(selected),
                            "size": 36, "cut": 54, "mass": 54})
        cover.update(selected)
    assert len(cover) == n
    return {
        "status": "PASS",
        "graph_edge_sha256": sha256(canonical_bytes(edges)).hexdigest(),
        "vertex_count": n, "edge_count": len(edges),
        "root_count": len(roots), "root_masks": 1 << len(roots),
        "residual_component_sizes": dict(sorted(Counter(map(len, components)).items())),
        "all_vertex_subsets_covered": 1 << n,
        "admissible_root_size_states_checked": checked_entries,
        "dp_stream_sha256": digest.hexdigest(),
        "minimum_boundary_by_size": min_by_size,
        "minimum_cut_by_hub_root_mask_on_sizes_at_most_45": min_hub_cut,
        "minimum_scaled_expansion_slack": min_scaled_expansion_slack,
        "minimum_mass_slack": min_mass_slack,
        "tight_stars": tight_stars,
        "scope": "Exact integer dynamic program for all cuts, plus tight covering stars. The analytic companion manuscript proves the lower bound 277; optimality of this 281-edge graph is not asserted."
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    started = time.monotonic()
    graph = construct()
    report = verify(graph)
    packet = {"schema": "cheeger-pareto-order90-h3over2-upper281-agent27-v1",
              "graph": graph, "verification": report}
    if args.output:
        args.output.write_bytes(canonical_bytes(packet))
    print(json.dumps({**report, "elapsed_seconds": round(time.monotonic()-started, 3)},
                     sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
