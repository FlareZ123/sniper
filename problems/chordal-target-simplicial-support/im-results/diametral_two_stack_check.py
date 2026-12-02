"""Independent finite diagnostics for the weighted allocation and interval-distance lemmas."""
from fractions import Fraction
from itertools import product
from collections import deque


def allocation_check():
    pairs = list(product((1, 2, 4), repeat=2))
    cases = 0
    for n in range(5):
        for items in product(pairs, repeat=n):
            c = max((max(l, r) for l, r in items), default=1)
            L, R = (sum(x[j] for x in items) for j in (0, 1))
            T = max(L, R) + c - 1
            ordered = sorted(items, key=lambda x: Fraction(*x))
            costs = [(sum(items[i][0] for i in range(n) if mask >> i & 1),
                      sum(items[i][1] for i in range(n) if not (mask >> i & 1)))
                     for mask in range(1 << n)]
            for A in range(T + 1):
                B = T - A
                a, b = 0, R
                for l, r in ordered:
                    if a + l > A:
                        break
                    a += l
                    b -= r
                assert a <= A and b <= B, (items, A, B)
                assert any(x <= A and y <= B for x, y in costs)
                cases += 1
    return cases


def interval_check():
    graphs = triples = 0
    for m in range(2, 6):
        candidates = [(l, r) for l in range(1, m + 1) for r in range(l, m + 1)
                      if (l, r) not in ((1, 1), (m, m))]
        for mask in range(1 << len(candidates)):
            intervals = [(1, 1), (m, m)] + [z for i, z in enumerate(candidates) if mask >> i & 1]
            n = len(intervals)
            adj = [[j for j, (a, b) in enumerate(intervals) if i != j and max(l, a) <= min(r, b)]
                   for i, (l, r) in enumerate(intervals)]
            dist = []
            for s in range(n):
                d = [-1] * n
                d[s] = 0
                q = deque([s])
                while q:
                    x = q.popleft()
                    for y in adj[x]:
                        if d[y] == -1:
                            d[y] = d[x] + 1
                            q.append(y)
                if -1 in d:
                    break
                dist.append(d)
            if len(dist) != n:
                continue
            graphs += 1
            assert max(map(max, dist)) == dist[0][1]
            for x, (l, r) in enumerate(intervals):
                for z, (a, b) in enumerate(intervals):
                    if r < a:
                        assert dist[x][z] <= dist[0][z]
                    if b < l:
                        assert dist[x][z] <= dist[1][z]
                    assert dist[x][z] <= max(dist[0][z], dist[1][z])
                    triples += 1
    return graphs, triples


if __name__ == '__main__':
    print('allocation budgets:', allocation_check())
    print('connected interval graphs, ordered vertex pairs:', interval_check())
