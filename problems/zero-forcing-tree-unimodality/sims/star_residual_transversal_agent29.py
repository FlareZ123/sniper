#!/usr/bin/env python3
"""Literal ordinary zero-forcing vs star-residual transversal representation."""
import argparse
import networkx as nx


def presentation(T):
    n = len(T)
    S = {v for v in T if sum(T.degree(w) == 1 for w in T[v]) >= 2}
    leaves = {v: {w for w in T[v] if T.degree(w) == 1} for v in S}
    R = set(T) - S - set().union(*leaves.values())
    P = [set() for _ in range(n)]
    nextslot = 0

    def slot(vertices):
        nonlocal nextslot
        for v in vertices:
            P[v].add(nextslot)
        nextslot += 1

    # Each support gets a free slot for itself, and an outgoing capacity slot.
    # The latter can accommodate a white adjacent leaf or an eligible residual demand.
    donor = {}
    for s in sorted(S):
        slot([s])
        donor[s] = nextslot
        slot(leaves[s])

    def add_donors(v, eligible):
        P[v].update(donor[s] for w in eligible for s in T[w] if s in S)

    for C in nx.connected_components(T.subgraph(R)):
        C = sorted(C)
        if len(C) == 1:
            add_donors(C[0], C)
        elif len(C) == 2:
            slot(C)
            for v in C:
                add_donors(v, C)
        else:
            centers = [v for v in C if sum(w in C for w in T[v]) == len(C)-1]
            if not centers:
                return None
            c = centers[0]
            slot([c])
            E = [v for v in C if v != c]
            slot(E)
            for v in E:
                add_donors(v, [v])
    return P


def matchable(P, mask):
    matched = {}
    def augment(v, seen):
        for s in P[v]:
            if s in seen:
                continue
            seen.add(s)
            if s not in matched or augment(matched[s], seen):
                matched[s] = v
                return True
        return False
    return all(augment(v, set()) for v in range(len(P)) if mask >> v & 1)


def forcing(adj, mask):
    # mask is white. Monotonicity permits arbitrary legal force order.
    while mask:
        for v, nbrs in enumerate(adj):
            if mask >> v & 1:
                continue
            q = mask & nbrs
            if q and not (q & (q - 1)):
                mask ^= q
                break
        else:
            return False
    return True


def main(limit):
    total = masks = eligible = 0
    maxdiam = 0
    for n in range(1, limit + 1):
        ts = [nx.empty_graph(1)] if n == 1 else nx.nonisomorphic_trees(n)
        nt = ne = nm = nd = 0
        for T in ts:
            nt += 1
            P = presentation(T)
            if P is None:
                continue
            ne += 1
            d = nx.diameter(T)
            nd = max(nd, d)
            adj = [sum(1 << w for w in T[v]) for v in range(n)]
            for mask in range(1 << n):
                assert forcing(adj, mask) == matchable(P, mask), (T.edges(), mask, P)
                nm += 1
        total += nt
        eligible += ne
        masks += nm
        maxdiam = max(maxdiam, nd)
        print(n, nt, ne, nm, nd, flush=True)
    print('PASS', total, eligible, masks, maxdiam)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('limit', type=int, nargs='?', default=12)
    main(parser.parse_args().limit)
