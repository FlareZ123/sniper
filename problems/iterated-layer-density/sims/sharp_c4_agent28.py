#!/usr/bin/env python3
"""Exact construction/diagnostic for sharp C4-free iterated-layer density."""
from collections import defaultdict, deque
from itertools import combinations, product
from math import gcd, isqrt, lcm


def coprime_size(x, d):
    m = lcm(*range(1, d))
    return x + (1 - x) % m


def build(j, m, sizes):
    d = 2 ** j
    assert d >= 2 and len(sizes) >= 1
    p = m
    for level, q in enumerate(sizes):
        assert q >= d-1 and q <= p <= q*q
        assert all(gcd(a, q) == 1 for a in range(1, d))
        if level == 0:
            assert p >= 2*q
        p = q
    directions = list(product((-1, 1), repeat=j))
    zero = (0,) * j
    labels, adj, edges, parity = [], [], [], []

    def vertex(label, level):
        u = len(labels)
        labels.append(label)
        adj.append(set())
        parity.append(level % 2)
        return u

    def edge(u, v):
        assert u != v and v not in adj[u] and parity[u] != parity[v]
        adj[u].add(v)
        adj[v].add(u)
        edges.append((u, v))

    def grow(label, parent_label, group, level):
        if level == len(sizes):
            return
        q = sizes[level]
        # Distinct points, containing x=0 for all y; at the root also x=1.
        points = [(a//q, a%q) for a in range(len(group))]
        children = [tuple(x+y for x,y in zip(label,z)) for z in directions]
        children = [c for c in children if c != parent_label]
        assert len(children) == d - (level > 0)
        for b,c in enumerate(children):
            child = [vertex(c,level+1) for _ in range(q)]
            for u,(x,y) in zip(group,points):
                edge(u, child[(y-b*x) % q])
            grow(c,label,child,level+1)

    root = [vertex(zero,0) for _ in range(m)]
    grow(zero,None,root,0)
    expected_n = m + sum(d*(d-1)**i*q for i,q in enumerate(sizes))
    expected_e = d*m + sum(d*(d-1)**(i+1)*q
                            for i,q in enumerate(sizes[:-1]))
    assert len(labels) == expected_n and len(edges) == expected_e
    return labels, adj, edges, parity


def check(j,m,sizes):
    labels, adj, edges, parity = build(j,m,sizes)
    d = 2**j
    expected_deficit = sum(d*(d-1)**i*q for i,q in enumerate(sizes[:-1]))
    expected_deficit += d*d*(d-1)**(len(sizes)-1)*sizes[-1]
    assert d*len(labels)-len(edges) == expected_deficit
    pairs = set()
    for v in range(len(adj)):
        if parity[v]:
            continue
        for p in combinations(sorted(adj[v]), 2):
            assert p not in pairs, (j,m,sizes,v,p)
            pairs.add(p)
    assert all(adj[v] for v in range(len(adj)))
    seen, todo = {0}, deque([0])
    while todo:
        for v in adj[todo.popleft()]:
            if v not in seen:
                seen.add(v)
                todo.append(v)
    assert len(seen) == len(adj)
    by_label_pair = defaultdict(list)
    for u,v in edges:
        assert all(abs(a-b)==1 for a,b in zip(labels[u],labels[v]))
        by_label_pair[tuple(sorted((labels[u],labels[v])))].append((u,v))
    for ee in by_label_pair.values():
        deg = defaultdict(int)
        for u,v in ee:
            deg[u] += 1
            deg[v] += 1
        assert all(min(deg[u],deg[v]) == 1 for u,v in ee)
    # Full repeated coordinate-window witness, including disjoint pairs
    # of complementary labels at every bottom window. Skipping a
    # coordinate on a component occupying <=2 layers is permitted by
    # the analytic compression lemma.
    L = len(sizes)
    for base in product(range(-L,L), repeat=j):
        inside = {v for v,A in enumerate(labels)
                  if all(b <= a <= b+1 for a,b in zip(A,base))}
        local = {u: len(adj[u] & inside) for u in inside}
        assert all(min(local[u],local[v]) == 1
                   for u in inside for v in adj[u] & inside)
    return len(adj),len(edges),len(pairs)


def check_order(j,n,levels=2):
    d = 2**j
    p = n
    sizes = []
    for _ in range(levels):
        q = coprime_size(isqrt(p-1)+1,d)
        sizes.append(q)
        p = q
    m = n-sum(d*(d-1)**i*q for i,q in enumerate(sizes))
    a = check(j,m,sizes)
    assert a[0] == n
    return a


if __name__ == '__main__':
    cases = [(1,14,[7,3]),(1,49,[7,3]),(2,26,[13,5]),
             (2,625,[25,5]),(3,106,[53,11]),(3,2809,[53,11]),
             (3,242,[121,11]),(2,26,[13,5,5]),
             (3,106,[53,11,11]),(3,242,[121,11,11])]
    for j,m,sizes in cases:
        print(j,m,sizes,check(j,m,sizes))
    for j,n,L in [(1,100,2),(1,101,2),(2,1000,2),(2,1001,2),
                  (2,2000,2),(2,4000,3),(2,4001,3)]:
        print('order',j,n,L,check_order(j,n,L))
    print('PASS 17 exact finite constructions; no computational premise')
