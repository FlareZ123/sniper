#!/usr/bin/env python3
"""Finite diagnostics for the singleton-prefix completion.

Checks structural lemmas and cut transfer, not minimality of test graphs or
an enumeration of all order-five scrambles. Requires networkx 3.x.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import ceil
from random import Random
import networkx as nx

SEED = 29122026
rng = Random(SEED)
counts = Counter()


def cuts(vertices):
    vs = list(vertices)
    for mask in range(1, (1 << len(vs)) - 1):
        yield {v for i, v in enumerate(vs) if (mask >> i) & 1}


def boundary(edges, U):
    return [e for e in edges if (e[0] in U) != (e[1] in U)]


def simple(vertices, edges):
    g = nx.Graph()
    g.add_nodes_from(vertices)
    g.add_edges_from((u, v) for u, v, *_ in edges)
    return g


def raw_atoms():
    for _ in range(2400):
        n = rng.randint(4, 9)
        V = set(range(n))
        E = []
        for k in range(3):
            path = [0] + [v for v in range(1, n - 1) if rng.random() < 0.6] + [n - 1]
            E.extend((u, v, k) for u, v in zip(path, path[1:]))
        for u, v in combinations(range(n), 2):
            if rng.random() < 0.18:
                E.append((u, v, -1))
        cc = list(cuts(V))
        if min(len(boundary(E, U)) for U in cc) < 3:
            continue
        chain = sorted((U for U in cc if 0 in U and n - 1 not in U and len(boundary(E, U)) == 3), key=len)
        assert all(U < W for U, W in zip(chain, chain[1:]))
        counts['raw_3ec_graphs'] += 1
        for U, W in zip(chain, chain[1:]):
            Z = W - U
            inside = [e for e in E if e[0] in Z and e[1] in Z]
            deg = Counter(x for u, v, k in inside for x in (u, v))
            if len(inside) != len(Z) - 1 or max(deg.values(), default=0) > 2 or not nx.is_connected(simple(Z, inside)):
                continue
            assert all(k == -1 for u, v, k in inside)
            labels = defaultdict(set)
            for u, v, k in E:
                if k >= 0:
                    if u in Z:
                        labels[u].add(k)
                    if v in Z:
                        labels[v].add(k)
            assert all(labels[v] for v in Z)
            assert len(Z) <= 3
            for v in Z:
                if len(labels[v]) > 1:
                    assert sum(u == v and k in labels[v] for u, w, k in boundary(E, W)) == len(labels[v])
                    counts['raw_pinched_vertices'] += 1
            counts['raw_tree_atoms'] += 1


def atom_word(n, allow_triple=False, unshared=False):
    word = []
    for _ in range(n):
        labs = rng.sample(range(3), rng.choice([2, 3]))
        if unshared:
            blocks = [(k,) for k in labs]
        else:
            blocks = []
            for k in labs:
                if blocks and rng.random() < 0.55 and (allow_triple or len(blocks[-1]) < 2):
                    blocks[-1] += (k,)
                else:
                    blocks.append((k,))
        word.append(blocks)
    return word


def strip(word, split=False):
    # Every atom is a connected path of nonflow occurrences. Its vertices
    # each carry one or more labels. The actual B has a two-edge p arm
    # precisely when split=True; H restores its virtual occurrence.
    source = [0, 1, 1] if split else [0, 0, 0]
    nxt = 2 if split else 1
    layers = []
    P = [[v] for v in source]
    E = []
    for blocks in word:
        layer = []
        for block in blocks:
            v = nxt
            nxt += 1
            layer.append(v)
            for k in block:
                P[k].append(v)
        E.extend((u, v, -1) for u, v in zip(layer, layer[1:]))
        layers.append(set(layer))
    t = nxt
    nxt += 1
    for k in range(3):
        P[k].append(t)
        E.extend((u, v, k) for u, v in zip(P[k], P[k][1:]))
    gates = {0, 1} if split else {0}
    H = E + ([(0, 1, -1), (0, 1, -2)] if split else [])
    p = nxt if split else 0
    B = E + ([(0, 1, -1), (p, 0, -1), (p, 1, -1)] if split else [])
    pre = [set(gates)]
    for Z in layers:
        pre.append(pre[-1] | Z)
    phy = [U | ({p} if split else set()) for U in pre]
    return H, B, P, layers, pre, phy, p, t, gates


def two_disjoint(g, starts, targets):
    net = nx.DiGraph()
    for v in g:
        net.add_edge(('i', v), ('o', v), capacity=1)
    for u, v in g.edges:
        net.add_edge(('o', u), ('i', v), capacity=1)
        net.add_edge(('o', v), ('i', u), capacity=1)
    for v in starts:
        net.add_edge('s', ('i', v), capacity=1)
    for v in targets:
        net.add_edge(('o', v), 't', capacity=1)
    value, flow = nx.maximum_flow(net, 's', 't')
    if value != 2:
        return None
    positive = nx.DiGraph()
    positive.add_edges_from((u, v) for u, row in flow.items() for v, f in row.items() if f)
    paths = []
    for _ in range(2):
        path = nx.shortest_path(positive, 's', 't')
        positive.remove_edges_from(zip(path, path[1:]))
        paths.append([v[1] for v in path if isinstance(v, tuple) and v[0] == 'i'])
    assert not (set(paths[0]) & set(paths[1]))
    return paths


def tail_checks():
    for _ in range(1500):
        n = rng.randint(5, 65)
        word = atom_word(n)
        # Force the final atom to contain a pair coalescence.
        pair = tuple(rng.sample(range(3), 2))
        third = next(k for k in range(3) if k not in pair)
        word[-1] = [pair] + ([(third,)] if rng.random() < 0.5 else [])
        H, B, P, layers, pre, phy, p, t, gates = strip(word, split=rng.choice([True, False]))
        i = rng.randrange(0, n - 2)
        j = n
        R = max(sum((u in U) != (v in U) for U in pre) for u, v, k in H if k >= 0)
        if j - i <= 2 * R:
            continue
        tail = pre[j] - pre[i]
        left = boundary(H, pre[i])
        right = boundary(H, pre[j])
        assert len(left) == len(right) == 3
        starts = {v for u, v, k in left}
        sinks = {u for u, v, k in right}
        assert starts <= tail and sinks <= tail and len(sinks) == 2
        q = next(u for u in sinks if sum(a == u for a, b, k in right) == 2)
        r = next(iter(sinks - {q}))
        g = simple(tail, [e for e in H if e[0] in tail and e[1] in tail])
        assert nx.is_connected(g)
        paths = two_disjoint(g, starts, sinks)
        assert paths is not None
        lower = ceil((j - i - 2 * R + 1) / R)
        assert all(len(path) - 1 >= lower for path in paths)
        regions = [set(path) for path in paths]
        missing = tail - regions[0] - regions[1]
        while missing:
            for a in range(2):
                add = {v for v in missing if any(u in regions[a] for u in g[v])}
                regions[a] |= add
                missing -= add
            assert not missing or any(any(u in regions[0] | regions[1] for u in g[v]) for v in missing)
        assert all(nx.is_connected(g.subgraph(X)) for X in regions)
        assert all(X & starts for X in regions)
        assert any((u in regions[0]) != (v in regions[0]) for u, v in g.edges)
        counts['long_tail_partitions'] += 1
        counts['tail_seed_paths'] += 2


def q_arm_checks():
    for _ in range(240):
        word = atom_word(rng.randint(3, 5))
        pair = tuple(rng.sample(range(3), 2))
        third = next(k for k in range(3) if k not in pair)
        word[-1] = [pair] + ([(third,)] if rng.random() < 0.5 else [])
        H, B, P, layers, pre, phy, p, t, gates = strip(word, split=True)
        C = pre[-1] | {t}
        allH = list(cuts(C))
        assert min(len(boundary(H, W)) for W in allH) == 3
        ordinary = sorted([W for W in allH if gates <= W and t not in W and len(boundary(H, W)) == 3], key=len)
        assert ordinary == pre
        virtual = {(u, v) for u, v, k in H if k == -2}
        bad = set()
        for W in allH:
            bc = boundary(H, W)
            if len(bc) == 3 and any(k == -2 for u, v, k in bc):
                bad |= {v for a, b, k in bc if k != -2 for v in (a, b)}
        U = phy[-1]
        bc = boundary(B, U)
        q = next(u for u, v, k in bc if sum(a == u for a, b, l in bc) == 2)
        r = next(u for u, v, k in bc if u != q)
        if r in bad:
            continue
        f = next(e for e in bc if e[0] == r)
        inside = [e for e in B if e[0] in U and e[1] in U]
        for Y in cuts(U):
            if q not in Y or p in Y or r in Y or len(boundary(inside, Y)) != 2:
                continue
            W = U - Y
            assert len(boundary(B, W)) == 3 and f in boundary(B, W)
            assert W in phy
            h = phy.index(W)
            assert all(f in boundary(B, Z) for Z in phy[h:])
            assert len(phy) - h <= sum(f in boundary(B, Z) for Z in phy)
            counts['q_arm_lifts'] += 1
        counts['q_arm_graphs'] += 1


def rounding_checks():
    for _ in range(3000):
        sizes = [rng.randint(2, 4), rng.randint(1, 3), rng.randint(1, 3)]
        parts = []
        end = 0
        for k in sizes:
            parts.append(set(range(end, end + k)))
            end += k
        P, Q, R = parts
        V = set(range(end))
        roots = [min(X) for X in parts]
        # P has a protected bridgeless base, additional internal edges can
        # be deleted. Keep a connected base in each of the small territories.
        pp = sorted(P)
        base = [(a, b, -1) for a, b in zip(pp, pp[1:] + pp[:1])]
        E = list(base)
        for X in [Q, R]:
            xx = sorted(X)
            E.extend((a, b, -1) for a, b in zip(xx, xx[1:]))
        for a, b in combinations(parts, 2):
            E.append((rng.choice(sorted(a)), rng.choice(sorted(b)), -1))
        for u, v in combinations(V, 2):
            if rng.random() < 0.24:
                E.append((u, v, -1))
        allU = list(cuts(V))
        ok = True
        for U in allU:
            d = len(boundary(E, U))
            if d < 2:
                ok = False
                break
            if d == 2:
                mask = [i for i, root in enumerate(roots) if root in U]
                if len(mask) not in [1, 2]:
                    ok = False
                    break
                j = mask[0] if len(mask) == 1 else next(i for i in range(3) if i not in mask)
                if not (parts[j] & U and parts[j] - U):
                    ok = False
                    break
        if not ok:
            continue
        E2 = base + [e for e in E if not (e[0] in P and e[1] in P)]
        for U in allU:
            d = len(boundary(E2, U))
            assert d >= 2
            if d > 2:
                continue
            full = [i for i, X in enumerate(parts) if X <= U]
            empty = [i for i, X in enumerate(parts) if not X & U]
            assert not (full and empty)
            weights = [1, 2, 1]
            for c, inds in [(True, full), (False, empty)]:
                if inds:
                    assert sum(w for w, v in zip(weights, roots) if (v in U) != c) <= d
            counts['cheap_cut_roundings'] += 1
        counts['territory_replacements'] += 1


def unpinched_smoothing():
    for _ in range(300):
        preword = atom_word(rng.randint(1, 4))
        mid = atom_word(rng.randint(1, 12), unshared=True)
        post = atom_word(rng.randint(1, 4))
        word = preword + mid + post
        H, B, P, layers, pre, phy, p, t, gates = strip(word, split=rng.choice([True, False]))
        i, j = len(preword), len(preword) + len(mid)
        U, W = phy[i], phy[j]
        gap = W - U
        outside = {x for a, b, k in B for x in (a, b)} - W
        gluing = []
        for k in range(3):
            aa = [u for u, v, l in boundary(B, U) if l == k]
            bb = [v for u, v, l in boundary(B, W) if l == k]
            assert len(aa) == len(bb) == 1
            gluing.append(tuple(sorted((aa[0], bb[0]))))
        kept = [e for e in B if (e[0] in U and e[1] in U) or (e[0] in outside and e[1] in outside) or e[2] >= 0]
        g = nx.MultiGraph()
        g.add_edges_from((a, b) for a, b, k in kept)
        for v in gap:
            nb = list(g[v])
            assert g.degree(v) == 2 and len(nb) == 2
            g.remove_node(v)
            g.add_edge(*nb)
        expect = Counter(tuple(sorted((a, b))) for a, b, k in B if (a in U and b in U) or (a in outside and b in outside))
        expect.update(gluing)
        assert Counter(tuple(sorted((a, b))) for a, b in g.edges()) == expect
        counts['actual_unpinched_smoothings'] += 1


if __name__ == '__main__':
    raw_atoms()
    tail_checks()
    q_arm_checks()
    rounding_checks()
    unpinched_smoothing()
    print('PASS seed=%d %s' % (SEED, ' '.join('%s=%d' % item for item in sorted(counts.items()))))
