#!/usr/bin/env python3
"""Independent tuple-based reconstruction of the 11-vertex tournament slide graph."""
from collections import Counter, deque
from itertools import combinations
import hashlib
import json

MODULE_SIZES = (3, 3, 5)
QUOTIENT_OUT = (0b010, 0b100, 0b001)  # 0 -> 1 -> 2 -> 0
CHILD_OUT = (
    (0b110, 0b100, 0b000),
    (0b110, 0b100, 0b000),
    (0b11000, 0b00001, 0b00011, 0b00110, 0b01110),
)
VERTICES = tuple(range(sum(MODULE_SIZES)))
ROOT = (0, 1, 2)
EXPECTED_GRAPH_SHA256 = "08e87c8cc191c502c6f93d0f2b40eec01f42c1d89ddb49a2025ed6d29d79121b"


def module(v):
    return 0 if v < 3 else 1 if v < 6 else 2


def local(v):
    return v if v < 3 else v - 3 if v < 6 else v - 6


def arc(u, v):
    """The lexicographic substitution tournament encoded by the Lean file."""
    mu, mv = module(u), module(v)
    if mu == mv:
        return bool((CHILD_OUT[mu][local(u)] >> local(v)) & 1)
    return bool((QUOTIENT_OUT[mu] >> mv) & 1)


def is_tournament():
    for u in VERTICES:
        assert not arc(u, u)
        for v in VERTICES:
            if u != v:
                assert arc(u, v) != arc(v, u), (u, v)
    return True


def acyclic(triple):
    a, b, c = triple
    return not (
        (arc(a, b) and arc(b, c) and arc(c, a))
        or (arc(a, c) and arc(c, b) and arc(b, a))
    )


def bfs(graph, root):
    dist = {root: 0}
    q = deque([root])
    while q:
        u = q.popleft()
        for v in graph[u]:
            if v not in dist:
                dist[v] = dist[u] + 1
                q.append(v)
    return dist


def main():
    assert is_tournament()
    all_triples = list(combinations(VERTICES, 3))
    states = tuple(t for t in all_triples if acyclic(t))
    state_set = set(states)
    assert len(all_triples) == 165
    assert len(states) == 116
    assert len(all_triples) - len(states) == 49
    assert ROOT in state_set and acyclic(ROOT)

    graph = {s: set() for s in states}
    for s in states:
        for x in s:
            for y in VERTICES:
                if y in s or not arc(x, y):
                    continue
                t = tuple(sorted((set(s) - {x}) | {y}))
                if t in state_set:
                    graph[s].add(t)

    edge_count = sum(map(len, graph.values()))
    assert edge_count == 988, edge_count
    reverse = {s: set() for s in states}
    for u, vs in graph.items():
        for v in vs:
            reverse[v].add(u)

    from_root = bfs(graph, ROOT)
    to_root = bfs(reverse, ROOT)
    assert len(from_root) == len(states), (len(from_root), len(states))
    assert len(to_root) == len(states), (len(to_root), len(states))
    assert all(s in from_root and s in to_root for s in states)

    outdegrees = [len(graph[s]) for s in states]
    indegrees = [len(reverse[s]) for s in states]
    payload = "\n".join(
        f"{s}:{','.join(map(str, sorted(graph[s])))}" for s in sorted(states)
    ).encode()
    graph_sha256 = hashlib.sha256(payload).hexdigest()
    assert graph_sha256 == EXPECTED_GRAPH_SHA256, graph_sha256
    result = {
        "vertices": len(VERTICES),
        "all_3_subsets": len(all_triples),
        "cyclic_triples": len(all_triples) - len(states),
        "acyclic_states": len(states),
        "directed_slide_edges": edge_count,
        "root": ROOT,
        "max_distance_from_root": max(from_root.values()),
        "max_distance_to_root": max(to_root.values()),
        "outdegree_range": [min(outdegrees), max(outdegrees)],
        "indegree_range": [min(indegrees), max(indegrees)],
        "outdegree_histogram": dict(sorted(Counter(outdegrees).items())),
        "indegree_histogram": dict(sorted(Counter(indegrees).items())),
        "graph_sha256": graph_sha256,
    }
    print(json.dumps(result, sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
