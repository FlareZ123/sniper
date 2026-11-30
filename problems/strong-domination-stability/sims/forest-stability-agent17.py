#!/usr/bin/env python3
"""Exact strong-domination stability of forests, in linear time.

Reconstructed 2026-11-30 after a workspace reset. See the adjacent
forest-stability-agent17.md for the proof and the fresh check JSON for
verification of this exact source. No third-party dependencies.

CLI: python forest-stability-agent17.py --adjacency '[[1],[0,2],[1]]'
"""
import argparse
import json
from math import inf

def validate(adjacency):
    n = len(adjacency)
    adj = [set(row) for row in adjacency]
    for u, row in enumerate(adj):
        if any(not isinstance(v, int) or v < 0 or v >= n or v == u
               for v in row):
            raise ValueError("Expected a finite simple graph on 0,...,n-1")
        for v in row:
            if u not in adj[v]:
                raise ValueError("Adjacency must be symmetric")
    return adj

def _aggregate(incoming, degrees, root_degree):
    """Return a constant-time query for deleting one incoming branch."""
    vals = {}
    asum = bsum = csum = cinf = 0
    first = (inf, -1)
    second = (inf, -1)
    for v, (s, d, z) in incoming:
        b = min(s, d)
        a = min(b, z) if root_degree >= degrees[v] else b
        c = d if degrees[v] >= root_degree else b
        vals[v] = (a, b, c)
        asum += a
        bsum += b
        if c == inf:
            cinf += 1
        else:
            csum += c
        if degrees[v] >= root_degree:
            item = (s - b, v)
            if item < first:
                second, first = first, item
            elif item < second:
                second = item
    def query(excluded=None):
        a = b = c = 0
        if excluded is not None:
            a, b, c = vals[excluded]
        least = second[0] if first[1] == excluded else first[0]
        lost_inf = int(c == inf)
        remaining_cinf = cinf - lost_inf
        z = inf if remaining_cinf else csum - (0 if lost_inf else c)
        return (1 + asum - a, bsum - b + least, z)
    return query

def analyze(adjacency):
    adj = validate(adjacency)
    n = len(adj)
    if n == 0:
        return {"gamma": 0, "singleton_gamma": [], "stability": None,
                "witness": [], "gamma_after": None}
    degrees = list(map(len, adj))
    parent = [-2] * n
    component = [-1] * n
    roots = []
    order = []
    for r in range(n):
        if parent[r] != -2:
            continue
        cid = len(roots)
        roots.append(r)
        parent[r] = -1
        component[r] = cid
        stack = [r]
        while stack:
            u = stack.pop()
            order.append(u)
            for v in adj[u]:
                if v == parent[u]:
                    continue
                if parent[v] != -2:
                    raise ValueError("The graph is not a forest")
                parent[v] = u
                component[v] = cid
                stack.append(v)
    messages = {}
    component_gamma = [0] * len(roots)
    for u in reversed(order):
        incoming = [(v, messages[(v, u)])
                    for v in adj[u] if v != parent[u]]
        whole = _aggregate(incoming, degrees, degrees[u])()
        if parent[u] >= 0:
            messages[(u, parent[u])] = whole
        else:
            component_gamma[component[u]] = min(whole[0], whole[1])
    gamma = sum(component_gamma)
    q = {}
    for u in order:
        incoming = [(v, messages[(v, u)]) for v in adj[u]]
        ordinary = _aggregate(incoming, degrees, degrees[u])
        after_parent_deletion = _aggregate(incoming, degrees, degrees[u] - 1)
        for v in adj[u]:
            messages[(u, v)] = ordinary(v)
            ss, dd, _ = after_parent_deletion(v)
            q[(u, v)] = min(ss, dd)
    singleton = [
        gamma - component_gamma[component[v]]
        + sum(q[(u, v)] for u in adj[v])
        for v in range(n)
    ]
    for v, value in enumerate(singleton):
        if value != gamma:
            return {"gamma": gamma, "singleton_gamma": singleton,
                    "stability": 1, "witness": [v], "gamma_after": value}
    leaf = next(v for v in range(n) if degrees[v] == 1)
    neighbor = next(iter(adj[leaf]))
    return {"gamma": gamma, "singleton_gamma": singleton,
            "stability": 2, "witness": sorted([leaf, neighbor]),
            "gamma_after": gamma - 1}

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--adjacency", required=True,
                        help="JSON adjacency list, vertices numbered from zero")
    args = parser.parse_args()
    print(json.dumps(analyze(json.loads(args.adjacency)), indent=2))
