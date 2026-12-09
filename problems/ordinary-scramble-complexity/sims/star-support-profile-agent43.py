#!/usr/bin/env python3
"""Independent compressed-deletion oracle for the all-heavy support-profile theorem.
Requires networkx for its graph atlas; no numerical optimization.
"""
import itertools as it
import random
import networkx as nx


def states(n, edges):
    """All center/bundle deletions; each bitset records actual surviving supports."""
    N = 1 << n
    m = len(edges)
    edge_masks = [(1 << a) | (1 << b) for a, b in edges]
    result = []
    for J in range(1 << m):
        adj = [0] * n
        for i, (a, b) in enumerate(edges):
            if not (J >> i & 1):
                adj[a] |= 1 << b
                adj[b] |= 1 << a
        row = []
        for D in range(N):
            left = (N - 1) ^ D
            out = 0
            while left:
                C = left & -left
                pending = C
                B = C
                while pending:
                    v = (pending & -pending).bit_length() - 1
                    pending &= pending - 1
                    B |= adj[v]
                    new = adj[v] & left & ~C
                    C |= new
                    pending |= new
                left &= ~C
                if B.bit_count() >= 2:
                    out |= 1 << B
            for i, e in enumerate(edge_masks):
                if J >> i & 1 == 0 and D & e == e:
                    out |= 1 << e
            row.append(out)
        result.append(row)
    return result


def compatible(n, shores):
    return sum(1 << B for B in range(1 << n)
               if B.bit_count() >= 2 and all(B & A for A in shores))


def oracle(n, edges, support, weights):
    costs = [sum(w for i, w in enumerate(weights) if J >> i & 1)
             for J in range(1 << len(edges))]
    best = {}
    inf = n + sum(weights) + 1
    for J, row in enumerate(support):
        for D, masks in enumerate(row):
            c = costs[J] + D.bit_count()
            if c < best.get(masks, inf):
                best[masks] = c
    return costs, sorted((c, masks) for masks, c in best.items())


def check_family(n, edges, support, fam, data):
    em = [(1 << a) | (1 << b) for a, b in edges]
    F = sum(1 << i for i, e in enumerate(em) if fam >> e & 1)
    costs, order = data
    # Unrestricted full enumeration: do not impose F or replace bundle deletions.
    exact = next(c for c, masks in order if not masks & fam)
    residual = min(D.bit_count() for D, masks in enumerate(support[F])
                   if not masks & fam)
    assert exact == costs[F] + residual, (n, edges, F, exact, residual)
    return exact, F, residual


def upper_closed(n, seeds):
    return sum(1 << B for B in range(1 << n)
               if B.bit_count() >= 2 and any(B & s == s for s in seeds))


def exhaustive_orientation_families(n, edges):
    full = (1 << n) - 1
    cuts = [(A, sum(bool(A >> a & 1) != bool(A >> b & 1) for a, b in edges))
            for A in range(1, full) if A & 1]
    maxdeg = max(sum(v in e for e in edges) for v in range(n))
    # Singleton shores forbidden; every other cut orientation is unrestricted.
    fams = set()
    for cutoff in range(maxdeg, max(c for _, c in cuts) + 1):
        fixed, free = [], []
        for A, c in cuts:
            if c > cutoff:
                continue
            B = full ^ A
            if A.bit_count() == 1:
                fixed.append(B)
            elif B.bit_count() == 1:
                fixed.append(A)
            else:
                free.append((A, B))
        for choice in it.product(*free):
            fams.add(compatible(n, fixed + list(choice)))
    return fams


def check_upper_hitter(n, edges, support, fam, p):
    """Independent exact center states, not local-hitter construction."""
    em = [(1 << a) | (1 << b) for a, b in edges]
    F = sum(1 << i for i, e in enumerate(em) if fam >> e & 1)
    d = max(sum(v in e for e in edges) for v in range(n))
    if d < 3:
        return 0
    assert all(em[i] & em[j] for i, j in it.combinations(
        [i for i in range(len(edges)) if F >> i & 1], 2))
    h = min(D.bit_count() for D, masks in enumerate(support[F]) if not masks & fam)
    assert p * F.bit_count() + h <= max(n, p * d + d), (n, edges, F, h, p)
    return 1


def run():
    rng = random.Random(4312026)
    graph_count = fam_count = comparisons = upper_count = 0
    for G in nx.graph_atlas_g():
        n = len(G)
        if n < 2 or n > 6 or not nx.is_connected(G):
            continue
        edges = sorted(tuple(sorted(e)) for e in G.edges())
        if len(edges) > (10 if n <= 5 else 8):
            continue
        support = states(n, edges)
        graph_count += 1
        families = set()
        if n <= 5:
            families.update(exhaustive_orientation_families(n, edges))
        for _ in range(24):
            seeds = [rng.randrange(1, 1 << n) for __ in range(rng.randrange(1, 6))]
            seeds = [s for s in seeds if s.bit_count() >= 2]
            families.add(upper_closed(n, seeds))
        # Every intersecting pair family F gives the weakest family of shores
        # at a cutoff where every adjacent-pair cut is cheap.
        full = (1 << n) - 1
        em = [(1 << a) | (1 << b) for a, b in edges]
        for F in range(1 << len(edges)):
            selected = [e for i, e in enumerate(em) if F >> i & 1]
            if any(not a & b for a, b in it.combinations(selected, 2)):
                continue
            shores = [full ^ (1 << v) for v in range(n)]
            shores += [e if F >> i & 1 else full ^ e for i, e in enumerate(em)]
            fam = compatible(n, shores)
            families.add(fam)
            for p in (2, 3, 5):
                upper_count += check_upper_hitter(n, edges, support, fam, p)
        oracles = [oracle(n, edges, support, weights)
                   for weights in ([2]*len(edges), [3]*len(edges),
                                   [rng.randrange(2, 7) for _ in edges])]
        for fam in families:
            fam_count += 1
            for data in oracles:
                check_family(n, edges, support, fam, data)
                comparisons += 1
    print('PASS', graph_count, 'graphs;', fam_count, 'families;', comparisons,
          'full deletion/formula comparisons;', upper_count, 'local-hitter bounds')


if __name__ == '__main__':
    run()
