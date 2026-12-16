"""Exhaustive flip graph calculation for C(n,4), default n=10. Python 3.10+."""
from collections import Counter, defaultdict, deque
from itertools import combinations
from math import comb
import sys


def calculate(n):
    triangles = [a for a in combinations(range(n), 3)
                 if all((a[(i+1)%3]-a[i]) % n > 1 for i in range(3))]
    def intertwine(a, b):
        return (a[0] < b[0] < a[1] < b[1] < a[2] < b[2] or
                b[0] < a[0] < b[1] < a[1] < b[2] < a[2])
    m, k = len(triangles), comb(n-4, 2)
    later = [sum(1 << j for j in range(i+1, m)
                 if not intertwine(a, triangles[j]))
             for i, a in enumerate(triangles)]
    vertices = []
    def visit(chosen, remaining, need):
        if need == 0:
            vertices.append(chosen)
            return
        while remaining.bit_count() >= need:
            bit = remaining & -remaining
            remaining ^= bit
            visit(chosen | bit, remaining & later[bit.bit_length()-1], need-1)
    visit(0, (1 << m)-1, k)
    assert len(vertices) == len(set(vertices))
    buckets = defaultdict(list)
    for i, v in enumerate(vertices):
        bits = v
        while bits:
            bit = bits & -bits
            bits ^= bit
            buckets[v ^ bit].append(i)
    adj = [[] for _ in vertices]
    for group in buckets.values():
        for u, v in combinations(group, 2):
            adj[u].append(v)
            adj[v].append(u)
    assert all(len(a) == len(set(a)) for a in adj)
    eccentricities = Counter()
    best = -1
    witness = None
    for root in range(len(vertices)):
        dist = [-1]*len(vertices)
        dist[root] = 0
        queue = deque([root])
        while queue:
            u = queue.popleft()
            for v in adj[u]:
                if dist[v] == -1:
                    dist[v] = dist[u] + 1
                    queue.append(v)
        assert -1 not in dist, 'disconnected'
        ecc = max(dist)
        eccentricities[ecc] += 1
        if ecc > best:
            best, witness = ecc, (root, dist.index(ecc))
    print('n, triangles, size, vertices, edges:', n, m, k, len(vertices), sum(map(len,adj))//2)
    print('degree histogram:', sorted(Counter(map(len,adj)).items()))
    print('eccentricity histogram:', sorted(eccentricities.items()))
    print('diameter:', best)
    for i in witness:
        print('witness:', [t for j,t in enumerate(triangles) if vertices[i] >> j & 1])


if __name__ == '__main__':
    calculate(int(sys.argv[1]) if len(sys.argv)>1 else 10)
