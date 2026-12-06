#!/usr/bin/env python3
"""Exact small-instance check of the uniform-matroid/cycle-decomposition formula.

A directed arc is a distinct ground-set element. Its tail is its initial basis
and its head is its target basis. A symmetric exchange in U_{r,m} is exactly a
tail-switch of two arcs in distinct current rows.
"""
from collections import deque
from functools import lru_cache


def simple_cycle_masks(k, arcs):
    out = [[] for _ in range(k)]
    for eid, (u, v) in enumerate(arcs):
        out[u].append((eid, v))
    masks = set()
    for start in range(k):
        def dfs(v, seen, path_mask):
            for eid, w in out[v]:
                bit = 1 << eid
                if w == start:
                    masks.add(path_mask | bit)
                elif w > start and w not in seen:
                    dfs(w, seen | {w}, path_mask | bit)
        dfs(start, {start}, 0)
    return sorted(masks)


def max_cycle_decomposition(k, arcs):
    m = len(arcs)
    cycles = simple_cycle_masks(k, arcs)
    by_edge = [[] for _ in range(m)]
    for mask in cycles:
        for e in range(m):
            if mask >> e & 1:
                by_edge[e].append(mask)

    @lru_cache(None)
    def best(mask):
        if not mask:
            return 0
        bit = mask & -mask
        e = bit.bit_length() - 1
        ans = -10**9
        for cyc in by_edge[e]:
            if cyc & mask == cyc:
                ans = max(ans, 1 + best(mask ^ cyc))
        return ans

    value = best((1 << m) - 1)
    if value < 0:
        raise AssertionError("Eulerian instance did not admit a cycle decomposition")
    return value


def normalize(rows):
    return tuple(tuple(sorted(row)) for row in rows)


def shortest_exchange_distance(k, r, arcs):
    m = len(arcs)
    start = normalize([[e for e, (u, _) in enumerate(arcs) if u == v] for v in range(k)])
    target = normalize([[e for e, (_, w) in enumerate(arcs) if w == v] for v in range(k)])
    if any(len(row) != r for row in start + target):
        raise AssertionError("not an r-regular Eulerian instance")
    queue = deque([start])
    dist = {start: 0}
    while queue:
        state = queue.popleft()
        d = dist[state]
        if state == target:
            return d, len(dist)
        for i in range(k):
            for j in range(i + 1, k):
                for e in state[i]:
                    for f in state[j]:
                        rows = list(state)
                        rows[i] = tuple(sorted((set(state[i]) - {e}) | {f}))
                        rows[j] = tuple(sorted((set(state[j]) - {f}) | {e}))
                        nxt = tuple(rows)
                        if nxt not in dist:
                            dist[nxt] = d + 1
                            queue.append(nxt)
    raise AssertionError("target not reachable")


def run(name, k, r, arcs):
    c = max_cycle_decomposition(k, arcs)
    d, discovered_before_target = shortest_exchange_distance(k, r, arcs)
    predicted = len(arcs) - c
    print(
        f"{name}: k={k}, r={r}, m={len(arcs)}, max_cycles={c}, "
        f"BFS_distance={d}, formula={predicted}, states_discovered_before_target={discovered_before_target}"
    )
    assert d == predicted
    return d


if __name__ == "__main__":
    # Three parallel directed k-cycles: attains the r(k-1) extremal bound.
    k, r = 3, 3
    cycle = [(v, (v + 1) % k) for v in range(k) for _ in range(r)]
    assert run("parallel 3-cycle", k, r, cycle) == r * (k - 1)

    # A non-extremal 2-regular Eulerian digraph with reciprocal arcs.
    k, r = 4, 2
    circulant = (
        [(v, (v + 1) % k) for v in range(k)]
        + [(v, (v + 2) % k) for v in range(k)]
    )
    run("2-step circulant", k, r, circulant)

    # A 3-regular Eulerian digraph with several short cycle decompositions.
    k, r = 4, 3
    complete_bidirected = [(u, v) for u in range(k) for v in range(k) if u != v]
    run("complete bidirected K4", k, r, complete_bidirected)
