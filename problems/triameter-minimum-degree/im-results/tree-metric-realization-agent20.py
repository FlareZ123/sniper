#!/usr/bin/env python3
"""Exact positive-weight tree realizations and independent packing certificates.

The theorem and proofs are in tree-metric-realization-agent20.md.
Only the standard library is used. The checks are illustrative corroboration.
"""
from collections import deque


def rooted_order(adj):
    parent = [-1] * len(adj)
    order = [0]
    for v in order:
        for u in adj[v]:
            if u != parent[v]:
                parent[u] = v
                order.append(u)
    assert len(order) == len(adj)
    return parent, order


def minimum_weights(adj, degree, closed):
    assert len(adj) >= 2 and degree >= 1
    parent, order = rooted_order(adj)
    demand = [max(0, degree - len(neighbors)) for neighbors in adj]
    extra = [0] * len(adj)
    for v in reversed(order[1:]):
        covered = sum(extra[u] for u in adj[v]) + (extra[v] if closed else 0)
        extra[parent[v]] += max(0, demand[v] - covered)
    covered = sum(extra[u] for u in adj[0]) + (extra[0] if closed else 0)
    final = max(0, demand[0] - covered)
    extra[0 if closed else adj[0][0]] += final
    for v in order:
        actual = sum(extra[u] for u in adj[v]) + (extra[v] if closed else 0)
        assert actual >= demand[v]
    return [1 + x for x in extra]


def packing_value(adj, degree, closed):
    parent, order = rooted_order(adj)
    demand = [max(0, degree - len(neighbors)) for neighbors in adj]
    dp = [{} for _ in adj]
    forbidden = -10**12
    for v in reversed(order):
        children = [u for u in adj[v] if u != parent[v]]
        for p in (0, 1):
            for s in (0, 1):
                if closed and p and s:
                    dp[v][p, s] = forbidden
                    continue
                total = s * demand[v] + sum(dp[u][s, 0] for u in children)
                if p == 0 and (not closed or s == 0):
                    total += max([0] + [dp[u][s, 1] - dp[u][s, 0]
                                         for u in children])
                dp[v][p, s] = total
    return max(dp[0][0, 0], dp[0][0, 1])


def expand(adj, weights, closed):
    bags, n = [], 0
    for size in weights:
        bags.append(list(range(n, n + size)))
        n += size
    graph = [set() for _ in range(n)]
    if closed:
        for bag in bags:
            for x in bag:
                graph[x].update(y for y in bag if y != x)
    for u in range(len(adj)):
        for v in adj[u]:
            if u < v:
                for x in bags[u]:
                    for y in bags[v]:
                        graph[x].add(y)
                        graph[y].add(x)
    return graph, [bag[0] for bag in bags]


def distances(adj, start):
    result = [-1] * len(adj)
    result[start] = 0
    queue = deque([start])
    while queue:
        v = queue.popleft()
        for u in adj[v]:
            if result[u] < 0:
                result[u] = result[v] + 1
                queue.append(u)
    assert min(result) >= 0
    return result


def tree(parents):
    adj = [[] for _ in range(len(parents) + 1)]
    for v, p in enumerate(parents, 1):
        assert 0 <= p < v
        adj[p].append(v)
        adj[v].append(p)
    return adj


def main():
    cases = [
        tree([0]),
        tree(list(range(7))),
        tree([0] * 6),
        tree([(i - 1) // 2 for i in range(1, 15)]),
        tree([0, 1, 2, 0, 0, 3, 3, 3]),
        tree([0, 0, 0, 1, 1, 2, 4, 4, 6, 6, 6]),
    ]
    count = 0
    for adj in cases:
        original = [distances(adj, v) for v in range(len(adj))]
        for degree in (1, 2, 3, 5):
            for closed in (False, True):
                weights = minimum_weights(adj, degree, closed)
                assert sum(weights) - len(adj) == packing_value(adj, degree, closed)
                graph, terminals = expand(adj, weights, closed)
                assert min(map(len, graph)) == degree
                for i, v in enumerate(terminals):
                    realized = distances(graph, v)
                    assert [realized[u] for u in terminals] == original[i]
                count += 1
    print(f"PASS: {count} exact tree realizations; primal/packing costs agree, exact minimum degree, all terminal distances preserved")


if __name__ == '__main__':
    main()
