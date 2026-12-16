#!/usr/bin/env python3
"""Explicit sharp connected mp=3 witnesses; literal graph verification."""
from itertools import combinations


def expand(v, edges):
    g = [set() for _ in range(v)]
    def add(a, b):
        assert a != b and b not in g[a]
        g[a].add(b); g[b].add(a)
    for a, b, length in edges:
        x = a
        for _ in range(length - 1):
            y = len(g); g.append(set()); add(x, y); x = y
        add(x, b)
    return g


def witness(n):
    assert n >= 3
    if n == 3: return expand(3, [(0,1,1),(1,2,1),(2,0,1)])
    if n == 4: return expand(2, [(0,1,1),(0,1,2),(0,1,2)])
    if n == 5: return expand(1, [(0,0,3),(0,0,3)])
    if 6 <= n <= 8:
        return expand(2, [(0,1,3)]*(n-5)+[(0,1,2)]*(8-n))
    if n == 9:
        return expand(3, [(0,1,2)]*2+[(0,2,2)]*2+[(1,2,3)])
    if n in (10,11):
        return expand(4, [(0,1,1),(0,1,2),(0,2,2),(1,3,2),
                          (2,3,3),(2,3,n-8)])
    t = (n+7)//8
    h = 2*t
    if n == 17:
        # Cycle of length six plus a matching. Keep 01 direct, 23 and
        # 45 long, and also lengthen the cycle edge 23.
        return expand(6, [(i,(i+1)%6,3 if i==2 else 2) for i in range(6)]
                          + [(0,1,1),(2,3,3),(4,5,3)])
    j = 8*t-n
    assert 0 <= j <= h
    # A cycle (parallel edges when h=2) plus a perfect matching; preserve
    # all matching edges at length three and shorten j cycle edges by one.
    return expand(h, [(i,(i+1)%h,2 if i<j else 3) for i in range(h)]
                       + [(i,i+1,3) for i in range(0,h,2)])


def path(g, k):
    d = list(map(len,g))
    def dfs(p):
        if len(p)==k: return True
        return any(d[w]>=d[p[-1]] and w not in p and dfs(p+(w,))
                   for w in g[p[-1]])
    return any(dfs((v,)) for v in range(len(g)))


def check(g, n):
    assert len(g)==n
    for a, s in enumerate(g):
        assert a not in s and all(a in g[b] for b in s)
    seen={0}; stack=[0]
    while stack:
        a=stack.pop()
        for b in g[a]-seen:
            seen.add(b); stack.append(b)
    assert len(seen)==n
    assert sum(map(len,g))//2 == (3 if n==3 else n+(n+7)//8)
    assert path(g,3) and not path(g,4), n
    count=0
    for a,b in combinations(range(n),2):
        if b in g[a]: continue
        g[a].add(b); g[b].add(a)
        assert path(g,4), (n,a,b)
        g[a].remove(b); g[b].remove(a)
        count+=1
    return count


if __name__=='__main__':
    orders=list(range(3,101))+[128,129,160,161]
    count=sum(check(witness(n),n) for n in orders)
    print(f'PASS {len(orders)} explicit orders, {count} literal insertion checks')
