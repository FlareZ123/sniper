#!/usr/bin/env python3
"""Reproduce the single-added-edge obstruction in the 106-vertex width-six witness.

Run from the repository root:
  python3 problems/erdos-gyarfas-pathwidth-four/sims/reproduce_width6_single_edge_agent106.py

The construction is imported from build_106_cubic_candidates.py; the certified
pathwidth-six order is copied from exact-pathwidth-six-agent38.md.
"""
from itertools import combinations
from build_106_cubic_candidates import close_terminals, split

ORDER = [
    66,65,69,68,76,67,71,62,70,64,77,73,75,63,1,72,74,93,82,85,79,83,
    90,81,84,80,87,88,78,86,0,89,91,105,104,101,99,102,46,100,103,92,
    95,96,98,94,97,48,8,10,5,9,7,2,4,6,17,14,11,15,13,12,3,32,42,45,
    40,43,31,41,44,33,36,37,34,19,39,35,38,50,21,24,18,22,29,20,23,25,
    26,30,28,27,16,47,52,55,49,53,60,51,54,56,57,61,58,59
]
C32 = [
    0,8,5,7,4,6,2,17,23,20,22,18,21,19,1,34,36,33,37,35,38,31,40,42,
    32,3,15,14,11,13,12,10
]

def first_forgotten(g, order):
    pos = {v: i for i, v in enumerate(order)}
    last = {v: max(pos[u] for u in g[v]) for v in range(len(g))}
    return min(last, key=last.get)

def separation_width(g, order):
    pos = {v: i for i, v in enumerate(order)}
    width = 0
    for k in range(len(order)):
        width = max(width, sum(
            1 for v in order[:k + 1]
            if any(pos[u] > k for u in g[v])
        ))
    return width

def cycles(g, length, marked):
    """Enumerate each simple undirected cycle of the requested length once."""
    n = len(g)
    for start in range(n):
        path = [start]
        def visit(v):
            if len(path) == length:
                if start in g[v] and path[1] < path[-1]:
                    edges = [
                        frozenset((path[i], path[(i + 1) % length]))
                        for i in range(length)
                    ]
                    yield tuple(path), sum(e in marked for e in edges)
                return
            for w in sorted(g[v]):
                if w > start and w not in path:
                    path.append(w)
                    yield from visit(w)
                    path.pop()
        yield from visit(start)

def path_deleting_marked_edge(cycle, edge, start):
    """Return the unique path left after deleting edge, oriented from start."""
    n = len(cycle)
    i = next(i for i in range(n)
             if frozenset((cycle[i], cycle[(i + 1) % n])) == edge)
    a, b = cycle[i], cycle[(i + 1) % n]
    if start == a:
        return [a] + [cycle[(i - j) % n] for j in range(1, n)]
    if start == b:
        return [b] + [cycle[(i + 1 + j) % n] for j in range(1, n)]
    raise ValueError("start is not an endpoint of the marked edge")

def reduce_at(g, v):
    neighbors = sorted(g[v])
    old_edges = [(a, b) for a, b in combinations(neighbors, 2)
                 if b in g[a]]
    if len(old_edges) != 1:
        raise AssertionError((v, neighbors, old_edges))
    center = next(x for x in neighbors if x not in old_edges[0])
    h = [set(ns) for ns in g]
    h[v].clear()
    for x in neighbors:
        h[x].remove(v)
    marked = set()
    for x in neighbors:
        if x != center and x not in h[center]:
            h[center].add(x)
            h[x].add(center)
            marked.add(frozenset((center, x)))
    found = {}
    for length in (4, 8, 16):
        found[length] = list(cycles(h, length, marked))
    return neighbors, old_edges, center, marked, found

def main():
    core = close_terminals()
    degree_four = next(v for v, ns in enumerate(core) if len(ns) == 4)
    g = split(core, degree_four, sorted(core[degree_four])[:2])
    assert len(g) == 106 and all(len(ns) == 3 for ns in g)
    assert len(ORDER) == len(g) and len(set(ORDER)) == len(g)
    assert separation_width(g, ORDER) == 6
    assert all(frozenset((C32[i], C32[(i + 1) % 32])) in
               {frozenset((u, v)) for u in range(len(g)) for v in g[u]}
               for i in range(32))

    cases = [
        ("forward", ORDER, 68, {4: 1, 8: 0, 16: 0}),
        ("reverse", list(reversed(ORDER)), 59, {4: 1, 8: 1, 16: 0}),
    ]
    for name, order, expected_v, expected_counts in cases:
        v = first_forgotten(g, order)
        assert v == expected_v, (name, v, expected_v)
        neighbors, old_edges, center, marked, found = reduce_at(g, v)
        counts = {length: len(found[length]) for length in (4, 8, 16)}
        assert counts == expected_counts, (name, counts)
        print(f"{name}: v={v}, N(v)={neighbors}, N(v)-edges={old_edges}, "
              f"isolated center={center}")
        for length in (4, 8, 16):
            for cyc, used in found[length]:
                assert used == 1, (name, length, cyc, used)
                edge = next(e for e in marked
                            if any(frozenset((cyc[i], cyc[(i + 1) % length])) == e
                                   for i in range(length)))
                path = path_deleting_marked_edge(cyc, edge, center)
                print(f"  C{length}={cyc}; added edge={tuple(sorted(edge))}; "
                      f"old-graph path={path} (length {len(path)-1})")
    # In the reverse order, the two paths from 57 to 58 and 56 are disjoint
    # internally, but their natural closure through 59 has length 3+7+2=12.
    p3 = [57, 61, 47, 58]
    p7 = [57, 60, 49, 53, 51, 54, 48, 56]
    assert set(p3[1:-1]).isdisjoint(p7[1:-1])
    assert len(p3) - 1 == 3 and len(p7) - 1 == 7
    print("reverse mixed-path closure through 59 has length 12, not a power of 2")
    print("C32 witness:", C32)

if __name__ == "__main__":
    main()
