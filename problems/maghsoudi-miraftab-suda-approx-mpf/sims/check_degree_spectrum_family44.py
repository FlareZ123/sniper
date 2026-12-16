#!/usr/bin/env python3
"""Exact construction check for the even-edge coprime-degree family.

This verifies the literal graph and hypotheses of the analytic parity
obstruction. It does not search for one-error factors or claim distance one.
"""
import collections
import hashlib
import json
import math


def build(m):
    assert m >= 3 and m % 2 == 1
    k = m * m + 1
    n = k + m
    u, v = 0, k // 2
    R, W = list(range(k, n)), [x for x in range(k) if x not in (u, v)]
    F = [0] * n

    def edge(i, j):
        assert i != j
        F[i] |= 1 << j
        F[j] |= 1 << i

    for i in R:
        for j in R:
            if i < j:
                edge(i, j)
    for i in range(k):
        for a in range(1, (m - 1) // 2 + 1):
            edge(i, (i + a) % k)
        edge(i, (i + k // 2) % k)
    for i in R:
        edge(u, i)
        edge(v, i)
    allbits = (1 << n) - 1
    A = [allbits ^ F[i] ^ (1 << i) for i in range(n)]
    assert all(not ((A[i] >> i) & 1) for i in range(n))
    assert all(((A[i] >> j) & 1) == ((A[j] >> i) & 1)
               for i in range(n) for j in range(n))
    deg = [row.bit_count() for row in A]
    M, N, H = m * (m - 1), m * m - 1, m * m
    assert deg[u] == deg[v] == M
    assert all(deg[i] == N for i in R)
    assert all(deg[i] == H for i in W)
    assert collections.Counter(deg) == {M: 2, N: m, H: m * m - 1}
    assert math.gcd(N, H) == 1 and m % 2 == 1
    assert all(any((A[i] >> j) & 1 for j in W) for i in R)
    assert all((A[i] >> j) & 1 for i in R for j in W)
    edges = sum(deg) // 2
    assert edges == (n * m * m - 3 * m) // 2 and edges % 2 == 0
    assert n - 1 - min(deg) == 2 * m
    seen = 1 << 0
    frontier = [0]
    while frontier:
        i = frontier.pop()
        new = A[i] & ~seen
        seen |= new
        while new:
            j = (new & -new).bit_length() - 1
            frontier.append(j)
            new &= new - 1
    assert seen == allbits
    return {'m': m, 'n': n, 'edges': edges, 'minimum_degree': min(deg),
            'D': 2 * m, 'degree_counts': dict(sorted(collections.Counter(deg).items())),
            'connected': True, 'edge_count_even': True,
            'nonfactorable_by_coprime_degree_parity': True,
            'distance_one': 'Not established',
            'adjacency_sha256': hashlib.sha256(json.dumps(A).encode()).hexdigest()}


if __name__ == '__main__':
    print(json.dumps({'status': 'PASS', 'cases': [build(m) for m in (3, 5, 7, 9)]}, indent=2))
