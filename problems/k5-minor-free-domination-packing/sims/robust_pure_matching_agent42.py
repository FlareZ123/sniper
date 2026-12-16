#!/usr/bin/env python3
"""Finite diagnostics for the strict 2-Hall pair-avoidance lemma.
The mathematical proof is independent of these NetworkX matching tests.
"""
import random
import networkx as nx


def instance(a, neighbors, edges):
    g = nx.Graph()
    g.add_nodes_from(("A", p) for p in range(a))
    g.add_nodes_from(("D", d) for d in set().union(*neighbors))
    g.add_edges_from((("A", p), ("D", d)) for p, ns in enumerate(neighbors) for d in ns)
    g.add_edges_from((("D", x), ("D", y)) for x, y in edges)
    assert all(not ({x, y} <= ns) for ns in neighbors for x, y in edges)
    m = nx.max_weight_matching(g, maxcardinality=True)
    return len(m) - a


def sharp(t):
    a = 3*t
    z = 2*a
    neighbors = [{2*p, 2*p+1, z} for p in range(a)]
    edges = [(2*(3*j+i)+1, 2*(3*j+(i+1)%3)) for j in range(t) for i in range(3)]
    assert instance(a, neighbors, edges) == t+1


def random_case(a, r):
    # Each group has a disjoint assigned pair plus an extra vertex
    # in a later group or the free pool. Every nonempty set of groups
    # therefore has strictly more than twice as many neighbors.
    d = 2*a + r.randint(1, 4)
    neighbors = [{2*p, 2*p+1, r.randrange(2*p+2, d)} for p in range(a)]
    vertices = list(range(d))
    r.shuffle(vertices)
    edges = []
    while vertices:
        x = vertices.pop()
        allowed = [y for y in vertices if all(not ({x,y} <= ns) for ns in neighbors)]
        if allowed and r.random() < 0.9:
            y = r.choice(allowed)
            vertices.remove(y)
            edges.append((x,y))
    mate = {x:y for e in edges for x,y in (e,e[::-1])}
    for ns in neighbors:
        for x in range(d):
            if r.random()<0.12 and mate.get(x) not in ns:
                ns.add(x)
    k = len(edges)
    got = instance(a, neighbors, edges)
    assert got >= (k//3+1 if k else 0), (a,k,got)


if __name__ == "__main__":
    for t in range(1, 31):
        sharp(t)
    r = random.Random(42942)
    for a in range(2, 26):
        for _ in range(12):
            random_case(a, r)
    print("PASS: 30 sharp families; 288 random strict-2-Hall instances")
