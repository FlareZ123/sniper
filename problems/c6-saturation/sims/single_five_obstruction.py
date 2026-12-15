#!/usr/bin/env python3
"""Literal graph witnesses; Python standard library only.
Neither witness is a low-defect counterexample (both have D=6 after insertion).
"""
from itertools import combinations

def graph(n, edges):
    a = [set() for _ in range(n)]
    for u, v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v and v not in a[u]
        a[u].add(v)
        a[v].add(u)
    return a

def path(a, u, v, k):
    def dfs(x, seen, left):
        if left == 0:
            return x == v
        if x == v:
            return False
        return any(dfs(y, seen | {y}, left - 1) for y in a[x] - seen)
    return dfs(u, {u}, k)

def c6free(a):
    return all(not path(a, u, v, 5) for u, v in combinations(range(len(a)), 2) if v in a[u])

def saturated(a):
    return all((v not in a[u]) == path(a, u, v, 5) for u, v in combinations(range(len(a)), 2))

def biconnected(a):
    for deleted in range(len(a)):
        root = next(v for v in range(len(a)) if v != deleted)
        seen = {root, deleted}
        todo = [root]
        while todo:
            u = todo.pop()
            for v in a[u] - seen:
                seen.add(v)
                todo.append(v)
        if len(seen) != len(a):
            return False
    return True

def check(n, edges, x, y, z, w, common_count):
    a = graph(n, edges)
    assert saturated(a) and biconnected(a)
    assert y not in a[x] and len(a[x] & a[y]) == common_count
    assert all(path(a, x, y, k) for k in (2, 3, 4, 5))
    assert {v for v in a[x] if not path(a, y, v, 4)} == {z}
    assert {v for v in a[y] if not path(a, x, v, 4)} == {w}
    assert z not in a[y] and w not in a[x] and w in a[z]
    for s in combinations([v for v in range(n) if v not in (x, y)], 3):
        assert sum(v in a[u] for u, v in combinations((x, y, *s), 2)) <= 7
    p = [x, n, n+1, n+2, n+3, y]
    b = graph(n+4, edges + list(zip(p, p[1:])))
    assert saturated(b) and biconnected(b)
    assert all(len(b[v]) == 2 for v in p[1:-1])
    assert 3*len(edges) - 4*n + 3 == 7
    assert 3*(len(edges)+5) - 4*(n+4) + 3 == 6
    print(f"PASS commons={common_count} base_n={n} extended_n={n+4} bad=({z},{w}) D=6")

def main():
    check(8, [(0,1),(0,3),(0,4),(1,3),(1,4),(2,6),(2,7),(3,5),(3,6),(4,5),(4,6),(5,7)], 5,6,7,2,2)
    check(11, [(0,8),(0,2),(0,3),(1,8),(1,3),(1,6),(2,8),(2,10),(3,7),(4,8),(4,10),(5,9),(5,6),(7,8),(8,9),(9,10)], 1,9,6,5,1)
    e = [(i,j) for i in (0,1,2) for j in (3,4)] + [(0,5),(5,6),(6,1)]
    a = graph(7,e)
    assert c6free(a) and not path(a,1,5,4) and not path(a,0,6,4)
    for u,v in combinations(range(7),2):
        if v in a[u]:
            continue
        b=graph(7,e+[(u,v)])
        assert 1 in b[0] or not c6free(b) or path(b,1,5,4) or path(b,0,6,4) or len(b[0]&b[1])>2
    print("PASS induced seven-vertex private-bad anchor")
if __name__ == '__main__':
    main()
