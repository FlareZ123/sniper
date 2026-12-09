#!/usr/bin/env python3
"""Independent exact literal-subgraph diagnostics for Agent85's quotient seed theorem.
No external dependencies. The analytic weighted extension is not inferred from these tests.
"""
from collections import Counter
from itertools import combinations
import random


class Graph:
    def __init__(self, colors, directed=False):
        self.colors = dict(colors)
        self.directed = directed
        self.edges = {}

    def key(self, u, v):
        return (u, v) if self.directed else tuple(sorted((u, v)))

    def add(self, u, v, color=0):
        assert u != v and u in self.colors and v in self.colors
        k = self.key(u, v)
        if self.directed:
            assert (v, u) not in self.edges
        assert k not in self.edges or self.edges[k] == color
        self.edges[k] = color

    def adjacent(self, u, v):
        return self.key(u, v) in self.edges or self.key(v, u) in self.edges

    def induced(self, vertices, drop_inside=()):
        vertices, drop_inside = set(vertices), set(drop_inside)
        out = Graph({v: self.colors[v] for v in vertices}, self.directed)
        for (u, v), c in self.edges.items():
            if u in vertices and v in vertices and not (u in drop_inside and v in drop_inside):
                out.add(u, v, c)
        return out

    def copy(self):
        return self.induced(self.colors)


def maps(P, H, injective=True):
    """All literal color-preserving maps (injective embeddings when requested)."""
    cand = {v: [x for x in H.colors if H.colors[x] == c] for v, c in P.colors.items()}
    order = sorted(P.colors, key=lambda v: (len(cand[v]), -sum(P.adjacent(v, u) for u in P.colors), v))
    f, used = {}, set()

    def search(i):
        if i == len(order):
            yield dict(f)
            return
        v = order[i]
        for x in cand[v]:
            if injective and x in used:
                continue
            ok = True
            for u, y in f.items():
                for a, b, aa, bb in ((u, v, y, x), (v, u, x, y)):
                    k = P.key(a, b)
                    if k in P.edges and H.edges.get(H.key(aa, bb)) != P.edges[k]:
                        ok = False
                        break
                if not ok:
                    break
            if not ok:
                continue
            f[v] = x
            if injective:
                used.add(x)
            yield from search(i + 1)
            if injective:
                used.remove(x)
            del f[v]

    yield from search(0)


def literal_key(P, H, f):
    return (frozenset(f.values()), frozenset(H.key(f[u], f[v]) for u, v in P.edges))


def copies(P, H):
    return {literal_key(P, H, f): f for f in maps(P, H)}


def autos(P, layer=None):
    return [f for f in maps(P, P) if layer is None or all(layer[u] == layer[v] for u, v in f.items())]


def signature(F, v, prefix):
    out = set()
    for u in prefix:
        if F.directed:
            for k, dr in (((u, v), 1), ((v, u), -1)):
                if k in F.edges:
                    out.add((u, dr, F.edges[k]))
        else:
            k = F.key(u, v)
            if k in F.edges:
                out.add((u, 0, F.edges[k]))
    return out


def certificate(F, A, layers):
    """Test every prefix permutation and every nonadjacent compatible collision pair."""
    outside = sorted(layers, key=lambda v: (layers[v], v))
    P = F.induced(set(A) | set(outside), A)
    layer = {a: 0 for a in A} | layers
    parent = {}
    checks = 0
    for d in sorted(set(layers.values())):
        prefix = {v for v in P.colors if layer[v] < d}
        W = [v for v in outside if layers[v] == d]
        group = autos(P.induced(prefix), layer)
        sig = {v: signature(P, v, prefix) for v in W}
        for v in W:
            choices = {u for u, _, _ in sig[v]}
            assert choices, (v, 'no earlier neighbor')
            for sigma in group:
                image = {y: {(sigma[u], dr, c) for u, dr, c in sig[y]} for y in W}
                valid = [y for y in W if P.colors[y] == P.colors[v] and image[y] <= sig[v]]
                for y, z in combinations(valid, 2):
                    if not P.adjacent(y, z):
                        checks += 1
                        choices &= {u for u, _, _ in image[y]} & {u for u, _, _ in image[z]}
            if not choices:
                return None, checks
            parent[v] = min(choices)
    return parent, checks


def seed_host(S, Q, q, rng, complete=False, minimum=2):
    fibers = {}
    sizes = Counter(q.values())
    colors = {}
    for u in Q.colors:
        n = max(minimum, sizes[u])
        fibers[u] = list(range(len(colors), len(colors) + n))
        colors.update({x: Q.colors[u] for x in fibers[u]})
    G = Graph(colors, Q.directed)
    selected, ix = {}, Counter()
    for u in S.colors:
        selected[u] = fibers[q[u]][ix[q[u]]]
        ix[q[u]] += 1
    force = {G.key(selected[u], selected[v]) for u, v in S.edges}
    for (u, v), c in Q.edges.items():
        for x in fibers[u]:
            for y in fibers[v]:
                if complete or G.key(x, y) in force or rng.random() < 0.72:
                    G.add(x, y, c)
    return G, fibers


def extend(F, S, Q, q, A, layers, parent, G, fibers, rng):
    """One functional earlier edge, all other required earlier pairs complete."""
    H = G.copy()
    A = tuple(sorted(A))
    outside = sorted(layers, key=lambda v: (layers[v], v))
    P = F.induced(set(A) | set(outside), A)
    layer = {a: 0 for a in A} | layers
    af = {a: fibers[q[a]] for a in A}
    fun = {}
    for v in outside:
        p = parent[v]
        n = min(2, len(af[p]))
        af[v] = list(range(len(H.colors), len(H.colors) + n))
        H.colors.update({x: F.colors[v] for x in af[v]})
        ls = af[p][:]
        rng.shuffle(ls)
        fun[v] = {x: af[v][i % n] for i, x in enumerate(ls)}
        for u in list(af):
            if u == v:
                continue
            for (a, b), c in P.edges.items():
                if {a, b} != {u, v}:
                    continue
                for x in af[u]:
                    for y in af[v]:
                        if u != p or fun[v][x] == y:
                            H.add(x, y, c) if a == u else H.add(y, x, c)
    rev = {x: u for u, vs in fibers.items() for x in vs}
    inv = {q[a]: a for a in A}
    assert len(inv) == len(A)
    hperm = set()
    for h in maps(S, Q, False):
        assert set(h[a] for a in A) == set(inv)
        assert {u for u in S.colors if h[u] in inv} == set(A)
        hperm.add(tuple(inv[h[a]] for a in A))
    C = {tuple(f[a] for a in A) for f in autos(S) if set(f[a] for a in A) == set(A)}
    B = {tuple(f[a] for a in A) for f in autos(P, layer)}
    pos = {a: i for i, a in enumerate(A)}
    BC = {tuple(b[pos[c[i]]] for i in range(len(A))) for b in B for c in C}
    sc = copies(S, G)
    expected = set()
    ineligible = 0
    for key, f in sc.items():
        tau = tuple(inv[rev[f[a]]] for a in A)
        if tau not in BC:
            ineligible += 1
            continue
        z = {a: next(x for x in key[0] if rev[x] == q[a]) for a in A}
        for v in outside:
            z[v] = fun[v][z[parent[v]]]
        k = (key[0] | frozenset(z[v] for v in outside),
             key[1] | frozenset(H.key(z[u], z[v]) for u, v in P.edges))
        expected.add(k)
    actual = set(copies(F, H))
    return expected, actual, len(sc), ineligible, len(hperm), len(B), len(C)


def add_random_edge(F, u, v, rng):
    if F.directed and rng.randrange(2):
        u, v = v, u
    F.add(u, v, rng.randrange(3))


def star(directed):
    S = Graph({0: 0, 1: 1, 2: 2, 3: 2, 4: 5}, directed)
    for v in (1, 2, 3, 4):
        S.add(0, v, 0 if v != 4 else 1)
    Q = S.induced({0, 1, 2, 4})
    return S, Q, {0: 0, 1: 1, 2: 2, 3: 2, 4: 4}, (0, 1, 4)


def triangle_seed(asymmetric=False):
    S = Graph({0: 0, 1: 0, 2: 0})
    for u, v in combinations(range(3), 2):
        S.add(u, v)
    Q = S.copy()
    q = {i: i for i in range(3)}
    if asymmetric:
        for u, count in enumerate((1, 2, 2)):
            Q.colors[10 + u] = 1
            Q.add(u, 10 + u)
            for _ in range(count):
                v = len(S.colors)
                S.colors[v] = 1
                S.add(u, v)
                q[v] = 10 + u
    return S, Q, q, (0, 1, 2)


def run():
    rng = random.Random(8514033)
    tests = total_seed = total_full = total_pairs = filtered = 0

    def test(F, S, Q, q, A, layers, complete=False, minimum=2):
        nonlocal tests, total_seed, total_full, total_pairs, filtered
        parent, n = certificate(F, A, layers)
        assert parent is not None
        G, fibers = seed_host(S, Q, q, rng, complete, minimum)
        e, a, ns, ni, hh, bb, cc = extend(F, S, Q, q, A, layers, parent, G, fibers, rng)
        assert e == a and len(e) == ns - ni and a, (len(e), len(a), ns, ni, hh, bb, cc)
        tests += 1
        total_seed += ns
        total_full += len(a)
        total_pairs += n
        filtered += ni
        return hh, bb, cc, ni

    # Rigid anchor families, with nontransversal repeated seed leaves and
    # arbitrary nonempty equal-size predecessor sets, typed edges and orientations.
    for directed in (False, True):
        for _ in range(20):
            S, Q, q, A = star(directed)
            F = S.copy()
            layers = {5: 1, 6: 1, 7: 2, 8: 2}
            F.colors.update({5: 3, 6: 3, 7: 4, 8: 4})
            for v in (5, 6):
                for u in rng.sample(list(A), 2):
                    add_random_edge(F, u, v, rng)
            for v in (7, 8):
                for u in rng.sample(list(A) + [5, 6], 2):
                    add_random_edge(F, u, v, rng)
            if rng.randrange(2):
                add_random_edge(F, 5, 6, rng)
            test(F, S, Q, q, A, layers)
        # Strictly unequal back-degrees with a common anchor; not an antichain.
        S, Q, q, A = star(directed)
        F = S.copy()
        F.colors.update({5: 3, 6: 3})
        for u, v in ((0, 5), (1, 5), (0, 6), (1, 6), (4, 6)):
            F.add(u, v)
        test(F, S, Q, q, A, {5: 1, 6: 1}, complete=True)

    # Symmetric anchors of a core seed, every back-neighborhood of size two.
    for _ in range(8):
        S, Q, q, A = triangle_seed()
        F = S.copy()
        F.colors.update({3: 2, 4: 2, 5: 2})
        for v in (3, 4, 5):
            for u in rng.sample(list(A), 2):
                F.add(u, v)
        test(F, S, Q, q, A, {3: 1, 4: 1, 5: 1})

    # Seed anchor permutations not lifting to seed automorphisms: H=S3, C=C2.
    # The symmetric attachment skeleton supplies the missing permutations.
    S, Q, q, A = triangle_seed(True)
    F = S.copy()
    W = list(range(len(S.colors), len(S.colors) + 3))
    F.colors.update({v: 2 for v in W})
    for v, pair in zip(W, combinations(A, 2)):
        for u in pair:
            F.add(u, v)
    assert test(F, S, Q, q, A, {v: 1 for v in W}, True)[:3] == (6, 6, 2)

    # Asymmetric attachment: exact BC filtering, not all seed copies extend.
    F = S.copy()
    v = len(F.colors)
    F.colors[v] = 2
    F.add(0, v)
    F.add(1, v)
    hh, bb, cc, ni = test(F, S, Q, q, A, {v: 1}, True)
    assert (hh, bb, cc) == (6, 2, 2) and ni > 0

    # Negative control: target v=5 permits incompatible folds from singleton
    # predecessor sets {0}, {1}. Any chosen protected edge misses one fold.
    S = Graph({0: 0, 1: 1, 2: 2})
    for u, v in combinations(range(3), 2):
        S.add(u, v)
    F = S.copy()
    F.colors.update({3: 3, 4: 3, 5: 3})
    for u, v in ((0, 3), (1, 4), (0, 5), (1, 5)):
        F.add(u, v)
    Q, q, A, layers = S, {0: 0, 1: 1, 2: 2}, (0, 1, 2), {3: 1, 4: 1, 5: 1}
    assert certificate(F, A, layers)[0] is None
    for p in (0, 1):
        G, fibers = seed_host(S, Q, q, rng, True)
        e, a, *_ = extend(F, S, Q, q, A, layers, {3: 0, 4: 1, 5: p}, G, fibers, rng)
        assert e < a
    print(f'PASS {tests} literal cases; {total_seed} seed copies, {total_full} extensions, '
          f'{filtered} excluded by exact anchor-coset condition, {total_pairs} local collision pairs; '
          '2 negative controls have genuine extra copies')


if __name__ == '__main__':
    run()
