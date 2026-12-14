"""Exhaustive induced-subgraph audit, independently of author A58's implementation.
Run Python 3 with NetworkX installed: python verify_ke_deletion29.py.
All order <=7 unlabeled graphs from NetworkX's Graph Atlas are checked.
"""
from functools import lru_cache
import networkx as nx


def audit(g):
    n = len(g)
    allv = (1 << n) - 1
    nb = [sum(1 << v for v in g[u]) for u in range(n)]
    neighbors = [0] * (1 << n)
    indep = [True] * (1 << n)
    for mask in range(1, allv + 1):
        bit = mask & -mask
        u = bit.bit_length() - 1
        rest = mask ^ bit
        neighbors[mask] = neighbors[rest] | nb[u]
        indep[mask] = indep[rest] and not (nb[u] & rest)

    @lru_cache(None)
    def mu(mask):
        if not mask:
            return 0
        bit = mask & -mask
        u = bit.bit_length() - 1
        rest = mask ^ bit
        result = mu(rest)
        candidates = nb[u] & rest
        while candidates:
            mate = candidates & -candidates
            result = max(result, 1 + mu(rest ^ mate))
            candidates ^= mate
        return result

    def submasks(mask):
        s = mask
        while True:
            yield s
            if not s:
                return
            s = (s - 1) & mask

    def invariants(mask):
        i = [s for s in submasks(mask) if indep[s]]
        a = max(s.bit_count() for s in i)
        diff = {s: s.bit_count() - (neighbors[s] & mask).bit_count() for s in i}
        d = max(diff.values())
        c, k, D = mask, mask, 0
        for s in i:
            if s.bit_count() == a:
                c &= s
            if diff[s] == d:
                k &= s
                D |= s
        return a, d, c, k, D

    inv = [invariants(m) for m in range(1 << n)]
    a, d, C, K, D = inv[allv]
    m = mu(allv)
    ND = neighbors[D]
    assert not (C & ND) and not (K & ~C)
    assert D.bit_count() - ND.bit_count() == d
    ke = [h for h in range(1 << n) if inv[h][0] + mu(h) == h.bit_count()]
    best = max(h.bit_count() for h in ke)
    opt = [allv ^ h for h in ke if h.bit_count() == best]
    union, inter = 0, allv
    for X in opt:
        union |= X
        inter &= X
        assert inv[allv ^ X][0] == a
        assert mu(allv ^ X) == a - d
    r = n - best
    assert r == n - 2*a + d
    assert union == allv & ~(C | ND) and inter == 0
    for u in range(n):
        v = 1 << u
        assert inv[allv ^ v][1] == d + bool(v & ND) - bool(v & K)
        forced = n - max(h.bit_count() for h in ke if not (h & v))
        assert forced == r + 2*bool(v & C) + bool(v & ND) - bool(v & K)
    if a + m == n - 1:
        s = n - 2*m
        good = sum(1 for v in range(n) if (allv ^ (1 << v)) in ke)
        assert d in (s, s-1)
        assert good == (s-d)*(n+d-C.bit_count()-D.bit_count())
        return 1, n, len(ke), len(opt)
    return 0, n, len(ke), len(opt)


def main():
    g_list = nx.graph_atlas_g()
    totals = [0, 0, 0, 0]
    for g in g_list:
        vals = audit(g)
        totals = [a + b for a,b in zip(totals, vals)]
    barbell = nx.Graph([(0,1),(1,2),(2,0),(3,4),(4,5),(5,3),(0,3)])
    audit(barbell)
    print(f"PASS: {len(g_list)} graph types; {totals[0]} 1-KE types; "
          f"{totals[1]} forced-vertex checks; {totals[2]} KE induced subsets; "
          f"{totals[3]} optimum deletion sets.")

if __name__ == '__main__':
    main()
