"""Standalone exact certificate for the edge-wing theorem (Python 3.10+)."""
from itertools import combinations


def vertices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def adjacency(n, edges):
    a = [0] * n
    for u, v in edges:
        a[u] |= 1 << v
        a[v] |= 1 << u
    return tuple(a)


def wings(n, edges):
    edges = list(edges)
    grown = edges[:]
    for i, (u, v) in enumerate(edges):
        b, p, q = range(n + 3*i, n + 3*i + 3)
        grown += [(u,b), (v,b), (u,p), (b,p), (v,q), (b,q)]
    return adjacency(n + 3*len(edges), grown)


def components(a, white):
    while white:
        comp = front = white & -white
        while front:
            nbr = 0
            for u in vertices(front):
                nbr |= a[u]
            front = nbr & white & ~comp
            comp |= front
        yield comp
        white ^= comp


def closure(a, blue):
    full = (1 << len(a)) - 1
    while True:
        add = 0
        for c in components(a, full ^ blue):
            for u in vertices(blue):
                w = a[u] & c
                if w and not w & (w - 1):
                    add |= w
        if not add:
            return blue
        blue |= add


def masks(n, k):
    for t in combinations(range(n), k):
        yield sum(1 << x for x in t)


def min_force(a):
    full = (1 << len(a)) - 1
    for k in range(len(a) + 1):
        for s in masks(len(a), k):
            if closure(a, s) == full:
                return k, s
    raise AssertionError


def literal_forts(a):
    full = (1 << len(a)) - 1
    out = []
    for f in range(1, full + 1):
        if any((a[u] & f).bit_count() == 1 for u in vertices(full ^ f)):
            continue
        if next(components(a, f)) == f:
            out.append(f)
    return out


def fort_ir(forts, s):
    return all(any(f & s == 1 << u for f in forts) for u in vertices(s))


def replay():
    cores = total_forts = checked_sets = 0
    for n in range(1, 5):
        poss = list(combinations(range(n), 2))
        for m in range(min(3, len(poss)) + 1):
            for edges in combinations(poss, m):
                h = adjacency(n, edges)
                g = wings(n, edges)
                full = (1 << len(g)) - 1
                core = (1 << n) - 1
                zh, th = min_force(h)
                zg, _ = min_force(g)
                assert zg == m + zh, (n, edges, zg, zh)
                bseeds = sum(1 << (n + 3*i) for i in range(m))
                assert closure(g, th | bseeds) == full
                forts = literal_forts(g)
                assert not any(all(s & f for f in forts) for s in masks(len(g), zg - 1))
                assert all((th | bseeds) & f for f in forts)
                assert fort_ir(forts, core)
                for x in vertices(full ^ core):
                    assert not fort_ir(forts, core | (1 << x))
                for s in [core] + [core | (1 << x) for x in vertices(full ^ core)]:
                    assert fort_ir(forts, s) == all(not closure(g, s ^ (1 << u)) & (1 << u)
                                                     for u in vertices(s))
                    checked_sets += 1
                cores += 1
                total_forts += len(forts)
    families = 0
    for n in range(2, 26):
        for edges in [list(combinations(range(n), 2)),
                      [(0,1)] + [(u,v) for u in (0,1) for v in range(2,n)]]:
            g = wings(n, edges)
            core = (1 << n) - 1
            full = (1 << len(g)) - 1
            assert all(not closure(g, core ^ (1 << u)) & (1 << u) for u in range(n))
            for i, (u,v) in enumerate(edges):
                for j, omitted in [(0,v), (1,v), (2,u)]:
                    x = n + 3*i + j
                    assert closure(g, (core ^ (1 << omitted)) | (1 << x)) & (1 << omitted)
            th = (1 << (n-1)) - 1 if len(edges) == n*(n-1)//2 else 3
            bseeds = sum(1 << (n + 3*i) for i in range(len(edges)))
            assert closure(g, th | bseeds) == full
            families += 1
    print('PASS:', cores, 'small cores;', total_forts, 'literal forts;', checked_sets,
          'privacy checks;', families, 'family members')


if __name__ == '__main__':
    replay()
