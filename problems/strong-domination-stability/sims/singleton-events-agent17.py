#!/usr/bin/env python3
"""Sparse degree-comparison events for every single-vertex deletion.

This implements the event adapter, not the dynamic tree-decomposition DP.
Reconstructed 2026-11-30 after a workspace reset. No dependencies.

CLI: python singleton-events-agent17.py --adjacency '[[1],[0,2],[1]]'
"""
import argparse
import heapq
import json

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

def degeneracy_order(adj):
    degree = list(map(len, adj))
    heap = [(degree[v], v) for v in range(len(adj))]
    heapq.heapify(heap)
    alive = [True] * len(adj)
    order = []
    degeneracy = 0
    while heap:
        d, u = heapq.heappop(heap)
        if not alive[u] or d != degree[u]:
            continue
        alive[u] = False
        degeneracy = max(degeneracy, d)
        order.append(u)
        for v in adj[u]:
            if alive[v]:
                degree[v] -= 1
                heapq.heappush(heap, (degree[v], v))
    return degeneracy, order

def symmetric_difference_sorted(a, b):
    i = j = 0
    while i < len(a) and j < len(b):
        if a[i] < b[j]:
            yield a[i]
            i += 1
        elif b[j] < a[i]:
            yield b[j]
            j += 1
        else:
            i += 1
            j += 1
    yield from a[i:]
    yield from b[j:]

def generate_events(adjacency):
    adj = validate(adjacency)
    n = len(adj)
    degree = list(map(len, adj))
    neighbors = [sorted(row) for row in adj]
    edges = [(u, v) for u in range(n) for v in neighbors[u] if u < v]
    directions = [(degree[u] >= degree[v], degree[v] >= degree[u])
                  for u, v in edges]
    events = [[] for _ in range(n)]
    scan_bound = 0
    close_edges = 0
    for edge_index, (u, v) in enumerate(edges):
        if abs(degree[u] - degree[v]) > 1:
            continue
        close_edges += 1
        scan_bound += degree[u] + degree[v]
        for deleted in symmetric_difference_sorted(neighbors[u], neighbors[v]):
            if deleted == u or deleted == v:
                continue
            du = degree[u] - int(deleted in adj[u])
            dv = degree[v] - int(deleted in adj[v])
            after = (du >= dv, dv >= du)
            if after != directions[edge_index]:
                events[deleted].append((edge_index, after[0], after[1]))
    degeneracy, order = degeneracy_order(adj)
    return {
        "n": n, "m": len(edges), "degrees": degree, "edges": edges,
        "directions": directions, "events": events,
        "degeneracy": degeneracy, "degeneracy_order": order,
        "close_degree_edges": close_edges,
        "adjacency_scan_upper_bound": scan_bound,
        "six_k_m": 6 * degeneracy * len(edges),
        "event_count": sum(map(len, events)),
    }

def relations_after_deletion(data, deleted):
    changed = {idx: (forward, backward)
               for idx, forward, backward in data["events"][deleted]}
    return {
        (u, v): changed.get(idx, data["directions"][idx])
        for idx, (u, v) in enumerate(data["edges"])
        if u != deleted and v != deleted
    }

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--adjacency", required=True,
                        help="JSON adjacency list, vertices numbered from zero")
    args = parser.parse_args()
    print(json.dumps(generate_events(json.loads(args.adjacency)), indent=2))
