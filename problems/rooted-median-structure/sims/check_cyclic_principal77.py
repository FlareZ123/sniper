"""Exact BFS diagnostics for the cyclic triangular principal intervals."""
import collections
import itertools
import math


def graph(t):
    H = t + 1
    root = ("o",)
    vs = {root} | {(h, i % t) for h in range(1, H + 1)
                   for i in range(H - h + 1)}
    adj = {v: set() for v in vs}
    for v in vs - {root}:
        h, i = v
        for w in ([root] if h == 1 else [(h-1, i), (h-1, (i+1) % t)]):
            assert w in vs
            adj[v].add(w)
            adj[w].add(v)
    return adj


def check(t):
    adj = graph(t)
    vs = list(adj)
    root, top = ("o",), (t+1, 0)
    D = {}
    for s in vs:
        d = {s: 0}
        queue = collections.deque([s])
        while queue:
            v = queue.popleft()
            for u in adj[v]:
                if u not in d:
                    d[u] = d[v] + 1
                    queue.append(u)
        D[s] = d
    h = D[root]
    assert len(vs) == math.comb(t+2, 2)
    assert all(h[v] + D[v][top] == t+1 for v in vs)
    assert all(len(adj[x] & adj[y]) <= 2
               for x, y in itertools.combinations(vs, 2))
    bad = []
    for x, y in itertools.combinations(vs, 2):
        med = [z for z in vs if h[z] + D[z][x] == h[x]
               and h[z] + D[z][y] == h[y]
               and D[x][z] + D[z][y] == D[x][y]]
        if len(med) != 1:
            bad.append((x, y, D[x][y], len(med), med))
    assert bad and all(d == t and k == 2 for x, y, d, k, med in bad), bad
    assert any(all(h[z] == 1 for z in med) for x, y, d, k, med in bad)
    return len(vs), len(bad)


if __name__ == "__main__":
    for t in range(3, 19):
        print(t, *check(t))
