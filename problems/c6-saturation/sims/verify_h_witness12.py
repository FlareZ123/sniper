#!/usr/bin/env python3
"""Direct six-vertex-permutation verification of the source graph H."""
from itertools import combinations, permutations

# Labels: (a0,b0,c0,x1,x2,y1,y2,y3,y4) = (0,...,8).
edges = {
    (0, 1), (1, 2), (2, 4), (0, 3), (3, 4), (3, 5),
    (3, 6), (5, 6), (6, 7), (4, 7), (6, 8), (4, 8),
}
edges = {tuple(sorted(e)) for e in edges}
endpoints = set()
cycle_witnesses = 0
for path in permutations(range(9), 6):
    if all(tuple(sorted((u, v))) in edges
           for u, v in zip(path, path[1:])):
        pair = tuple(sorted((path[0], path[-1])))
        if path[0] < path[-1]:
            endpoints.add(pair)
        if pair in edges:
            cycle_witnesses += 1

missing = set(combinations(range(9), 2)) - edges
print("edges", len(edges))
print("five-path endpoint pairs", len(endpoints))
print("missing pairs", len(missing))
print("uncovered missing pairs", sorted(missing - endpoints))
print("adjacent endpoint pairs", sorted(endpoints & edges))
print("ordered 6-cycle witnesses", cycle_witnesses)
assert len(edges) == 12
assert endpoints == missing
assert not endpoints & edges
assert cycle_witnesses == 0
