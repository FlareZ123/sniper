#!/usr/bin/env python3
"""Literal exact root/component cut certificates for order-60 dense witnesses.

Cases m=5 and m=7; h=m/4. The root-conditioned cardinality dynamic program
uses integer arithmetic and covers every subset. No third-party libraries.
"""
import argparse
from collections import Counter, deque
from hashlib import sha256
from itertools import combinations
import json
from pathlib import Path

PAIRS = tuple(combinations(range(4), 2))


def canonical_bytes(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":")) + "\n").encode()


def construct(m=5):
    assert m in (5, 7)
    p = [list(range(8*i, 8*i+8)) for i in range(4)]
    q = {ij: list(range(32+4*t, 36+4*t)) for t, ij in enumerate(PAIRS)}
    h = list(range(56, 60))
    edges = []
    for cell in p:
        edges.extend((a, b) for a in cell[:2] for b in cell[2:])
        if m == 7:
            edges.extend(((cell[0], cell[1]), (cell[2], cell[3]), (cell[2], cell[4])))
    for ij, cell in q.items():
        if m == 5:
            edges.extend(zip(cell[:-1], cell[1:]))
        else:
            edges.extend((cell[0], vertex) for vertex in cell[1:])
        if m == 5:
            for plus, minus in (p[ij[0]][:2], p[ij[1]][:2], h[:2]):
                edges.extend((cell[t], plus) for t in (0, 1, 3))
                edges.extend((cell[t], minus) for t in (0, 2))
        else:
            for pc in (p[ij[0]], p[ij[1]]):
                edges.extend((vertex, root) for vertex in cell[1:] for root in pc[:2])
                edges.append((cell[0], pc[2]))
            edges.extend((vertex, h[0]) for vertex in cell)
            edges.extend((vertex, h[1]) for vertex in cell[1:])
    edges.extend((a, b) for a, b in combinations(h, 2)
                 if m == 7 or (a, b) != (h[2], h[3]))
    edges = sorted(tuple(sorted(edge)) for edge in edges)
    cells = {f"P{i}": cell for i, cell in enumerate(p)}
    cells.update({f"Q{i}{j}": cell for (i, j), cell in q.items()})
    cells["H"] = h
    mass = [0]*60
    mass[56], mass[57] = (18, 12) if m == 5 else (24, 18)
    return {"m": m, "edges": edges, "cells": cells,
            "roots": [v for cell in p for v in cell[:2 if m == 5 else 3]] + h[:2],
            "mass_vector": mass}


def cut(edges, selected):
    return sum((u in selected) != (v in selected) for u, v in edges)


def verify(graph):
    n, m = 60, graph["m"]
    edges = [tuple(edge) for edge in graph["edges"]]
    roots, mass = graph["roots"], graph["mass_vector"]
    root_set = set(roots)
    assert len(roots) == len(root_set) == (10 if m == 5 else 14)
    assert len(edges) == len(set(edges)) == (161 if m == 5 else 210)
    assert all(0 <= u < v < n for u, v in edges)
    assert sum(mass) == 6*m
    assert all(value == 0 for vertex, value in enumerate(mass) if vertex not in root_set)
    cell_of = {}
    for name, vertices in graph["cells"].items():
        assert len(vertices) == (8 if name.startswith("P") else 4)
        for vertex in vertices:
            assert vertex not in cell_of
            cell_of[vertex] = name
    assert set(cell_of) == set(range(n))
    links, internal = Counter(), Counter()
    for u, v in edges:
        cu, cv = cell_of[u], cell_of[v]
        if cu == cv: internal[cu] += 1
        else: links[tuple(sorted((cu, cv)))] += 1
    expected_links = {}
    for i, j in PAIRS:
        for neighbor in (f"P{i}", f"P{j}", "H"):
            expected_links[tuple(sorted((f"Q{i}{j}", neighbor)))] = m
    assert dict(links) == expected_links
    assert all(internal[f"P{i}"] == (12 if m == 5 else 15) for i in range(4))
    assert all(internal[f"Q{i}{j}"] == 3 for i, j in PAIRS)
    assert internal["H"] == (5 if m == 5 else 6)
    adjacency = [set() for _ in range(n)]
    for u, v in edges:
        adjacency[u].add(v)
        adjacency[v].add(u)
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
    component_sizes = dict(sorted(Counter(map(len, components)).items()))
    assert component_sizes == ({1: 26, 4: 6} if m == 5 else {1: 20, 2: 1, 4: 6})
    root_edges = [(u, v) for u, v in edges if u in root_set and v in root_set]
    component_data = []
    for component in components:
        cs = set(component)
        ce = [(u, v) for u, v in edges if u in cs or v in cs]
        assert all((u in cs or u in root_set) and (v in cs or v in root_set) for u, v in ce)
        component_data.append((component, ce))
    inf = 10**9
    minimum = [inf]*61
    expansion_slack = inf
    mass_slack = inf
    min_hub_cut = [inf]*4
    digest = sha256()
    entries = 0
    for root_mask in range(1 << len(roots)):
        rs = {v for i, v in enumerate(roots) if (root_mask >> i) & 1}
        root_count, root_mass = len(rs), sum(mass[v] for v in rs)
        dp = [inf]*61
        dp[root_count] = cut(root_edges, rs)
        processed = root_count
        for component, ce in component_data:
            local = [inf]*(len(component)+1)
            for mask in range(1 << len(component)):
                chosen = {v for i, v in enumerate(component) if (mask >> i) & 1}
                local[len(chosen)] = min(local[len(chosen)], cut(ce, rs | chosen))
            new = [inf]*61
            for total in range(root_count, processed+1):
                if dp[total] != inf:
                    for added, boundary in enumerate(local):
                        new[total+added] = min(new[total+added], dp[total]+boundary)
            dp = new
            processed += len(component)
        assert processed == root_count+n-len(roots)
        hub_mask = int(56 in rs)+2*int(57 in rs)
        for size, boundary in enumerate(dp):
            if boundary == inf:
                continue
            minimum[size] = min(minimum[size], boundary)
            digest.update(f"{root_mask},{size},{boundary}\n".encode())
            if size > 30:
                continue
            entries += 1
            min_hub_cut[hub_mask] = min(min_hub_cut[hub_mask], boundary)
            mass_slack = min(mass_slack, boundary-root_mass)
            if size:
                expansion_slack = min(expansion_slack, 4*boundary-m*size)
    assert minimum == minimum[::-1]
    assert expansion_slack == 0, (m, expansion_slack)
    assert mass_slack == 0, (m, mass_slack)
    tight = []
    cover = set()
    for i in range(4):
        selected = set(graph["cells"][f"P{i}"]) | set(graph["cells"]["H"])
        for a, b in PAIRS:
            if i in (a, b): selected.update(graph["cells"][f"Q{a}{b}"])
        boundary, load = cut(edges, selected), sum(mass[v] for v in selected)
        assert len(selected) == 24 and boundary == load == 6*m
        cover.update(selected)
        tight.append({"index": i, "vertices": sorted(selected), "cut": boundary, "mass": load})
    assert len(cover) == 60
    return {"status": "PASS", "m": m, "edge_count": len(edges), "root_masks": 1 << len(roots),
            "component_sizes": component_sizes, "all_subsets_covered": 1 << 60,
            "admissible_root_size_states_checked": entries,
            "minimum_scaled_expansion_slack": expansion_slack, "minimum_mass_slack": mass_slack,
            "minimum_boundary_by_size": minimum, "minimum_cut_by_hub_root_mask": min_hub_cut,
            "edge_sha256": sha256(canonical_bytes(edges)).hexdigest(),
            "dp_stream_sha256": digest.hexdigest(), "tight_stars": tight}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--m", type=int, default=5, choices=(5, 7))
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    graph = construct(args.m)
    report = verify(graph)
    packet = {"schema": "cheeger-order60-dense-additional-agent27-v1", "graph": graph, "verification": report}
    if args.output: args.output.write_bytes(canonical_bytes(packet))
    print(json.dumps(report, sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
