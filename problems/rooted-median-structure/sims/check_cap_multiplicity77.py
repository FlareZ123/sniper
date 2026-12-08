"""Exact BFS interval-intersection checks for the star and Boolean two-cap families."""
import collections
import itertools
import math


def cap_grid(r, t, boolean):
    sides = range((1 << r) - 1) if boolean else range(r + 1)
    nrows = t - 1
    vs = [(i, s) for i in range(nrows) for s in sides] + [("L",), ("R",)]
    idx = {v: i for i, v in enumerate(vs)}
    adj = [set() for _ in vs]
    def edge(a, b):
        u, v = idx[a], idx[b]
        adj[u].add(v)
        adj[v].add(u)
    for i in range(nrows):
        for s in sides:
            if i + 1 < nrows:
                edge((i, s), (i + 1, s))
            if boolean:
                for bit in range(r):
                    z = s ^ (1 << bit)
                    if z < s:
                        edge((i, s), (i, z))
            elif s:
                edge((i, s), (i, 0))
    leaves = ([s for s in sides if s.bit_count() == r-1]
              if boolean else list(range(1, r+1)))
    for s in leaves:
        edge(("L",), (0, s))
        edge(("R",), (nrows-1, s))
    return vs, idx, adj


def check(r, t, boolean):
    vs, idx, adj = cap_grid(r, t, boolean)
    n = len(vs)
    D = []
    for s in range(n):
        d = [-1]*n
        d[s] = 0
        q = collections.deque([s])
        while q:
            v = q.popleft()
            for u in adj[v]:
                if d[u] < 0:
                    d[u] = d[v]+1
                    q.append(u)
        assert min(d) >= 0
        D.append(d)
    masks = [[0]*n for _ in range(n)]
    for x in range(n):
        for y in range(x, n):
            mask = sum(1 << z for z in range(n)
                       if D[x][z]+D[z][y] == D[x][y])
            masks[x][y] = masks[y][x] = mask
    L, R = idx[("L",)], idx[("R",)]
    assert n == ((1 << r)-1 if boolean else r+1)*(t-1)+2
    assert D[L][R] == t
    if boolean:
        assert all(len(adj[x] & adj[y]) <= 2
                   for x,y in itertools.combinations(range(n),2))
    for i in range(t-1):
        o = idx[(i,0)]
        for x,y in itertools.combinations(range(n),2):
            k = (masks[o][x] & masks[o][y] & masks[x][y]).bit_count()
            assert k == (r if (x,y) == (L,R) else 1), (r,t,boolean,i,x,y,k)
    return t-1, (t-1)*math.comb(n,2)


if __name__ == "__main__":
    roots = pairs = 0
    for boolean in (False, True):
        for r in range(2, 5):
            for t in range(3, 10):
                a, b = check(r,t,boolean)
                roots += a
                pairs += b
    print("PASS:", roots, "roots;", pairs, "unordered pairs")
