#!/usr/bin/env python3
"""Reproduce the low-shared-C local configuration omitted in Agent20 §1.

This is deliberately only a local C6-free witness, not a C6-saturated graph.
It shows that an isolated same-hue double {e,f} may coexist with the L
five-link e-B1-C1-C2-B2-f: the latter is length five, not the forbidden
four-edge e-f path. The shared low C has T3={e,f}.
"""
from collections import defaultdict

EDGES = [
    # Adjacent hubs and the pure four-ear.
    ("h0", "h1"), ("h0", "p"), ("p", "q"), ("q", "r"), ("r", "h1"),
    # Opposite-hue charged double D={a,b} and its two leaves.
    ("a", "h0"), ("b", "h1"), ("la", "a"), ("lb", "b"),
    ("D", "a"), ("D", "b"),
    # Low C0 shared by D and the singleton B x; x--y is BB.
    ("x", "a"), ("D", "C0"), ("C0", "x"), ("x", "y"),
    # Uncharged same-hue double y={e,f}, with e,f leafless.
    ("e", "h0"), ("f", "h0"), ("y", "e"), ("y", "f"),
    # Negative L three-link between the leafless labels e,f.
    ("B1", "e"), ("B1", "C1"), ("C1", "C2"), ("C2", "B2"), ("B2", "f"),
]

adj = defaultdict(set)
for u, v in EDGES:
    adj[u].add(v)
    adj[v].add(u)


def simple_paths_of_length(start, end, length):
    found = []

    def visit(path):
        u = path[-1]
        if len(path) - 1 == length:
            if u == end:
                found.append(tuple(path))
            return
        for v in adj[u]:
            if v not in path:
                visit(path + [v])

    visit([start])
    return found


def six_cycles():
    cycles = set()
    for start in sorted(adj):
        def visit(path):
            u = path[-1]
            if len(path) == 6:
                if start in adj[u] and path[1] < path[-1]:
                    cycles.add(tuple(path))
                return
            for v in adj[u]:
                if v == start or v in path or v < start:
                    continue
                visit(path + [v])
        visit([start])
    return sorted(cycles)


four = simple_paths_of_length("e", "f", 4)
five = simple_paths_of_length("e", "f", 5)
cycles = six_cycles()
assert not four, four
assert ("e", "B1", "C1", "C2", "B2", "f") in five, five
assert not cycles, cycles
print(f"PASS: {len(adj)} vertices, {len(EDGES)} edges, 0 simple 6-cycles")
print(f"e-f simple paths: lengths 2={len(simple_paths_of_length('e','f',2))}, "
      f"4={len(four)}, 5={len(five)}")
print("L five-path: e-B1-C1-C2-B2-f")
print("T3(C0)={e,f}; the omitted low-C case is locally C6-free.")
