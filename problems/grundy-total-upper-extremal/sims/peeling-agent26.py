"""Exact regression for Grundy total domination peeling criteria.
Requires networkx for its graph atlas; all calculations use integer masks.
Run: python peeling-agent26.py
"""
from functools import lru_cache
from itertools import combinations
import networkx as nx

def neighborhoods(g):
    return tuple(sum(1 << j for j in g[i]) for i in range(len(g)))

def peel(masks, covered):
    while True:
        one = next((r & ~covered for r in masks
                    if (r & ~covered).bit_count() == 1), 0)
        if not one:
            return covered
        covered |= one

def exact(masks):
    full = (1 << len(masks)) - 1
    @lru_cache(None)
    def dp(covered):
        if covered == full:
            return 0
        return 1 + max(dp(covered | r) for r in masks if r & ~covered)
    return dp(0)

def within(masks, slack):
    n = len(masks)
    full = (1 << n) - 1
    delta = min(r.bit_count() for r in masks)
    for r in masks:
        budget = slack - (r.bit_count() - delta)
        if budget < 0:
            continue
        outside = [i for i in range(n) if not (r >> i) & 1]
        for k in range(min(budget, len(outside)) + 1):
            for extra in combinations(outside, k):
                b = r | sum(1 << i for i in extra)
                if peel(masks, b) == full:
                    return True
    return False

def dense_classification(g):
    n = len(g)
    delta = min(dict(g.degree()).values())
    k = n - delta
    if k == 1:
        return True
    if k == 2:
        return False
    if k == 3:
        h = nx.complement(g)
        return any(len(c) >= 3 and not (len(c) == 3 and h.subgraph(c).number_of_edges() == 3)
                   for c in nx.connected_components(h))
    return None

def main():
    count = slack_count = dense_count = positive_count = 0
    for g in nx.graph_atlas_g():
        if len(g) < 2 or min(dict(g.degree()).values()) == 0:
            continue
        masks = neighborhoods(g)
        n = len(g)
        delta = min(r.bit_count() for r in masks)
        optimum = exact(masks)
        for slack in range(n - delta + 1):
            assert within(masks, slack) == (optimum >= n - delta + 1 - slack), (g, slack)
            slack_count += 1
        equality = optimum == n - delta + 1
        positive_count += equality
        dense = dense_classification(g)
        if dense is not None:
            assert dense == equality
            dense_count += 1
        if delta >= 2 and (nx.is_bipartite(g) or not nx.is_connected(g)):
            assert not equality
        if delta >= 3 and all(len(set(g[u]) & set(g[v])) <= 1 for u, v in combinations(g, 2)):
            assert optimum <= n - 2*delta + 3
        count += 1
    regular_count = 0
    for n in range(2, 71):
        for d in range(1, n):
            if (n - d) % 2 != 1:
                continue
            a = (n - d + 1) // 2
            masks = tuple(sum(1 << ((v + t) % n) for t in range(a, a+d)) for v in range(n))
            assert all(r.bit_count() == d for r in masks)
            assert all(((masks[i] >> j) & 1) == ((masks[j] >> i) & 1) for i in range(n) for j in range(n))
            assert all(not ((masks[i] >> i) & 1) for i in range(n))
            assert peel(masks, masks[0]) == (1 << n) - 1
            regular_count += 1
    print(f'{count} atlas graphs, {positive_count} equality graphs, {slack_count} deficit tests, {dense_count} dense classification tests, {regular_count} regular constructions: PASS')

if __name__ == '__main__':
    main()
