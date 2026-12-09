"""Independent, standard-library diagnostics for WOWII 271. Not a proof premise."""
from collections import deque
from itertools import combinations
import json


def distances(adj, start):
    out = [-1] * len(adj)
    out[start] = 0
    q = deque([start])
    while q:
        v = q.popleft()
        for w in adj[v]:
            if out[w] < 0:
                out[w] = out[v] + 1
                q.append(w)
    return out


def total_domination(adj):
    n = len(adj)
    neighbor_masks = [sum(1 << v for v in ns) for ns in adj]
    all_vertices = (1 << n) - 1
    for k in range(2, n + 1):
        for choice in combinations(neighbor_masks, k):
            covered = 0
            for mask in choice:
                covered |= mask
            if covered == all_vertices:
                return k
    raise ValueError("An isolated vertex has no total dominating set")


def bound(s):
    return 2 if s == 2 else s + 2 * (s // 2) - 1


def endpoint_distance(adj):
    degree = max(map(len, adj))
    vertices = [v for v in range(len(adj)) if len(adj[v]) == degree]
    return max(distances(adj, u)[v] for u in vertices for v in vertices)


def witness(s):
    if s == 2:
        return [{1, 3}, {0, 2}, {1, 3}, {0, 2}], {0, 1}, [0, 1, 2, 1], (0, 2)
    tags = [False]
    for block in range(s // 2):
        if block:
            tags.extend([False, False])
        tags.extend([True] * (2 + (block == 0 and s % 2)))
    tags.append(False)
    last = len(tags) - 1
    adj = [set() for _ in tags]
    for u in range(last):
        adj[u].add(u + 1)
        adj[u + 1].add(u)
    coords = list(range(last + 1))
    for end, neighbor, next_neighbor in [(0, 1, 2), (last, last - 1, last - 2)]:
        for contact in [neighbor, neighbor, next_neighbor]:
            new = len(adj)
            adj.append({end, contact})
            adj[end].add(new)
            adj[contact].add(new)
            coords.append(neighbor)
    return adj, {v for v, tag in enumerate(tags) if tag}, coords, (0, last)


def main():
    counts = {}
    for n in range(2, 7):
        pairs = list(combinations(range(n), 2))
        count = 0
        for mask in range(1 << len(pairs)):
            adj = [set() for _ in range(n)]
            for bit, (u, v) in enumerate(pairs):
                if mask >> bit & 1:
                    adj[u].add(v)
                    adj[v].add(u)
            if -1 in distances(adj, 0):
                continue
            count += 1
            s = total_domination(adj)
            d = endpoint_distance(adj)
            assert d <= bound(s)
            assert 2 * d <= s * s
        counts[n] = count
    for s in range(2, 101):
        adj, selected, coordinate, ends = witness(s)
        assert len(selected) == s
        assert all(ns & selected for ns in adj)
        assert all(abs(coordinate[u] - coordinate[v]) <= 1 for u, ns in enumerate(adj) for v in ns)
        assert distances(adj, ends[0])[ends[1]] == bound(s)
        assert endpoint_distance(adj) == bound(s)
        if s >= 3:
            assert max(map(len, adj)) == 4
            assert all(len(adj[u]) == 4 for u in ends)
        if s <= 5:
            assert total_domination(adj) == s
    print(json.dumps({"status": "PASS", "connected_labeled_graphs_by_order": counts,
                      "connected_labeled_graphs_total": sum(counts.values()),
                      "witness_parameters": "2 <= s <= 100", "witness_count": 99,
                      "exhaustive_witness_TDS": "2 <= s <= 5",
                      "proof_uses_computation": False}, indent=2))


if __name__ == "__main__":
    main()
