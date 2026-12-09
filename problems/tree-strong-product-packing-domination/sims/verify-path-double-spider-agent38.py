#!/usr/bin/env python3
"""Independent distance/coverage checks for the path x double-spider formula."""
from collections import deque
from itertools import combinations


def distances(d, s):
    edges = [(i, i + 1) for i in range(d)]
    tips = [[], []]
    n = d + 1
    for group, hub in enumerate((0, d)):
        for _ in range(s):
            v = hub
            for _ in range(d):
                edges.append((v, n))
                v = n
                n += 1
            tips[group].append(v)
    adj = [[] for _ in range(n)]
    for u, v in edges:
        adj[u].append(v)
        adj[v].append(u)
    D = []
    for u in range(n):
        ds = [-1] * n
        ds[u] = 0
        q = deque([u])
        while q:
            v = q.popleft()
            for w in adj[v]:
                if ds[w] == -1:
                    ds[w] = ds[v] + 1
                    q.append(w)
        assert min(ds) >= 0
        D.append(ds)
    return D, tips


def check(d, s):
    P, L = 2*d, 2*d+1
    m, N = L, L*P+1
    D, tips = distances(d, s)
    a = [i*P if i <= d else d*P+(i-d)*L for i in range(m)]
    b = [d+i*L if i <= d else d+d*L+(i-d)*P for i in range(m)]
    S = [(a[i], v) for i in range(m) for v in ([0] if i <= d else tips[0])]
    S += [(b[i], v) for i in range(m) for v in (tips[1] if i < d else [d])]
    assert len(set(S)) == len(S) == (m-1)*s+m+1
    assert all(0 <= x < N and 0 <= y < len(D) for x, y in S)
    for (x, y), (xx, yy) in combinations(S, 2):
        assert max(abs(x-xx), D[y][yy]) >= P
    full = (1 << N) - 1
    for y in range(len(D)):
        covered = 0
        for x, z in S:
            if D[y][z] <= d:
                left, right = max(0, x-d), min(N-1, x+d)
                covered |= ((1 << (right-left+1))-1) << left
        assert covered == full
    # Verify the counting hypotheses directly on the graph.
    leaves = tips[0] + tips[1]
    assert all(sum(D[v][w] <= d for w in leaves) <= (s if v in (0,d) else 1)
               for v in range(len(D)))
    assert (N+L-1)//L == m and (N-1)//P+1 == m+1
    assert 2*m*s-(s-1)*(m+1) == len(S)
    # The same factor witness works for every d <= p <= 2d-1.
    tree_centers = [0] + tips[1]
    assert all(D[x][y] >= P for x,y in combinations(tree_centers,2))
    assert all(min(D[y][x] for x in tree_centers) <= d for y in range(len(D)))
    return len(S), N*len(D)


if __name__ == '__main__':
    total = vertices = centers = 0
    for d in range(1, 13):
        for s in range(1, 9):
            c, n = check(d,s)
            centers += c
            vertices += n
            total += 1
    print(f'{total} explicit products; {centers} centers; {vertices} product vertices; all checks passed')
