#!/usr/bin/env python3
"""Exhaustive small-graph diagnostics of the analytic ordered-private-neighbor theorem."""
from itertools import combinations


def degeneracy(adj):
    n = len(adj)
    live = (1 << n) - 1
    order = []
    d = 0
    while live:
        v = min((v for v in range(n) if live >> v & 1),
                key=lambda v: ((adj[v] & live).bit_count(), v))
        d = max(d, (adj[v] & live).bit_count())
        order.append(v)
        live ^= 1 << v
    return d, order


def separation(adj):
    gaps = [(i,j) for i,j in combinations(range(len(adj)),2) if not (adj[i] >> j & 1)]
    if not gaps:
        return None
    return min(max((adj[i] & ~adj[j]).bit_count(), (adj[j] & ~adj[i]).bit_count())
               for i,j in gaps)


def first_gap(adj, order):
    # First later endpoint, then first earlier endpoint.
    for j,b in enumerate(order):
        for i,a in enumerate(order[:j]):
            if not (adj[a] >> b & 1):
                mask_a = sum(1 << x for x in order[i+1:])
                mask_b = sum(1 << x for x in order[j+1:])
                assert not (adj[a] & ~adj[b] & ~mask_a)
                assert not (adj[b] & ~adj[a] & ~mask_b)
                return a,b
    return None


def exhaustive():
    checked = 0
    for n in range(2,7):
        pairs = list(combinations(range(n),2))
        for mask in range(1 << len(pairs)):
            adj = [0]*n
            for e,(i,j) in enumerate(pairs):
                if mask >> e & 1:
                    adj[i] |= 1 << j
                    adj[j] |= 1 << i
            k = separation(adj)
            if k is None:
                continue
            d, order = degeneracy(adj)
            first_gap(adj, order)
            assert k <= d
            checked += 1
    print(f"PASS {checked} noncomplete labeled graphs through order 6")


def sharp():
    # Two disjoint (k+1)-cliques show sharpness for the directed-difference
    # property alone, NOT for independent private sets or C_t saturation.
    for k in range(1,21):
        m = k+1
        adj = []
        for v in range(2*m):
            block = ((1<<m)-1) << ((v//m)*m)
            adj.append(block ^ (1<<v))
        assert separation(adj) == degeneracy(adj)[0] == k
    print('PASS 20 sharp directed-difference examples')

if __name__ == '__main__':
    exhaustive()
    sharp()
