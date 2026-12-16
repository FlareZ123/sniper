#!/usr/bin/env python3
"""Exact finite regressions for the near-Turan companion (not its upper-bound proof)."""
from itertools import combinations
from math import comb, isqrt


def components(vertices, edges):
    p = {v: v for v in vertices}
    def root(x):
        while p[x] != x:
            p[x] = p[p[x]]
            x = p[x]
        return x
    for a, b in edges:
        p[root(a)] = root(b)
    return len({root(v) for v in p})


def beta1(n, edges):
    e = {tuple(sorted(ab)): i for i, ab in enumerate(edges)}
    pivots = {}
    for a, b, c in combinations(range(n), 3):
        if (a,b) not in e or (a,c) not in e or (b,c) not in e:
            continue
        x = (1 << e[a,b]) ^ (1 << e[a,c]) ^ (1 << e[b,c])
        while x:
            j = x.bit_length() - 1
            if j in pivots:
                x ^= pivots[j]
            else:
                pivots[j] = x
                break
    return len(e) - n + components(range(n), e) - len(pivots)


def grid_beta(a, b, internal, cross):
    ia = {e for e in internal if e[1] < a}
    ib = {e for e in internal if e[0] >= a}
    cross = set(cross)
    edges = []
    for u,v in ia:
        for w in range(a+1, a+b):
            if (u,w) in cross and (v,w) in cross:
                edges.append(((u,w),(v,w)))
    for u,v in ib:
        for w in range(1,a):
            if (w,u) in cross and (w,v) in cross:
                edges.append(((w,u),(w,v)))
    return components(cross, edges)


def all_subsets(edges):
    for mask in range(1 << len(edges)):
        yield [e for j,e in enumerate(edges) if (mask >> j) & 1]


def grid_checks():
    count = 0
    for a in range(1,5):
        for b in range(1,5):
            fixed = [(u,v) for u in range(a) for v in range(a,a+b)
                     if u == 0 or v == a]
            inside = list(combinations(range(1,a),2)) + list(combinations(range(a+1,a+b),2))
            across = [(u,v) for u in range(1,a) for v in range(a+1,a+b)]
            for i in all_subsets(inside):
                for c in all_subsets(across):
                    assert beta1(a+b, fixed+i+c) == grid_beta(a,b,i,c), (a,b,i,c)
                    count += 1
    return count


def cap(r):
    return r*(r+1)//2


def closed(n,d,slack):
    k=n//2
    if n%2==0:
        i=isqrt(slack)
        return (k+i-1-d)*(k-i-1)
    i=(isqrt(4*slack+1)-1)//2
    return (k+i-d)*(k-i-1)


def opt(n,d,slack):
    # Exact join optimizer at total internal graphic rank d. All feasible
    # imbalance magnitudes are bounded by sqrt(slack)+1.
    T=n*n//4
    t=cap(d)-slack
    best=-1
    for s in range(n//2-isqrt(slack)-2, (n+1)//2+isqrt(slack)+3):
        if not 1<=s<n: continue
        need=t+T-s*(n-s)
        for x in range(d+1):
            y=d-x
            if x<s and y<n-s and d<=need<=cap(x)+cap(y):
                best=max(best,(s-1-x)*(n-s-1-y))
    return best


def join_checks():
    count=0
    for d in range(1,65):
        for slack in range(d):
            for n in (1000,1001):
                assert closed(n,d,slack)==opt(n,d,slack), (n,d,slack)
                count+=1
    return count


def first_layer_checks():
    try:
        import networkx as nx
    except ImportError:
        return "networkx unavailable"
    maxima={}
    count=0
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<3 or g.number_of_edges()<=n*n//4: continue
        b=beta1(n,list(g.edges()))
        upper=(n-1)*(n-1)//4-n+2
        assert b<=upper, (n,list(g.edges()),b,upper)
        if g.number_of_edges()==n*n//4+1:
            maxima[n]=max(maxima.get(n,0),b)
        count+=1
    for n,b in maxima.items():
        assert b==(n-1)*(n-1)//4-n+2
    return count,maxima


if __name__ == '__main__':
    print('clean-anchor exact F2 grid graphs:',grid_checks())
    print('closed formula versus all feasible rank splits and imbalances:',join_checks())
    print('atlas above-Mantel bound and first-layer sharpness:',first_layer_checks())
