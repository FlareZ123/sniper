#!/usr/bin/env python3
"""Independent small-order audit of complement-terminal Theorems A and B.

Standard library only. Enumerates every labelled simple graph through order 6,
all admissible k, and the r=2,k=1 near-boundary family at order 7.
"""
from itertools import combinations
from collections import Counter


def graph_from_mask(n, mask):
    g = [0] * n
    bit = 0
    for u in range(n):
        for v in range(u + 1, n):
            if (mask >> bit) & 1:
                g[u] |= 1 << v
                g[v] |= 1 << u
            bit += 1
    full = (1 << n) - 1
    f = [full ^ (1 << v) ^ g[v] for v in range(n)]
    return g, f


def has_witness(n, g, f, k):
    r = max((x.bit_count() for x in f), default=0)
    full = (1 << n) - 1
    for t in range(1, min(r, n - k - 1) + 1):
        for w_tuple in combinations(range(n), k + t):
            w = sum(1 << v for v in w_tuple)
            outside = full ^ w
            ok = True
            for v in range(n):
                if (outside >> v) & 1:
                    if (f[v] & w).bit_count() < t:
                        ok = False
                        break
                elif not (g[v] & outside):
                    ok = False
                    break
            if ok:
                return True
    return False


def domination_number(n, f):
    full = (1 << n) - 1
    for size in range(1, n + 1):
        for vertices in combinations(range(n), size):
            s = sum(1 << v for v in vertices)
            covered = s
            for v in vertices:
                covered |= f[v]
            if covered == full:
                return size
    return n


def has_efficient_dominating_set(n, f, r, k):
    for vertices in combinations(range(n), k + 1):
        s = sum(1 << v for v in vertices)
        if any(f[v] & s for v in vertices):
            continue
        if any(f[v].bit_count() != r for v in vertices):
            continue
        if all((f[v] & s).bit_count() == 1
               for v in range(n) if not ((s >> v) & 1)):
            return True
    return False


def is_c4_free(n, f):
    # A (not necessarily induced) C4 exists iff two vertices have two common neighbors.
    return all((f[u] & f[v]).bit_count() <= 1
               for u, v in combinations(range(n), 2))


def audit_orders_2_to_6():
    counts = Counter()
    graph_count = 0
    for n in range(2, 7):
        edge_count = n * (n - 1) // 2
        for mask in range(1 << edge_count):
            graph_count += 1
            g, f = graph_from_mask(n, mask)
            max_g = max(x.bit_count() for x in g)
            min_g = min(x.bit_count() for x in g)
            r = max(x.bit_count() for x in f)
            for k in range(1, max_g + 1):
                witness = has_witness(n, g, f, k)
                if r == 0:
                    assert not witness, (n, mask, k, "r=0")
                    counts["r0"] += 1
                if n > (r + 1) * (k + 1):
                    assert not witness, (n, mask, k, "barrier")
                    counts["barrier"] += 1
                if r >= 1 and n == (r + 1) * (k + 1):
                    efficient = has_efficient_dominating_set(n, f, r, k)
                    assert witness == efficient, (n, mask, k, witness, efficient, "boundary")
                    counts["boundary"] += 1
                if min_g > k and is_c4_free(n, f):
                    gamma_f = domination_number(n, f)
                    assert witness == (gamma_f <= k + 1), (n, mask, k, witness, gamma_f, "C4-free")
                    counts["C4-free"] += 1
    return graph_count, counts


def audit_near_boundary_r2_k1_n7():
    n, k, r = 7, 1, 2
    checked = 0
    edge_count = n * (n - 1) // 2
    for mask in range(1 << edge_count):
        g, f = graph_from_mask(n, mask)
        if max(x.bit_count() for x in f) != r:
            continue
        witness = has_witness(n, g, f, k)
        gamma_f = domination_number(n, f)
        assert witness == (gamma_f <= k + 1), (mask, witness, gamma_f)
        checked += 1
    return checked


if __name__ == "__main__":
    graph_count, counts = audit_orders_2_to_6()
    near = audit_near_boundary_r2_k1_n7()
    print(f"labelled graphs, orders 2..6: {graph_count}")
    print("Theorem A checks:", {k: counts[k] for k in ("r0", "barrier", "boundary")})
    print(f"Theorem B C4-free (G,k) checks: {counts['C4-free']}")
    print(f"near-boundary r=2,k=1,n=7 checks: {near}")
    print("PASS")
