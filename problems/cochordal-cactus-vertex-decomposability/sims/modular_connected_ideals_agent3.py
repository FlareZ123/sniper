#!/usr/bin/env python3
"""Finite diagnostics for the modular connected-ideal theorem (Python 3, stdlib)."""
from itertools import combinations
from random import Random


def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length() - 1
        mask ^= b


def maskset(xs):
    return sum(1 << x for x in xs)


def graph(n, edges):
    adj = [0] * n
    for a, b in edges:
        assert a != b
        adj[a] |= 1 << b
        adj[b] |= 1 << a
    return adj


def connected(adj, m):
    if not m:
        return False
    seen = m & -m
    todo = seen
    while todo:
        a = (todo & -todo).bit_length() - 1
        todo ^= 1 << a
        new = adj[a] & m & ~seen
        seen |= new
        todo |= new
    return seen == m


def generators(adj, r):
    return [maskset(c) for c in combinations(range(len(adj)), r)
            if connected(adj, maskset(c))]


def lq(order, n):
    """Direct colon test; each earlier generator quotient must contain a variable quotient."""
    prefix = []
    seen = set()
    allv = (1 << n) - 1
    for b in order:
        good = 0
        for x in bits(allv ^ b):
            if any((b ^ (1 << y)) | (1 << x) in seen for y in bits(b)):
                good |= 1 << x
        if any(not (a & good) for a in prefix):
            return False
        prefix.append(b)
        seen.add(b)
    return True


def gapfree(adj, gens):
    for a in gens:
        union = a
        for v in bits(a):
            union |= adj[v]
        if any(not (b & union) for b in gens):
            return False
    return True


def compose(q, modules):
    sizes = [len(g) for g in modules]
    offs = [0]
    for s in sizes:
        offs.append(offs[-1] + s)
    loc = [i for i, s in enumerate(sizes) for _ in range(s)]
    adj = [0] * offs[-1]
    for i, g in enumerate(modules):
        external = 0
        for j in bits(q[i]):
            external |= ((1 << sizes[j]) - 1) << offs[j]
        for v, a in enumerate(g):
            adj[offs[i] + v] = (a << offs[i]) | external
    return adj, loc, offs


def support(b, loc):
    return tuple(sorted({loc[v] for v in bits(b)}))


def modular_order(q, modules, r, base_order, internal_orders):
    adj, loc, offs = compose(q, modules)
    rank = {tuple(bits(b)): i for i, b in enumerate(base_order)}
    inn = [{b << offs[i]: j for j, b in enumerate(o)}
           for i, o in enumerate(internal_orders)]
    def key(b):
        s = support(b, loc)
        t = len(s)
        if t == r:
            return -t, (rank[s],), tuple(bits(b))
        if t == 1:
            return -t, s, (inn[s[0]][b],)
        return -t, s, tuple(bits(b))
    return adj, sorted(generators(adj, r), key=key)


def comp_cycle(m):
    return graph(m, ((i,j) for i in range(m) for j in range(i+1,m)
                    if (j-i) not in (1,m-1)))


def antineighborhood_has_r(adj, v, r):
    a = ((1 << len(adj)) - 1) & ~(adj[v] | (1 << v))
    return any(connected(adj, maskset(s)) for s in combinations(tuple(bits(a)),r))


def greedy_disconnected_elimination(adj,r):
    n = len(adj)
    d = {maskset(s) for s in combinations(range(n),r)
         if not connected(adj, maskset(s))}
    initial = len(d)
    steps = 0
    while d:
        ext = {}
        for c in d:
            for x in bits(c):
                e = c ^ (1 << x)
                ext[e] = ext.get(e, e) | (1 << x)
        for e, neighborhood in sorted(ext.items()):
            if all(maskset(s) in d for s in combinations(tuple(bits(neighborhood)),r)):
                d = {c for c in d if c & e != e}
                steps += 1
                break
        else:
            return initial, steps, len(d)
    return initial, steps, 0


def main():
    # Lexicographic base order for all sizes of complements of cycles.
    base_count = 0
    for m in range(5,13):
        q = comp_cycle(m)
        for r in range(3,m+1):
            b = generators(q,r)
            assert lq(b,m), (m,r)
            base_count += 1
    print('cycle quotient orders checked:',base_count)
    for r in (3,4):
        q = comp_cycle(9)
        modules = [[0] * s for s in [1,r-1,r-1]*3]
        adj, order = modular_order(q, modules,r,generators(q,r),[[]]*9)
        assert lq(order,len(adj))
        assert all(antineighborhood_has_r(adj,v,r) for v in range(len(adj)))
        initial,steps,left = greedy_disconnected_elimination(adj,r)
        assert left == 0
        print('cactus',r,'n',len(adj),'generators',len(order),'disconnected',initial,'greedy simplicial steps',steps)
    rng = Random(3690)
    accepted = skipped_gap = skipped_order = nongap = internal = 0
    for trial in range(400):
        m = rng.randint(2,5)
        q = graph(m, [(i,j) for i,j in combinations(range(m),2) if rng.getrandbits(1)])
        modules = []
        for i in range(m):
            size = rng.randint(1,4)
            modules.append(graph(size, [(u,v) for u,v in combinations(range(size),2) if rng.getrandbits(1)]))
        r = rng.randint(2,5)
        adj, _, _ = compose(q,modules)
        gs = generators(adj,r)
        if not gapfree(adj,gs):
            skipped_gap += 1
            continue
        base = generators(q,r)
        ins = [generators(g,r) for g in modules]
        if not lq(base,m) or not all(lq(o,len(g)) for o,g in zip(ins,modules)):
            skipped_order += 1
            continue
        adj, order = modular_order(q,modules,r,base,ins)
        assert set(order)==set(gs)
        assert lq(order,len(adj)), (q,modules,r)
        accepted += 1
        if any(ins): internal += 1
        if not gapfree(adj,generators(adj,2)): nongap += 1
    print('modular random accepted:',accepted,'r-gap-free but not gap-free:',nongap,'with internal generators:',internal,'excluded r-gaps:',skipped_gap,'excluded lex quotient/module orders:',skipped_order)


if __name__ == '__main__':
    main()
