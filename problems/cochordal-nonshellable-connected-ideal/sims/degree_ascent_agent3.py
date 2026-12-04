#!/usr/bin/env python3
"""Finite diagnostics for connected-shadow LQ and disconnected-clutter ascent."""
from itertools import combinations
from random import Random
import networkx as nx


def bits(a):
    while a:
        b = a & -a
        yield b.bit_length() - 1
        a ^= b


def subsets(a, r):
    return (sum(1 << x for x in c) for c in combinations(bits(a), r))


def adjlist(G):
    return [sum(1 << x for x in G[v]) for v in range(len(G))]


def connected(adj, m):
    if not m:
        return False
    todo = seen = m & -m
    while todo:
        x = (todo & -todo).bit_length() - 1
        todo ^= 1 << x
        new = adj[x] & m & ~seen
        seen |= new
        todo |= new
    return seen == m


def appendable(b, seen, n):
    good = 0
    for x in bits(((1 << n) - 1) ^ b):
        if any(((b ^ (1 << y)) | (1 << x)) in seen for y in bits(b)):
            good |= 1 << x
    return all(a & good for a in seen)


def lq(order, n):
    seen = set()
    for b in order:
        if not appendable(b,seen,n):
            return False
        seen.add(b)
    return True


def lq_prefix(adj, r, rng):
    n = len(adj)
    order = []
    remaining = {b for b in subsets((1 << n)-1, r) if connected(adj, b)}
    seen=set()
    while remaining:
        valid = [b for b in sorted(remaining) if appendable(b,seen,n)]
        if not valid:
            break
        b = rng.choice(valid)
        order.append(b)
        remaining.remove(b)
        seen.add(b)
    return order, not remaining


def shadow(adj, order, r):
    rank = {b: i for i, b in enumerate(order)}
    candidates = []
    for b in subsets((1 << len(adj))-1, r+1):
        if not connected(adj, b):
            continue
        ps = [rank[a] for a in subsets(b, r) if a in rank]
        if ps:
            candidates.append((min(ps), b))
    return [b for _, b in sorted(candidates)]


def neighborhood(C, e):
    N = e
    for a in C:
        if a & e == e:
            N |= a
    return N


def delete(C, e, r):
    containing = [a for a in C if a & e == e]
    if not containing:
        return False
    N = neighborhood(C, e)
    assert all(a in C for a in subsets(N, r)), (e, N, r)
    C.difference_update(containing)
    return True


def greedy_elimination(C, r):
    C = set(C)
    order = []
    while C:
        es = sorted({e for a in C for e in subsets(a, r-1)})
        for e in es:
            N = neighborhood(C, e)
            if all(a in C for a in subsets(N, r)):
                delete(C, e, r)
                order.append(e)
                break
        else:
            return None
    return order


def ascent(C, n, r):
    return {a for a in subsets((1 << n)-1, r+1)
            if all(b in C for b in subsets(a, r))}


def lift_elimination(adj, r, base, order):
    n = len(adj)
    C = set(base)
    D = {a for a in subsets((1 << n)-1, r+1) if not connected(adj,a)}
    extras = 0
    for S in subsets((1 << n)-1, r):
        if connected(adj,S):
            extras += delete(D,S,r+1)
    assert D == ascent(C,n,r)
    lifts = 0
    for e in order:
        N = neighborhood(C,e)
        for x in bits(N ^ e):
            lifts += delete(D,e | (1 << x),r+1)
        assert delete(C,e,r)
        assert D == ascent(C,n,r)
    assert not C and not D
    return extras,lifts


def run():
    rng = Random(3691)
    atlas = [g for g in nx.graph_atlas_g() if 3 <= len(g) <= 7]
    randoms = [nx.gnp_random_graph(rng.randint(8,10), rng.uniform(.12,.85),seed=rng.randrange(1<<32)) for _ in range(60)]
    count=0; fulls=0; prefixes=0; shadows=0; clutters=0; extras=lifts=0
    for G in atlas + randoms:
        adj = adjlist(G)
        n = len(adj)
        for r in range(2,n):
            count += 1
            order,full = lq_prefix(adj,r,rng)
            if order:
                assert lq(order,n)
                fulls += full
                prefix = order[:rng.randrange(1,len(order)+1)]
                prefixes += (len(prefix)<len(order) or not full)
                for o in (order,prefix):
                    sh = shadow(adj,o,r)
                    assert lq(sh,n)
                    shadows += 1
                    if o==order and full:
                        assert set(sh)=={a for a in subsets((1<<n)-1,r+1) if connected(adj,a)}
            D = {a for a in subsets((1<<n)-1,r) if not connected(adj,a)}
            dorder = greedy_elimination(D,r)
            if dorder is None:
                continue
            a,b=lift_elimination(adj,r,D,dorder)
            clutters+=1; extras+=a; lifts+=b
    print('networkx',nx.__version__,'atlas',len(atlas),'random',len(randoms),'graph-degrees',count)
    print('full nonempty LQ orders',fulls,'proper LQ prefixes',prefixes,'shadows verified',shadows)
    print('chordal base eliminations',clutters,'extra deletions',extras,'lift deletions',lifts)


if __name__ == '__main__':
    run()
