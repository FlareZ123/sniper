#!/usr/bin/env python3
"""Exact small-graph checks for the one-toggle connectivity transfer theorem.

The theorem: if G is finite induced-H-saturated, every pair of vertices of G
lies in an induced copy of one graph H with one pair toggled.  Therefore the
minimum vertex/edge connectivity of the one-toggle deck lower-bounds the
corresponding connectivity of G; if all deck members are connected, the
maximum deck diameter upper-bounds diam(G).

The exhaustive sweep is finite evidence only.  The bull search through order
6 is a regression, not a proof of its known nonexistence theorem.
"""
from itertools import combinations, permutations
from math import comb


def pairs(n):
    return [(i, j) for i in range(n) for j in range(i + 1, n)]


def full_mask(n):
    return (1 << comb(n, 2)) - 1


def bit_index(n):
    return {(i, j): k for k, (i, j) in enumerate(pairs(n))}


def induced_mask(mask, n, vertices, indices=None):
    if indices is None:
        indices = bit_index(n)
    out = 0
    k = 0
    for a, b in combinations(vertices, 2):
        if (mask >> indices[(min(a, b), max(a, b))]) & 1:
            out |= 1 << k
        k += 1
    return out


def canonical_table(h):
    ps = pairs(h)
    index = bit_index(h)
    perms = list(permutations(range(h)))
    table = [0] * (1 << len(ps))
    for mask in range(len(table)):
        best = mask
        for p in perms:
            moved = 0
            for k, (i, j) in enumerate(ps):
                if (mask >> k) & 1:
                    a, b = sorted((p[i], p[j]))
                    moved |= 1 << index[(a, b)]
            best = min(best, moved)
        table[mask] = best
    return table


def contains_induced(mask, n, h, hcanon, canon, indices=None):
    if n < h:
        return False
    if indices is None:
        indices = bit_index(n)
    return any(canon[induced_mask(mask, n, vs, indices)] == hcanon
               for vs in combinations(range(n), h))


def toggled_copy_with_pair(mask, n, h, hcanon, canon, x, y, indices):
    toggled = mask ^ (1 << indices[(min(x, y), max(x, y))])
    rest = [v for v in range(n) if v != x and v != y]
    for extra in combinations(rest, h - 2):
        vertices = tuple(sorted((x, y) + extra))
        if canon[induced_mask(toggled, n, vertices, indices)] == hcanon:
            return True
    return False


def is_saturated(mask, n, h, hcanon, canon, indices=None):
    if indices is None:
        indices = bit_index(n)
    if contains_induced(mask, n, h, hcanon, canon, indices):
        return False
    return all(toggled_copy_with_pair(mask, n, h, hcanon, canon, x, y, indices)
               for x, y in pairs(n))


def edge_connectivity(mask, n):
    ps = pairs(n)
    best = comb(n, 2)
    for side in range(1, (1 << n) - 1):
        cut = sum(1 for k, (i, j) in enumerate(ps)
                  if ((side >> i) ^ (side >> j)) & 1 and ((mask >> k) & 1))
        best = min(best, cut)
    return best


def connected(mask, n, vertices=None):
    if vertices is None:
        vertices = tuple(range(n))
    if len(vertices) <= 1:
        return True
    idx = bit_index(n)
    seen = {vertices[0]}
    stack = [vertices[0]]
    while stack:
        u = stack.pop()
        for v in vertices:
            if v not in seen and u != v and ((mask >> idx[(min(u, v), max(u, v))]) & 1):
                seen.add(v)
                stack.append(v)
    return len(seen) == len(vertices)


def vertex_connectivity(mask, n):
    if not connected(mask, n):
        return 0
    for k in range(1, n - 1):
        for removed in combinations(range(n), k):
            rem = set(removed)
            keep = tuple(v for v in range(n) if v not in rem)
            if not connected(mask, n, keep):
                return k
    return n - 1


def diameter(mask, n):
    if not connected(mask, n):
        return None
    idx = bit_index(n)
    answer = 0
    for start in range(n):
        dist = {start: 0}
        queue = [start]
        for u in queue:
            for v in range(n):
                if v not in dist and u != v and ((mask >> idx[(min(u, v), max(u, v))]) & 1):
                    dist[v] = dist[u] + 1
                    queue.append(v)
        answer = max(answer, max(dist.values()))
    return answer


def deck_parameters(mask, h):
    deck = [mask ^ (1 << k) for k in range(comb(h, 2))]
    kappas = [vertex_connectivity(t, h) for t in deck]
    lambdas = [edge_connectivity(t, h) for t in deck]
    diameters = [diameter(t, h) for t in deck]
    return (min(kappas), min(lambdas),
            max(diameters) if all(d is not None for d in diameters) else None)


def bull_mask():
    ps = pairs(5)
    edges = {(0, 1), (0, 2), (1, 2), (0, 3), (1, 4)}
    return sum(1 << k for k, p in enumerate(ps) if p in edges)


def exhaustive_small():
    checked = 0
    saturated = 0
    for h in (3, 4):
        canon = canonical_table(h)
        full_h = full_mask(h)
        for H in range(1, full_h):
            kappa1, lambda1, diam1 = deck_parameters(H, h)
            Hbar = full_h ^ H
            kappa1_bar, lambda1_bar, diam1_bar = deck_parameters(Hbar, h)
            hcanon = canon[H]
            for n in range(h, 6):
                indices = bit_index(n)
                full_g = full_mask(n)
                for G in range(1 << comb(n, 2)):
                    checked += 1
                    if not is_saturated(G, n, h, hcanon, canon, indices):
                        continue
                    saturated += 1
                    Gbar = full_g ^ G
                    assert vertex_connectivity(G, n) >= kappa1
                    assert edge_connectivity(G, n) >= lambda1
                    assert vertex_connectivity(Gbar, n) >= kappa1_bar
                    assert edge_connectivity(Gbar, n) >= lambda1_bar
                    if diam1 is not None:
                        assert diameter(G, n) <= diam1
                    if diam1_bar is not None:
                        assert diameter(Gbar, n) <= diam1_bar
    return checked, saturated


def positive_regression():
    h = 5
    full = full_mask(h)
    ps = pairs(h)
    H = full ^ (1 << ps.index((0, 1)))  # K5 minus one edge
    G = full                              # K5
    canon = canonical_table(h)
    assert is_saturated(G, h, h, canon[H], canon)
    kappa1, lambda1, diam1 = deck_parameters(H, h)
    assert (kappa1, lambda1, diam1) == (2, 2, 2)
    assert vertex_connectivity(G, h) >= kappa1
    assert edge_connectivity(G, h) >= lambda1
    return kappa1, lambda1, diam1


def bull_regression():
    h = 5
    H = bull_mask()
    canon = canonical_table(h)
    hcanon = canon[H]
    checked = 0
    hosts = []
    for n in (5, 6):
        indices = bit_index(n)
        for G in range(1 << comb(n, 2)):
            checked += 1
            if is_saturated(G, n, h, hcanon, canon, indices):
                hosts.append((n, G))
    assert not hosts
    return checked


if __name__ == "__main__":
    checked, saturated = exhaustive_small()
    print(f"small exhaustive sweep: {checked} labelled (H,G) pairs; {saturated} saturated hosts")
    print(f"K5-e / K5 positive regression: deck parameters={positive_regression()}")
    print(f"bull regression: no hosts among {bull_regression()} labelled hosts of orders 5 and 6")
