#!/usr/bin/env python3
"""Reproducibly construct and verify a simple 14-regular crossing-4-cut graph."""
from collections import deque

N_BLOCKS = 4
BLOCK_SIZE = 15
N = N_BLOCKS * BLOCK_SIZE
adj = [set() for _ in range(N)]


def add_edge(u, v):
    assert u != v and v not in adj[u]
    adj[u].add(v)
    adj[v].add(u)


# Four copies of K_15 with two disjoint internal edges deleted.
for b in range(N_BLOCKS):
    off = b * BLOCK_SIZE
    for u in range(BLOCK_SIZE):
        for v in range(u + 1, BLOCK_SIZE):
            if (u, v) not in {(0, 1), (2, 3)}:
                add_edge(off + u, off + v)

# Join the four blocks cyclically with two edges per side. Each of the
# four exposed degree-13 vertices in a block is used exactly once.
for b in range(N_BLOCKS):
    here = b * BLOCK_SIZE
    nxt = ((b + 1) % N_BLOCKS) * BLOCK_SIZE
    add_edge(here + 2, nxt + 0)
    add_edge(here + 3, nxt + 1)

assert all(len(row) == 14 for row in adj)
assert sum(map(len, adj)) // 2 == 420


def components_without_vertex(removed):
    start = next(v for v in range(N) if v != removed)
    seen = {start}
    q = deque([start])
    while q:
        u = q.popleft()
        for v in adj[u]:
            if v != removed and v not in seen:
                seen.add(v)
                q.append(v)
    return len(seen)


assert all(components_without_vertex(v) == N - 1 for v in range(N))


def stoer_wagner():
    """Global min-cut of a connected undirected unit-weight graph."""
    weights = [[0] * N for _ in range(N)]
    for u in range(N):
        for v in adj[u]:
            weights[u][v] = 1
    vertices = list(range(N))
    best = 10**9
    while len(vertices) > 1:
        used = set()
        connection = [0] * N
        previous = None
        for i in range(len(vertices)):
            selected = max((v for v in vertices if v not in used),
                           key=lambda v: connection[v])
            if i == len(vertices) - 1:
                best = min(best, connection[selected])
                assert previous is not None
                for v in vertices:
                    if v != selected and v != previous:
                        weights[previous][v] += weights[selected][v]
                        weights[v][previous] = weights[previous][v]
                vertices.remove(selected)
            else:
                used.add(selected)
                previous = selected
                for v in vertices:
                    if v not in used:
                        connection[v] += weights[selected][v]
    return best


edge_connectivity = stoer_wagner()
assert edge_connectivity == 4

blocks = [set(range(b * BLOCK_SIZE, (b + 1) * BLOCK_SIZE))
          for b in range(N_BLOCKS)]


def cut_size(S):
    return sum(1 for u in S for v in adj[u] if v not in S)


region_cuts = [cut_size(block) for block in blocks]
A = blocks[0] | blocks[1]
B = blocks[0] | blocks[3]
crossing_cuts = (cut_size(A), cut_size(B))
quadrants = (A & B, A - B, B - A, set(range(N)) - (A | B))
assert region_cuts == [4, 4, 4, 4]
assert crossing_cuts == (4, 4)
assert all(quadrants)

print({
    "vertices": N,
    "edges": sum(map(len, adj)) // 2,
    "degree_range": (min(map(len, adj)), max(map(len, adj))),
    "edge_connectivity": edge_connectivity,
    "vertex_connected_after_each_deletion": True,
    "region_cut_sizes": region_cuts,
    "crossing_cut_sizes": crossing_cuts,
    "quadrant_sizes": tuple(map(len, quadrants)),
})
