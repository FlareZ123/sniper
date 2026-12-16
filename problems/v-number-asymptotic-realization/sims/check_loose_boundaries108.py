#!/usr/bin/env python3
"""Independent exact enumeration of surplus-deficit / boundary-matching reduction.
All hyperedges have size >=3.  No finite test is used as a proof.
"""
from collections import defaultdict
from itertools import combinations
from random import Random


def pop(x): return x.bit_count()


def data(edges, weights):
    n = len(edges)
    records = [(0, 0, 0, 0)] * (1 << n)
    for mask in range(1, 1 << n):
        low = mask & -mask
        i = low.bit_length() - 1
        bd, surplus, weight, count = records[mask ^ low]
        records[mask] = (bd ^ edges[i], surplus + pop(edges[i]) - 2,
                         weight + weights[i], count + 1)
    return records


def loose_tree(mask, edges):
    """Connected incidence graph, all ground-vertex degrees <=2, acyclic."""
    selected = [e for i, e in enumerate(edges) if mask >> i & 1]
    if not selected:
        return False
    vertices = 0
    deg = defaultdict(int)
    adjacency = [[] for _ in selected]
    for i, e in enumerate(selected):
        vertices |= e
        for j in range(e.bit_length()):
            if e >> j & 1:
                deg[j] += 1
                if deg[j] > 2:
                    return False
        for j in range(i):
            if e & selected[j]:
                adjacency[i].append(j)
                adjacency[j].append(i)
    # The incidence graph is connected iff the intersection graph is.
    todo, seen = [0], {0}
    while todo:
        for j in adjacency[todo.pop()]:
            if j not in seen:
                seen.add(j); todo.append(j)
    return len(seen) == len(selected) and sum(deg.values()) == pop(vertices) + len(selected) - 1


def oracle(n, edges, weights):
    rec = data(edges, weights)
    # For each attainable boundary, store a cheapest loose-tree representative.
    # Tie-break on support count, so this also tests the tertiary optimization.
    boundary = {}
    for mask in range(1, len(rec)):
        bd, surplus, w, h = rec[mask]
        if loose_tree(mask, edges):
            assert pop(bd) == surplus + 2 and pop(bd) >= 3
            candidate = (w, h, mask)
            if bd not in boundary or candidate < boundary[bd]:
                boundary[bd] = candidate
    # DP for maximum matching, then minimum label weight, then min support count.
    # Also compute a second DP for min (surplus+weight), then support count.
    dp = [(0, 0, 0, 0)] * (1 << n)
    dp_c = dp.copy()
    for U in range(1, 1 << n):
        bit = U & -U
        best = dp[U ^ bit]
        best_c = dp_c[U ^ bit]
        for bd, (w, h, mask) in boundary.items():
            if bd & bit and bd & U == bd:
                a,b,c,m = dp[U ^ bd]
                cand = (a-1, b+w, c+h, m ^ mask)
                if cand < best:
                    best = cand
                a,b,c,m = dp_c[U ^ bd]
                cand = (a-1, b+w+pop(bd)-2, c+h, m ^ mask)
                if cand < best_c:
                    best_c = cand
        dp[U] = best
        dp_c[U] = best_c
    def compare(U, item, surplus_in_cost):
        m, cost, h, mask = item
        bd,C,w,hh = rec[mask]
        # The XOR represents actual original supports; no duplicate cancellation
        # can occur in a maximum matching as it would strictly improve deficit.
        assert C+pop(U^bd) == pop(U)+2*m
        assert hh == h
        assert (w+C if surplus_in_cost else w) == cost
        if surplus_in_cost:
            exact = min((C+pop(U^bd),w+C,h) for bd,C,w,h in rec)
        else:
            exact = min((C+pop(U^bd),w,h) for bd,C,w,h in rec)
        assert (pop(U)+2*m,cost,h) == exact, (n,edges,weights,U,item,exact)
    for U in range(1 << n):
        compare(U, dp[U], False)
        compare(U, dp_c[U], True)
    return len(boundary), 1 << n


def run():
    rng = Random(10820261213)
    families = queries = boundaries = 0
    # All simple 3+-hypergraphs on 4 vertices (2^5 cases).
    pool = [m for m in range(16) if pop(m) >= 3]
    for bits in range(1 << len(pool)):
        E = [e for i,e in enumerate(pool) if bits >> i & 1]
        W = [rng.randrange(5) for _ in E]
        b,q = oracle(4,E,W)
        families += 1; queries += q; boundaries += b
    for n in range(5,10):
        pool = [m for m in range(1 << n) if pop(m)>=3]
        for _ in range(100):
            E = rng.sample(pool, rng.randrange(0, min(10,len(pool))+1))
            W = [rng.randrange(10) for _ in E]
            b,q = oracle(n,E,W)
            families += 1; queries += q; boundaries += b
    # Two triple edges sharing a vertex: their 4-vertex odd boundary is
    # a new effective edge, not any original hyperedge.
    b,q = oracle(5,[0b00111,0b11001],[2,3])
    families += 1; queries += q; boundaries += b
    print(f'PASS: {families} families; {queries} parities; {boundaries} effective boundaries; both weighted objectives and support-count tie-breaks')

if __name__ == '__main__': run()
