#!/usr/bin/env python3
"""Finite diagnostics (NetworkX 3.6.1), independent of the analytic proof."""
from collections import Counter
from functools import lru_cache
import networkx as nx

def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit

def params(a):
    n = len(a)
    full = (1 << n) - 1
    gd = gc = n
    for mask in range(1, full + 1):
        k = mask.bit_count()
        if k >= gc:
            continue
        reached = mask
        for v in bits(mask):
            reached |= a[v]
        if reached != full:
            continue
        gd = min(gd, k)
        if all((a[v] & ~mask).bit_count() != 1 for v in bits(mask)):
            gc = k
    return gd, gc

def decompositions(a):
    n = len(a)
    full = (1 << n) - 1
    @lru_cache(None)
    def ctype(mask):
        """0 invalid, 1 good, 2 bad minimal DD2 tree component."""
        n0 = mask.bit_count()
        if n0 < 3:
            return 0
        degree = {v: (a[v] & mask).bit_count() for v in bits(mask)}
        if sum(degree.values()) != 2 * (n0 - 1):
            return 0
        if max(degree.values()) == n0 - 1:
            return 1
        side = 0
        todo = mask & -mask
        seen = todo
        while todo:
            side |= todo
            nxt = 0
            for v in bits(todo):
                nxt |= a[v] & mask
            seen |= nxt
            todo = 0
            for v in bits(nxt):
                todo |= a[v] & mask & ~seen
            seen |= todo
        for sub in (side, mask ^ side):
            if any(degree[v] != 2 for v in bits(sub)):
                continue
            base = mask ^ sub
            adj = {v: [] for v in bits(base)}
            for v in bits(sub):
                x, y = bits(a[v] & mask)
                adj[x].append(y)
                adj[y].append(x)
            core = [v for v in adj if len(adj[v]) > 1]
            if all(any(len(adj[y]) == 1 for y in adj[v]) for v in core):
                return 1 if len(core) <= 2 else 2
        return 0
    @lru_cache(None)
    def flags(rem):
        if not rem:
            return 1
        seed = rem & -rem
        result = 0
        sub = rem
        while sub:
            if sub & seed:
                t = ctype(sub)
                if t:
                    rest = flags(rem ^ sub)
                    if rest:
                        result |= rest if t == 1 else 2
                    if result == 3:
                        break
            sub = (sub - 1) & rem
        return result
    return flags(full)

def packing(a):
    n = len(a)
    closed = [v | (1 << i) for i, v in enumerate(a)]
    best = 0
    for mask in range(1, 1 << n):
        k = mask.bit_count()
        if k <= best:
            continue
        used = 0
        for v in bits(mask):
            if used & closed[v]:
                break
            used |= closed[v]
        else:
            best = k
    return best

def adjacency(g):
    return [sum(1 << j for j in g[i]) for i in range(len(g))]

def main():
    import argparse
    p = argparse.ArgumentParser()
    p.add_argument('--max-n', type=int, default=12)
    args = p.parse_args()
    edges = [(0,1),(1,2),(2,3),(3,4),(3,5),(0,6),
             (6,7),(7,8),(8,9),(0,10),(10,11)]
    w = nx.Graph(edges)
    assert nx.is_tree(w)
    a = adjacency(w)
    assert params(a) == (4,5)
    assert decompositions(a) == 1
    assert packing(a) == 4
    print('Witness: gamma=4, gamma_cer=5, good decomposition only')
    total = 0
    for n in range(3, args.max_n + 1):
        count = Counter()
        for g in nx.nonisomorphic_trees(n):
            a = adjacency(g)
            gd, gc = params(a)
            flag = decompositions(a)
            assert packing(a) == gd
            assert gd != gc or flag & 1
            count[(gd == gc, bool(flag & 1), bool(flag & 2))] += 1
        total += sum(count.values())
        print(n, sorted(count.items()), flush=True)
    print('Total nonisomorphic trees:', total)
if __name__ == '__main__':
    main()
