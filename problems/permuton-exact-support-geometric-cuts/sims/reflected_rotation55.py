#!/usr/bin/env python3
"""Exact midpoint-grid checks for the folded circle coupling, no dependencies."""
from math import gcd


def fold(i, n):
    i %= 2*n
    return min(i, 2*n-1-i)


def check(p, q, m):
    n, b = q*m, p*m
    edges = [(fold(i,n),fold(i+b,n)) for i in range(2*n)]
    assert len(set(edges)) == 2*n
    rows, cols = [[] for _ in range(n)], [[] for _ in range(n)]
    for i,(x,y) in enumerate(edges):
        rows[x].append(i)
        cols[y].append(i)
    assert all(len(a)==2 for a in rows+cols)
    for i,(x,y) in enumerate(edges):
        assert y in (x+b if x+b<n else 2*n-1-x-b,
                     x-b if x>=b else b-1-x)
        r = 2*n-1-i
        c = (2*n-1-i-2*b)%(2*n)
        assert set(rows[x]) == {i,r}
        assert set(cols[y]) == {i,c}
        assert (2*n-1-r-2*b)%(2*n) == (i-2*b)%(2*n)
    # Each finite even cycle has exactly two matchings. Construct all
    # componentwise choices separately without enumerating exponential tuples.
    unseen = set(range(2*n))
    components=[]
    while unseen:
        start=min(unseen)
        orbit={start}
        todo=[start]
        while todo:
            i=todo.pop()
            for j in (2*n-1-i,(2*n-1-i-2*b)%(2*n)):
                if j not in orbit:
                    orbit.add(j)
                    todo.append(j)
        unseen-=orbit
        assert len(orbit)==2*q
        sides = [{i for i in orbit if i%(2*m)==start%(2*m)},set()]
        sides[1]=orbit-sides[0]
        assert all(len(s)==q for s in sides)
        for s in sides:
            assert len({edges[i][0] for i in s})==q
            assert len({edges[i][1] for i in s})==q
        components.append(sides)
    assert len(components)==m
    for choice in (0,1):
        matching=set().union(*(c[choice] for c in components))
        assert len({edges[i][0] for i in matching})==n
        assert len({edges[i][1] for i in matching})==n
    return 2*n,len(components)

if __name__=='__main__':
    cases=edges=components=0
    for q in range(2,41):
        for p in range(1,q):
            if gcd(p,q)!=1: continue
            for m in (1,2,3,7):
                e,c=check(p,q,m)
                cases+=1;edges+=e;components+=c
    print(f'PASS {cases} reduced rational grids, {edges} edges, {components} exact cycles')
