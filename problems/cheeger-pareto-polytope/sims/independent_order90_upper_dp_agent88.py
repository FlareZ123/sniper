#!/usr/bin/env python3
"""Independent exact DP replay of the order-90, 281-edge witness."""
from collections import Counter
from hashlib import sha256
from itertools import combinations
from math import inf
import json

PAIRS = tuple(combinations(range(4), 2))
P = [list(range(12*i, 12*i+12)) for i in range(4)]
Q = {ij: list(range(48+6*t, 54+6*t)) for t, ij in enumerate(PAIRS)}
H = list(range(84, 90))
edges = set()

def add(u, v):
    edges.add(tuple(sorted((u, v))))

for cell in P:
    for root in cell[:2]:
        for leaf in cell[2:]:
            add(root, leaf)
for (i, j), cell in Q.items():
    for t in (1, 2, 3, 4, 5):
        add(cell[0], cell[t])
    for plus, minus in (P[i][:2], P[j][:2], H[:2]):
        for t in (1, 2, 3, 4, 5):
            add(cell[t], plus)
        for t in (0, 1, 3, 5):
            add(cell[t], minus)
add(H[0], H[1])
for root in H[:2]:
    for leaf in H[2:]:
        add(root, leaf)

roots = [v for cell in P for v in cell[:2]] + H[:2]
assert len(edges) == 281
cells = {**{f"P{i}": set(c) for i, c in enumerate(P)},
         **{f"Q{i}{j}": set(c) for (i, j), c in Q.items()}, "H": set(H)}
owner = {v: name for name, vs in cells.items() for v in vs}
assert len(owner) == 90 and set(owner) == set(range(90))
internal, links = Counter(), Counter()
for u, v in edges:
    if owner[u] == owner[v]:
        internal[owner[u]] += 1
    else:
        links[tuple(sorted((owner[u], owner[v])))] += 1
assert all(internal[f"P{i}"] == 20 for i in range(4))
assert all(internal[f"Q{i}{j}"] == 5 for i, j in Q)
assert internal["H"] == 9
assert len(links) == 18 and set(links.values()) == {9}

adj = [set() for _ in range(90)]
for u, v in edges:
    adj[u].add(v)
    adj[v].add(u)
remaining = set(range(90)) - set(roots)
components = []
while remaining:
    start = min(remaining)
    component, todo = {start}, [start]
    while todo:
        u = todo.pop()
        for v in (adj[u] & remaining) - component:
            component.add(v)
            todo.append(v)
    remaining -= component
    components.append(sorted(component))
assert Counter(map(len, components)) == {1: 44, 6: 6}

root_set = set(roots)
root_edges = [e for e in edges if e[0] in root_set and e[1] in root_set]
component_edges = []
for component in components:
    cs = set(component)
    incident = [e for e in edges if e[0] in cs or e[1] in cs]
    assert all((u in cs or u in root_set) and (v in cs or v in root_set)
               for u, v in incident)
    component_edges.append((component, incident))

mass = [0]*90
mass[84], mass[85] = 30, 24
min_by_size = [inf]*91
min_expansion_slack = min_mass_slack = inf
hub_minima = [inf]*4
checked = 0
stream = sha256()

for root_mask in range(1 << len(roots)):
    selected_roots = {v for i, v in enumerate(roots) if (root_mask >> i) & 1}
    root_count = len(selected_roots)
    root_mass = sum(mass[v] for v in selected_roots)
    root_cut = sum((u in selected_roots) != (v in selected_roots) for u, v in root_edges)
    dp = [inf]*91
    dp[root_count] = root_cut
    processed = root_count
    for component, incident in component_edges:
        size = len(component)
        local = [inf]*(size+1)
        for subset_mask in range(1 << size):
            chosen = {component[i] for i in range(size) if (subset_mask >> i) & 1}
            boundary = sum((u in (selected_roots | chosen)) !=
                           (v in (selected_roots | chosen)) for u, v in incident)
            local[len(chosen)] = min(local[len(chosen)], boundary)
        updated = [inf]*91
        for old_size in range(root_count, processed+1):
            if dp[old_size] == inf:
                continue
            for added_size, local_cut in enumerate(local):
                updated[old_size+added_size] = min(
                    updated[old_size+added_size], dp[old_size]+local_cut)
        dp = updated
        processed += size
    assert processed == root_count+80
    hub_mask = int(84 in selected_roots) + 2*int(85 in selected_roots)
    for size, boundary in enumerate(dp):
        if boundary == inf:
            continue
        min_by_size[size] = min(min_by_size[size], boundary)
        stream.update(f"{root_mask},{size},{boundary}\n".encode())
        if size > 45:
            continue
        checked += 1
        assert 2*boundary >= 3*size, (root_mask, size, boundary)
        assert boundary >= root_mass, (root_mask, size, boundary, root_mass)
        min_expansion_slack = min(min_expansion_slack, 2*boundary-3*size)
        min_mass_slack = min(min_mass_slack, boundary-root_mass)
        hub_minima[hub_mask] = min(hub_minima[hub_mask], boundary)

assert min_by_size == min_by_size[::-1]
assert min_expansion_slack == min_mass_slack == 0
cover = set()
for i in range(4):
    star = set(P[i]) | set(H)
    for (a, b), cell in Q.items():
        if i in (a, b):
            star.update(cell)
    cut = sum((u in star) != (v in star) for u, v in edges)
    load = sum(mass[v] for v in star)
    assert len(star) == 36 and cut == load == 54
    cover.update(star)
assert cover == set(range(90))

edge_digest = sha256((json.dumps(sorted(edges), sort_keys=True,
                                  separators=(",", ":"))+"\n").encode()).hexdigest()
print({
    "status": "PASS", "root_masks": 1024,
    "residual_components": dict(sorted(Counter(map(len, components)).items())),
    "admissible_states": checked,
    "minimum_expansion_slack": min_expansion_slack,
    "minimum_mass_slack": min_mass_slack,
    "hub_root_minimum_cuts": hub_minima,
    "tight_covering_stars": 4,
    "minimum_boundary_by_size_0_to_45": min_by_size[:46],
    "edge_list_sha256": edge_digest,
    "dp_stream_sha256": stream.hexdigest(),
})
