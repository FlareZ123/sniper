#!/usr/bin/env python3
"""Exact finite regression for radius-two subcubic strong coloring.

Uses networkx's Graph Atlas (one representative of each unlabeled graph
on at most seven vertices); all edge orientations, no random sampling.
The theorem is proved separately, not inferred from this census.
"""
from functools import lru_cache
from itertools import product
import networkx as nx


def arcs(n, edges, direction):
    out = [0] * n
    inc = [0] * n
    for (u, v), d in zip(edges, direction):
        if d:
            u, v = v, u
        out[u] |= 1 << v
        inc[v] |= 1 << u
    return out, inc


def vertices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def support(u, rem, adj, allv):
    reach = adj[u]
    for z in vertices(reach & (allv ^ rem)):
        reach |= adj[z]
    return reach & rem & ~(1 << u)


def optimal_width(n, out, inc, two_sided):
    allv = (1 << n) - 1
    @lru_cache(None)
    def dp(rem):
        if not rem:
            return 0
        ans = n
        for u in vertices(rem):
            nbr = support(u, rem, out, allv)
            if two_sided:
                nbr |= support(u, rem, inc, allv)
            deg = nbr.bit_count()
            if deg < ans:
                ans = min(ans, max(deg, dp(rem ^ (1 << u))))
                if ans == 0:
                    break
        return ans
    return dp(allv)


def greedy_width_one(n, out):
    allv = (1 << n) - 1
    rem = allv
    while rem:
        eligible = [u for u in vertices(rem)
                    if support(u, rem, out, allv).bit_count() <= 1]
        if not eligible:
            return False
        rem ^= 1 << eligible[0]
    return True


def predicted(graph):
    cubic_bip = any(nx.is_bipartite(graph.subgraph(c))
                    and all(graph.degree(v) == 3 for v in c)
                    for c in nx.connected_components(graph))
    cubic = any(all(graph.degree(v) == 3 for v in c)
                for c in nx.connected_components(graph))
    cyclic = not nx.is_forest(graph)
    return (3 if cubic_bip else 2 if cyclic else 1), cubic


def main():
    ngraphs = norient = n_cubic = n_cubic_bip = 0
    rows = {}
    for g in nx.graph_atlas_g():
        n = len(g)
        if n == 0 or max(dict(g.degree()).values()) > 3:
            continue
        edges = sorted(tuple(sorted(e)) for e in g.edges())
        p_pred, cubic = predicted(g)
        p = t = 0
        for d in product((0, 1), repeat=len(edges)):
            out, inc = arcs(n, edges, d)
            pw = optimal_width(n, out, inc, False)
            tw = optimal_width(n, out, inc, True)
            assert greedy_width_one(n, out) == (pw <= 1), (edges, d)
            assert pw <= 2 and tw <= 3, (edges, d, pw, tw)
            p, t = max(p, pw + 1), max(t, tw + 1)
            norient += 1
        assert p == p_pred, (edges, p, p_pred)
        assert t <= 2 * p, (edges, p, t)
        if cubic:
            assert t == 4, (edges, t)
        ngraphs += 1
        n_cubic += cubic
        n_cubic_bip += p == 3
        rows[n] = rows.get(n, 0) + 1
    assert (ngraphs, norient, n_cubic, n_cubic_bip) == (253, 34023, 12, 2)
    print('PASS: graphs', ngraphs, 'orientations', norient,
          'cubic-component graphs', n_cubic, 'cubic-bipartite-component graphs', n_cubic_bip)
    print('graphs by n:', sorted(rows.items()))


if __name__ == '__main__':
    main()
