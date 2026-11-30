#!/usr/bin/env python3
"""Independent exact two-lift census and labelled small-base minimality check."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import gcd

E = [(0,1),(0,3),(0,4),(0,5),(1,2),(1,5),(2,3),(2,5),(3,4),(3,5),(5,6)]
N_PLUS = {(1,5),(2,3),(2,5)}
N_ZERO = N_PLUS | {(3,4),(3,5)}

def connected(adj):
    seen = {0}
    todo = [0]
    while todo:
        v = todo.pop()
        for w in adj[v]-seen:
            seen.add(w)
            todo.append(w)
    return len(seen)==len(adj)


def lift_rows(n, edges, negative):
    rows = [{i} for i in range(2*n)]
    for u,v in edges:
        for i in (0,1):
            a,b = 2*u+i,2*v+(i ^ ((u,v) in negative))
            rows[a].add(b)
            rows[b].add(a)
    return rows


def census(rows):
    """Meet in the middle: exactly match opposite images under I+A."""
    n = len(rows)//2
    def image(x, offset):
        return tuple(sum(x[j-offset] for j in row if offset<=j<offset+n) for row in rows)
    left = defaultdict(list)
    for x in product((-1,0,1), repeat=n):
        left[image(x,0)].append(x)
    counts = Counter()
    for y in product((-1,0,1), repeat=n):
        for x in left.get(tuple(-z for z in image(y,n)), ()):
            f=x+y
            assert all(sum(f[j] for j in row)==0 for row in rows)
            counts[sum(f)] += 1
    return counts


def consistent_with_ones(rows):
    """Exact rational consistency of (I+A)x=1, using integer row operations."""
    n = len(rows)
    a = [[int(j in row) for j in range(n)]+[1] for row in rows]
    k = 0
    for col in range(n):
        p = next((p for p in range(k,n) if a[p][col]), None)
        if p is None:
            continue
        a[k],a[p] = a[p],a[k]
        for i in range(k+1,n):
            b = a[i][col]
            if not b:
                continue
            c = a[k][col]
            a[i] = [c*x-b*y for x,y in zip(a[i],a[k])]
            d = gcd(*a[i])
            if d:
                a[i] = [x//d for x in a[i]]
        k += 1
    return not any(a[i][-1] for i in range(k,n))


def is_double_star(rows):
    """Recognize the tree formed by joining two degree-three centers."""
    if len(rows)!=6 or sorted(len(r)-1 for r in rows)!=[1,1,1,1,3,3]:
        return False
    u,v = [i for i,r in enumerate(rows) if len(r)==4]
    return v in rows[u]


def exhaustive_small_bases():
    # All labelled simple graphs, no atlas or graph-isomorphism dependency.
    expected = [(1,0),(1,0),(4,0),(38,0),(728,0),(26704,90)]
    for n in range(1,7):
        edges = list(combinations(range(n),2))
        c = exceptional = 0
        for mask in range(1<<len(edges)):
            rows = [{i} for i in range(n)]
            for k,(u,v) in enumerate(edges):
                if mask>>k&1:
                    rows[u].add(v)
                    rows[v].add(u)
            if not connected(rows):
                continue
            c += 1
            inconsistent = not consistent_with_ones(rows)
            assert inconsistent == is_double_star(rows), (n,mask,rows)
            exceptional += inconsistent
        assert (c,exceptional)==expected[n-1]
        print(f'n={n}: {c} connected labelled bases; {exceptional} inconsistent systems')


def main():
    for name,N,expected in [('plus',N_PLUS,{-2:2,0:3,2:2}),('zero',N_ZERO,{0:1})]:
        rows = lift_rows(7,E,N)
        assert connected(rows)
        assert sum(len(row)-1 for row in rows)==44
        for u in range(7):
            for i in (0,1):
                for v in range(7):
                    assert len(rows[2*u+i]&{2*v,2*v+1})==int(u==v or tuple(sorted((u,v))) in E)
        counts = census(rows)
        assert counts==expected
        print(name,dict(sorted(counts.items())))
    exhaustive_small_bases()
    print('PASS: independent full ternary census and minimality within connected two-lifts')

if __name__=='__main__':
    main()
