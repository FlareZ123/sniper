#!/usr/bin/env python3
"""Shared deterministic C17 presentation decoder for W6 reproduction.

The order of graph rows and DFS presentations is inherited verbatim from
w6_type_reduction_agent95.py. This is input wiring, not a new census claim.
"""
from pathlib import Path

def decode_forward(line):
    z = [int(x) - 1 for x in line.split(",")]
    n = 2 * len(z) // 3
    adj = [set() for _ in range(n)]
    k = 0
    for v in range(n):
        for _ in range(3 - len(adj[v])):
            w = z[k]
            k += 1
            assert v < w < n and w not in adj[v]
            adj[v].add(w)
            adj[w].add(v)
    assert k == len(z) and all(len(a) == 3 for a in adj)
    return [tuple(sorted(a)) for a in adj]


def presentations(adj):
    n2 = len(adj)
    n = n2 // 2
    full = (1 << n2) - 1
    nb = [sum(1 << j for j in a) for a in adj]

    def dfs(path, mask):
        k = len(path)
        u = path[-1]
        if k == n:
            if path[1] > path[-1]:
                return
            rem = full ^ mask
            if any((nb[v] & rem).bit_count() != 2
                   for v in range(n2) if rem >> v & 1):
                return
            start = (rem & -rem).bit_length() - 1
            q = [start]
            previous = -1
            while True:
                w = next(v for v in adj[q[-1]]
                         if v != previous and rem >> v & 1)
                if w == start:
                    break
                previous = q[-1]
                q.append(w)
            if len(q) == n:
                yield tuple(path), tuple(q)
            return
        for v in adj[u]:
            if mask >> v & 1:
                continue
            hit = nb[v] & mask
            if hit != ((1 << u) | (1 if k == n - 1 else 0)):
                continue
            yield from dfs(path + [v], mask | (1 << v))

    yield from dfs([0], 1)


def relabel(adj, red, blue):
    positions = {v: i for i, v in enumerate(red)}
    order = tuple(next(positions[w] for w in adj[v] if w in positions)
                  for v in blue)
    assert set(order) == set(range(len(red)))
    return order


def load_presentations(source=None):
    """Return two fixed presentations per tracked snark, in source order."""
    source = Path(source) if source is not None else Path(__file__).with_name("snark34-agent99.txt")
    rows = []
    for line in source.read_text().splitlines():
        if not line.strip():
            continue
        adj = decode_forward(line)
        found = list(presentations(adj))
        assert len(found) == 2, (source, len(found))
        for red, blue in found:
            rows.append(relabel(adj, red, blue))
    assert len(rows) == 24, (source, len(rows))
    return rows
