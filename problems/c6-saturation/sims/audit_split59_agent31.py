#!/usr/bin/env python3
"""Independent finite checks for Agent 59's peripheral split-excess proof.

No external packages. This is supporting evidence, not a proof of the all-order
graph theorem. Run with: python3 audit_split59_agent31.py
"""
from collections import Counter
from itertools import combinations, permutations

V6 = tuple(range(6))
PAIRS6 = tuple(combinations(V6, 2))


def adjacency(mask, vertices=V6, pairs=PAIRS6):
    out = {v: set() for v in vertices}
    for i, (u, v) in enumerate(pairs):
        if (mask >> i) & 1:
            out[u].add(v)
            out[v].add(u)
    return out


def has_path(graph, start, end, edges):
    """A simple path with exactly 'edges' edges."""
    def visit(path):
        if len(path) == edges + 1:
            return path[-1] == end
        return any(visit(path + [w]) for w in graph[path[-1]] if w not in path)
    return visit([start])


def has_p5(graph):
    return any(has_path(graph, u, v, 4)
               for u in graph for v in graph if u != v)


def has_c6(graph):
    for start in graph:
        def visit(path):
            if len(path) == 6:
                return start in graph[path[-1]]
            return any(visit(path + [w]) for w in graph[path[-1]] if w not in path)
        if visit([start]):
            return True
    return False


def connected(graph):
    start = next(iter(graph))
    seen, stack = {start}, [start]
    while stack:
        u = stack.pop()
        for v in graph[u] - seen:
            seen.add(v)
            stack.append(v)
    return len(seen) == len(graph)


def isomorphic(a, b):
    if sorted(map(len, a.values())) != sorted(map(len, b.values())):
        return False
    vertices = tuple(a)
    for image in permutations(vertices):
        f = dict(zip(vertices, image))
        if all((v in a[u]) == (f[v] in b[f[u]])
               for u, v in combinations(vertices, 2)):
            return True
    return False


def template(edges):
    g = {v: set() for v in V6}
    for u, v in edges:
        g[u].add(v)
        g[v].add(u)
    return g


def audit_six_vertex_marked_graph_lemma():
    star = template([(0, i) for i in range(1, 6)])
    double_star_31 = template([(0, 1), (0, 2), (0, 3), (0, 4), (1, 5)])
    double_star_22 = template([(0, 1), (0, 2), (1, 3), (1, 4), (0, 5)])
    triangle_leaves = template([(0, 1), (1, 2), (2, 0), (0, 3), (0, 4), (0, 5)])
    templates = (star, double_star_31, double_star_22, triangle_leaves)

    connected_p5_free = 0
    degree_classes = Counter()
    failures = []
    p5_free_complement_failures = 0
    for mask in range(1 << len(PAIRS6)):
        g = adjacency(mask)
        if has_p5(g):
            continue
        comp = {u: set(V6) - {u} - g[u] for u in V6}
        if not has_p5(comp):
            p5_free_complement_failures += 1
        if not connected(g):
            continue
        connected_p5_free += 1
        degree_classes[(sum(map(len, g.values())) // 2,
                        tuple(sorted(map(len, g.values()))))] += 1
        if not has_p5(comp):
            failures.append(("complement", mask))
        if not any(isomorphic(g, t) for t in templates):
            failures.append(("classification", mask))

    assert connected_p5_free == 276
    assert degree_classes == Counter({
        (5, (1, 1, 1, 1, 1, 5)): 6,
        (5, (1, 1, 1, 1, 2, 4)): 120,
        (5, (1, 1, 1, 1, 3, 3)): 90,
        (6, (1, 1, 1, 2, 2, 5)): 60,
    })
    assert p5_free_complement_failures == 0
    assert not failures
    return connected_p5_free, degree_classes, p5_free_complement_failures


def audit_t0_b3_c4_configuration():
    """Enumerate the closed local model B-C-C-B-C-C-B.

    Three B vertices have one mark port each. For every hue assignment, add
    every subset of permitted same-hue marked edges. Check C6-freeness and
    five-path coverage of every missing pair among the four C vertices.
    """
    import itertools

    vertices = ("x", "y", "p", "q", "r", "a", "b", "c",
                "u", "c1", "c2", "w", "c3", "c4", "v")
    fixed = [
        ("x", "y"), ("x", "p"), ("p", "q"), ("q", "r"), ("r", "y"),
        ("a", "u"), ("b", "w"), ("c", "v"),
        ("u", "c1"), ("c1", "c2"), ("c2", "w"),
        ("w", "c3"), ("c3", "c4"), ("c4", "v"),
    ]
    checked = 0
    survivors = []
    for hues in itertools.product(("X", "Y"), repeat=3):
        hub_edges = [(("x" if h == "X" else "y"), m)
                     for h, m in zip(hues, ("a", "b", "c"))]
        allowed = [(m, n) for i, m in enumerate(("a", "b", "c"))
                   for j, n in enumerate(("a", "b", "c")) if j > i
                   and hues[i] == hues[j]]
        for subset in range(1 << len(allowed)):
            edges = fixed + hub_edges + [
                e for i, e in enumerate(allowed) if (subset >> i) & 1
            ]
            g = {v: set() for v in vertices}
            for u, v in edges:
                g[u].add(v)
                g[v].add(u)
            checked += 1
            if has_c6(g):
                continue
            cs = ("c1", "c2", "c3", "c4")
            if all(v in g[u] or has_path(g, u, v, 5)
                   for u, v in combinations(cs, 2)):
                survivors.append((hues, subset, edges))
    assert checked == 20
    assert not survivors
    return checked, len(survivors)


if __name__ == "__main__":
    n, classes, comp_fail = audit_six_vertex_marked_graph_lemma()
    print("connected P5-free labelled graphs:", n)
    print("degree-sequence classes:", dict(classes))
    print("P5-free graphs whose complements are P5-free:", comp_fail)
    checked, survivors = audit_t0_b3_c4_configuration()
    print("t=0, b=3, c=4 local configurations:", checked)
    print("C6-free configurations with all C-pairs five-path covered:", survivors)
