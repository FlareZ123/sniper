#!/usr/bin/env python3
"""Reduction for minimum vertex-separating/identifying path systems.

Use python binary-signature-reduction.py --atlas for a finite diagnostic.
NetworkX is only needed for the diagnostic, not for the construction.
Input vertices are hashable; the reduced graph has integer vertices.
"""
from dataclasses import dataclass
from math import comb
from itertools import combinations
import argparse
import random


def add_edge(adj, a, b):
    assert a != b
    adj[a].add(b)
    adj[b].add(a)


def evenize(adj, hp=None):
    """Renumber H; if odd add universal u and the pendant path u-p-l."""
    names = list(adj)
    idx = {v: i for i, v in enumerate(names)}
    h = len(names)
    A = [set(idx[w] for w in adj[v]) for v in names]
    path = None if hp is None else [idx[v] for v in hp]
    if h % 2:
        u, p, l = h, h + 1, h + 2
        A.extend([set(), set(), set()])
        for v in range(h):
            add_edge(A, u, v)
        add_edge(A, u, p)
        add_edge(A, p, l)
        if path is not None:
            path = [l, p, u] + path
    return A, path


def alternating(clique, others):
    """A spanning path in a clique joined to a set of arbitrary vertices."""
    C, I = list(clique), list(others)
    assert len(I) <= len(C) + 1
    p = []
    for i, v in enumerate(I):
        p.append(v)
        if i < len(C):
            p.append(C[i])
    p.extend(C[len(I):])
    return p


@dataclass
class Instance:
    adj: list
    k: int
    m: int
    h: int
    r: int
    A: list
    F: list
    CA: list
    IA: list
    z: int
    l1: int
    l0: int | None
    bit_paths: list
    yes_paths: list | None
    gap_paths: list


def reduction(H0, hp=None, covered=False):
    assert H0
    H, path = evenize(H0, hp)
    h = len(H)
    r = 2
    while comb(2 * r, r) < h:
        r += 1
    d = 2 * r + 1
    m, k = 1 << d, d + 1
    c = (m - 2 - h) // 2
    f = m // 2 - 2
    assert c >= h - 1
    CA = list(range(h, h + c))
    IA = list(range(h + c, m - 2))
    A = list(range(m - 2))
    CF = list(range(m - 2, m - 2 + f))
    IF = list(range(m - 2 + f, 2 * m - 3))
    F = CF + IF
    z, l1 = 2 * m - 3, 2 * m - 2
    l0 = None if covered else 2 * m - 1
    n = 2 * m - int(covered)
    adj = H + [set() for _ in range(n - h)]
    for C, I in [(CA, list(range(h)) + IA), (CF, IF)]:
        for u, v in combinations(C, 2):
            add_edge(adj, u, v)
        for u in C:
            for v in I:
                add_edge(adj, u, v)
    for v in range(n):
        if v != z:
            add_edge(adj, z, v)

    high = [w for w in range(m) if w.bit_count() >= r + 1]
    highA = [w for w in high if w != m - 1][h // 2:]
    highF = high[2:]
    assert len(highA) == len(CA) and len(highF) == len(CF)
    sA, sF = set(highA), set(highF)
    restA = [w for w in range(1, m - 1) if w not in sA]
    restF = [w for w in range(1, m) if w not in sF]
    assert len(restA) == h + len(IA) and len(restF) == len(IF)
    labels = dict(zip(CA + list(range(h)) + IA + CF + IF,
                      highA + restA + highF + restF))
    bit_paths = []
    for j in range(d):
        ca = [v for v in CA if labels[v] >> j & 1]
        ia = [v for v in list(range(h)) + IA if labels[v] >> j & 1]
        cf = [v for v in CF if labels[v] >> j & 1]
        ii = [v for v in IF if labels[v] >> j & 1]
        pa, pf = alternating(ca, ia), alternating(cf, ii)
        assert len(pa) == m // 2 - 1 and len(pf) == m // 2
        bit_paths.append(pa + [z] + pf)
    yes_paths = None
    if path is not None:
        assert len(path) == h and len(set(path)) == h
        p0 = [l1, z] + path + [v for pair in zip(CA, IA) for v in pair]
        yes_paths = [p0] + bit_paths
    # Unconditional k+1 witness. The clique vertices may be shared by paths.
    q1 = [l1, z] + [v for pair in zip(CA, IA) for v in pair]
    q2 = alternating(CA[:h - 1], range(h))
    gap_paths = [q1, q2] + bit_paths
    return Instance(adj, k, m, h, r, A, F, CA, IA, z, l1, l0,
                    bit_paths, yes_paths, gap_paths)


def verify(adj, paths, covered=False):
    n = len(adj)
    sig = [0] * n
    seen = set()
    for j, p in enumerate(paths):
        assert p and len(p) == len(set(p))
        assert all(0 <= v < n for v in p)
        assert all(v in adj[u] for u, v in zip(p, p[1:]))
        key = min(tuple(p), tuple(reversed(p)))
        assert key not in seen
        seen.add(key)
        for v in p:
            sig[v] |= 1 << j
    assert len(set(sig)) == n
    if covered:
        assert 0 not in sig
    return sig


def hp_exact(adj):
    V = list(adj)
    n = len(V)
    idx = {v: i for i, v in enumerate(V)}
    nbr = [sum(1 << idx[v] for v in adj[u]) for u in V]
    full = (1 << n) - 1
    dp = [0] * (1 << n)
    for i in range(n):
        dp[1 << i] = 1 << i
    for s in range(1, full + 1):
        end = dp[s]
        while end:
            lsb = end & -end
            end -= lsb
            j = lsb.bit_length() - 1
            rest = nbr[j] & ~s
            while rest:
                b = rest & -rest
                rest -= b
                dp[s | b] |= b
    if not dp[full]:
        return None
    p = []
    s, end = full, dp[full]
    while s:
        b = end & -end
        i = b.bit_length() - 1
        p.append(V[i])
        s -= b
        end = dp[s] & nbr[i]
    return p[::-1]


def diagnostic():
    import networkx as nx
    totals = [0, 0, 0]
    rng = random.Random(20261201)
    tests = [g for g in nx.graph_atlas_g() if g.number_of_nodes()]
    for n in range(8, 15):
        for p in (0.12, 0.3, 0.5, 0.8):
            tests.append(nx.gnp_random_graph(n, p, seed=rng.randrange(1 << 30)))
    for g in tests:
        H = dict(g.adj)
        hp = hp_exact(H)
        E, _ = evenize(H)
        ehp = hp_exact(dict(enumerate(E)))
        assert (hp is None) == (ehp is None)
        totals[0] += 1
        totals[1] += hp is not None
        for covered in (False, True):
            R = reduction(H, hp, covered)
            n = len(R.adj)
            assert n == (1 << R.k) - int(covered)
            sig = verify(R.adj, R.gap_paths, covered)
            assert len(R.gap_paths) == R.k + 1
            assert all(len(p) == R.m for p in R.bit_paths)
            if R.yes_paths is not None:
                sig = verify(R.adj, R.yes_paths, covered)
                assert len(R.yes_paths) == R.k
                assert all(len(p) == R.m for p in R.yes_paths)
                assert set(sig) == set(range(int(covered), 1 << R.k))
            assert len(R.A) == R.m - 2 and len(R.F) == R.m - 1
            assert R.adj[R.l1] == {R.z}
            if R.l0 is not None:
                assert R.adj[R.l0] == {R.z}
            totals[2] += 1
    print('inputs=%d Hamiltonian=%d non-Hamiltonian=%d reduced-instances=%d' %
          (totals[0], totals[1], totals[0]-totals[1], totals[2]))
    print('PASS: exact parity-gadget HP, all unconditional k+1 certificates, all yes k certificates and balanced lengths')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--atlas', action='store_true')
    args = parser.parse_args()
    if args.atlas:
        diagnostic()
    else:
        parser.print_help()
