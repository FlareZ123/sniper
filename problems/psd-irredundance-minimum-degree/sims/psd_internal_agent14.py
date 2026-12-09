#!/usr/bin/env python3
"""Exact small-graph regression for internal true-twin subdivision recognition.

Requires networkx (graph atlas). All PSD closures and exchange are literal.
For each PSD matroidal graph, enumerate forbidden-support frontier through
monotonic branch pruning. No use of the neighborhood test in the actual oracle.
"""
from itertools import combinations
import networkx as nx


def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length() - 1
        mask ^= b


def components(mask, adj):
    while mask:
        reach = mask & -mask
        todo = reach
        while todo:
            b = todo & -todo
            todo ^= b
            add = adj[b.bit_length()-1] & mask & ~reach
            reach |= add
            todo |= add
        yield reach
        mask ^= reach


def closures(adj):
    n = len(adj)
    allv = (1 << n)-1
    cl = []
    for seed in range(1 << n):
        blue = seed
        while True:
            new = 0
            for comp in components(allv ^ blue, adj):
                for v in bits(blue):
                    hit = comp & adj[v]
                    if hit and hit & (hit-1) == 0:
                        new |= hit
            if not new:
                break
            blue |= new
        cl.append(blue)
    return cl


def exchange(cl, n):
    for s, c in enumerate(cl):
        for x in bits(((1 << n)-1) ^ c):
            for y in bits(cl[s | (1 << x)] & ~c):
                if not cl[s | (1 << y)] & (1 << x):
                    return False
    return True


def rankN(cl, n):
    # W is independent in the dual iff its complement spans in the primal.
    allv = (1 << n)-1
    ranks = [0] * (1 << n)
    for s in range(1, 1 << n):
        if cl[allv ^ s] == allv:
            ranks[s] = s.bit_count()
        else:
            ranks[s] = max(ranks[s ^ (1 << v)] for v in bits(s))
    return ranks


def check(g):
    n = len(g)
    allv = (1 << n)-1
    adj = [sum(1 << j for j in g[i]) for i in range(n)]
    cl = closures(adj)
    if not exchange(cl, n):
        return None
    r = rankN(cl,n)
    cyclic = [a for a in range(1 << n) if cl[allv ^ a] == allv ^ a]
    for a in cyclic:
        assert all(r[a ^ (1 << v)] == r[a] for v in bits(a))
    edges = [(i,j) for i,j in g.edges if (adj[i] | (1<<i)) == (adj[j] | (1<<j))]
    m = len(edges)
    if not m:
        return (0,0,0,0,0)
    end = [(1<<i) | (1<<j) for i,j in edges]
    by_vertex = [0] * n
    for k,(i,j) in enumerate(edges):
        by_vertex[i] |= 1<<k
        by_vertex[j] |= 1<<k
    # Independent exhaustive witness oracle from exact obstruction criterion.
    def actual(mask, x):
        t = x.bit_count()-mask.bit_count()
        for a in cyclic:
            if x & ~a or r[a]-r[a ^ x] < t:
                continue
            ha = adj[:]
            for e in bits(mask):
                i,j = edges[e]
                ha[i] ^= 1<<j
                ha[j] ^= 1<<i
            cs = list(components(a,ha))
            if all(any(end[e] & comp == end[e] for comp in cs) for e in bits(mask)):
                return True
        return False
    # Predicted forbidden certificates, independently generated from local tests.
    predicted = []
    for e,(u,v) in enumerate(edges):
        # N(u) not contained in cl(N[y]) for a neighbor y of u.
        if any(adj[u] & ~cl[adj[y] | (1<<y)] for y in bits(adj[u])):
            predicted.append(1<<e)
    bad1 = set(predicted)
    for es in combinations(range(m),3):
        f = sum(1<<e for e in es)
        if any(f & b == b for b in bad1):
            continue
        x = end[es[0]] | end[es[1]] | end[es[2]]
        if x.bit_count() == 3:
            # Three edges on three vertices form a triangle; an isolated K3 is safe.
            if any(adj[u] & ~x for u in bits(x)):
                predicted.append(f)
        elif x.bit_count() == 4:
            degrees = [(f & by_vertex[u]).bit_count() for u in bits(x)]
            if sorted(degrees) == [1,1,2,2]:
                predicted.append(f)
    # Enumerate candidates by increasing cardinality. A known forbidden subset
    # makes every superset forbidden, so need not test those supersets.
    found = []
    tested = 0
    frontier = [(0,0,-1)]
    while frontier:
        new = []
        for f,x,last in frontier:
            for e in range(last+1,m):
                ff,xx = f | (1<<e), x | end[e]
                if any(ff & b == b for b in found):
                    continue
                tested += 1
                if actual(ff,xx):
                    found.append(ff)
                else:
                    new.append((ff,xx,e))
        frontier = new
    assert set(found) == set(predicted), (list(g.edges),edges,found,predicted)
    # Return independently checked minimal forbidden counts, oracle queries etc.
    return (m,tested,sum(b.bit_count()==1 for b in found),sum(b.bit_count()==3 for b in found),1)


def main():
    totals = [0]*5
    positive = 0
    for g in nx.graph_atlas_g():
        res = check(g)
        if res is None:
            continue
        positive += 1
        totals = [a+b for a,b in zip(totals,res)]
    print('PSD-matroid atlas graphs',positive)
    print('internal edges',totals[0],'literal frontier oracle tests',totals[1])
    print('minimal forbidden singleton',totals[2],'minimal forbidden triples',totals[3], 'bases with internal edges',totals[4])
    print('PASS')

if __name__ == '__main__':
    main()
