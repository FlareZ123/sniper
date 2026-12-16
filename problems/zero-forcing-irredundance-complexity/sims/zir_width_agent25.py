#!/usr/bin/env python3
"""Exact small-graph test of the maximal-ZIr width theorem.
Run: python3 zir_width_agent25.py (requires networkx for Graph Atlas).
The theorem is analytic; this is only an independent finite diagnostic.
"""
import itertools
import random
import networkx as nx


def bits(x):
    while x:
        a = x & -x
        yield a.bit_length()-1
        x ^= a


def boundary(A, prefix, full):
    return sum(bool(A[v] & (full ^ prefix)) for v in bits(prefix))


def check(A):
    n = len(A)
    full = (1 << n)-1
    cl = list(range(full+1))
    for mask in range(full, -1, -1):
        for v in bits(mask):
            white = A[v] & (full ^ mask)
            if white and white & (white-1) == 0:
                cl[mask] = cl[mask | white]
                break
    ir = [all(not (cl[mask ^ (1 << v)] & (1 << v))
              for v in bits(mask)) for mask in range(full+1)]
    pw = [0]*(full+1)
    for mask in range(1, full+1):
        pw[mask] = max(boundary(A, mask, full),
                       min(pw[mask ^ (1 << v)] for v in bits(mask)))
    maximal = 0
    max_width = 0
    lower = n
    for S in range(full+1):
        if not ir[S] or any(ir[S | (1 << v)] for v in bits(full ^ S)):
            continue
        maximal += 1
        k = S.bit_count()
        lower = min(lower, k)
        C = cl[S]
        B = full ^ C
        order = list(bits(S))
        done = S
        while done != C:
            for v in bits(done):
                w = A[v] & (full ^ done)
                if w and w & (w-1) == 0:
                    order.append(w.bit_length()-1)
                    done |= w
                    break
            else:
                raise AssertionError('incomplete forcing chain')
        P = [v for v in bits(C) if A[v] & B]
        assert len(P) <= k
        assert all((A[v] & B).bit_count() >= 2 for v in P)
        triggers = [v for v in P if (A[v] & B).bit_count() == 2]
        X = 0
        for v in triggers:
            X |= A[v] & B
        assert all((A[v] & B).bit_count() <= 1 for v in bits(B ^ X))
        for v in triggers:
            for w in bits(A[v] & B & (full ^ done)):
                order.append(w)
                done |= 1 << w
        while done != full:
            v = next(bits(full ^ done))
            order.append(v)
            done |= 1 << v
            for w in bits(A[v] & (full ^ done)):
                order.append(w)
                done |= 1 << w
        assert len(order) == n and len(set(order)) == n
        prefix = 0
        width = 0
        for v in order:
            prefix |= 1 << v
            width = max(width, boundary(A, prefix, full))
        assert pw[full] <= width <= 2*k, (A, S, width, k)
        max_width = max(max_width, width)
    return maximal, lower, pw[full], max_width


def adjacency(G):
    G = nx.convert_node_labels_to_integers(G)
    return [sum(1 << v for v in G[u]) for u in G]


def main():
    rng = random.Random(251686)
    graphs = [adjacency(G) for G in nx.graph_atlas_g()]
    atlas_count = len(graphs)
    for n in range(8, 13):
        for j in range(48):
            p = (1 + j % 8)/10
            A = [0]*n
            for u, v in itertools.combinations(range(n), 2):
                if rng.random() < p:
                    A[u] |= 1 << v
                    A[v] |= 1 << u
            graphs.append(A)
    total = 0
    sharp = 0
    ratios = []
    for A in graphs:
        m, z, p, w = check(A)
        total += m
        if z and p == 2*z:
            sharp += 1
        if z:
            ratios.append((p/z, p, z, len(A)))
    print(f'PASS graphs={len(graphs)} atlas={atlas_count} maximal={total} exact_pw_eq_2zir={sharp}')
    print('max pw/zir =', max(ratios))


if __name__ == '__main__':
    main()
