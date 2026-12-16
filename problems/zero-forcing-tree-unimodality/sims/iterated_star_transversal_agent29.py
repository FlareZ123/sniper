#!/usr/bin/env python3
"""Recursive star removal: literal forcing, matroid presentation and purity."""
import argparse
import networkx as nx
from star_residual_transversal_agent29 import forcing, matchable, presentation as one_round


def presentation(T):
    R = T.copy()
    P = [set() for _ in T]
    slot = 0
    while True:
        s = next((v for v in R if sum(R.degree(w) == 1 for w in R[v]) >= 2), None)
        if s is None:
            break
        L = [w for w in R[s] if R.degree(w) == 1]
        P[s].add(slot)
        slot += 1
        for w in R[s]:
            P[w].add(slot)
        slot += 1
        R.remove_nodes_from([s] + L)
    for C in nx.connected_components(R):
        if len(C) > 2:
            return None
        if len(C) == 2:
            for v in C:
                P[v].add(slot)
            slot += 1
    return P


def main(limit):
    totals = [0] * 5
    for n in range(1, limit + 1):
        stats = [0] * 5  # trees, well-forced, additional, masks, nonpure
        ts = [nx.empty_graph(1)] if n == 1 else nx.nonisomorphic_trees(n)
        for T in ts:
            stats[0] += 1
            P = presentation(T)
            adj = [sum(1 << w for w in T[v]) for v in range(n)]
            f = [forcing(adj, m) for m in range(1 << n)]
            stats[3] += len(f)
            sizes = {m.bit_count() for m in range(len(f)) if f[m] and
                     not any(f[m | (1 << v)] for v in range(n) if not m >> v & 1)}
            assert (P is not None) == (len(sizes) == 1), (list(T.edges()), sizes)
            if P is None:
                stats[4] += 1
                continue
            stats[1] += 1
            stats[2] += one_round(T) is None
            for m, z in enumerate(f):
                assert z == matchable(P, m), (list(T.edges()), m, P)
        print(n, *stats, flush=True)
        totals = [a + b for a, b in zip(totals, stats)]
    print('PASS', *totals)


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('limit', type=int, nargs='?', default=12)
    main(p.parse_args().limit)
