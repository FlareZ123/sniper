"""Literal PSD dual, fixed-domain extraction and rank-three triple replay.
Requires Python 3 and NetworkX. Atlas exhaustive; mutations fixed-seed, sampled.
"""
import collections
import itertools
import random
import networkx as nx


def bits(x):
    while x:
        l = x & -x
        yield l.bit_length() - 1
        x ^= l


def components(adj, S):
    while S:
        K = Q = S & -S
        while Q:
            y = Q & -Q
            Q ^= y
            new = adj[y.bit_length() - 1] & S & ~K
            K |= new
            Q |= new
        yield K
        S ^= K


def core(adj, W):
    V = (1 << len(adj)) - 1
    while W:
        force = 0
        for C in components(adj, W):
            for i in bits(V ^ W):
                k = adj[i] & C
                if k and k & (k - 1) == 0:
                    force |= k
        if not force:
            return W
        W ^= force
    return 0


def calc(G):
    n = len(G)
    V = (1 << n) - 1
    adj = [sum(1 << j for j in G[i]) for i in range(n)]
    K = [core(adj, s) for s in range(V + 1)]
    r = [0] * (V + 1)
    for s in range(1, V + 1):
        r[s] = s.bit_count() if K[s] == 0 else max(r[s ^ (1 << i)] for i in bits(K[s]))
    for s in range(V + 1):
        if K[s] != sum(1 << i for i in bits(s) if r[s] == r[s ^ (1 << i)]):
            return
        for i in bits(V ^ s):
            a = s | (1 << i)
            if r[a] > r[s]:
                continue
            for j in bits(V ^ a):
                if r[a | (1 << j)] > r[s | (1 << j)]:
                    return
    C = [s for s in range(1, V + 1) if r[s] < s.bit_count()
         and all(r[s ^ (1 << i)] == s.bit_count() - 1 for i in bits(s))]
    return adj, K, r, C


def irreducible(r):
    V = len(r) - 1
    return not any(r[s] >= 2 and r[V ^ s] >= 2 and r[s] + r[V ^ s] == r[V] + 1
                   for s in range(V + 1))


def quotient_circuit(r, A, I):
    """Explicit enumeration, independent of the analytic polynomial algorithm."""
    V = len(r) - 1
    free = V ^ (A | I)
    s = free
    while True:
        Q = s | I
        h = Q.bit_count()
        if r[A | Q] - r[A] == h - 1 and all(r[A | (Q ^ (1 << i))] - r[A] == h - 1 for i in bits(Q)):
            return Q
        if not s:
            return 0
        s = (s - 1) & free


def component_masks(A, C):
    blocks = [1 << i for i in bits(A)]
    for c in C:
        if c & A == c:
            touch = [b for b in blocks if b & c]
            blocks = [b for b in blocks if not b & c] + [sum(touch)]
    return blocks


def triple_tests(G, data, stats, full):
    adj, K, r, C = data
    V = len(r) - 1
    d = r[V]
    irr = irreducible(r)
    if irr:
        stats['irreducible'] += 1
    hyperplanes = []
    if full:
        hyperplanes = [F for F in range(V + 1) if r[F] == d - 1 and
                       all(r[F | (1 << i)] == d for i in bits(V ^ F))]
    for u, v, t in itertools.combinations(G, 3):
        T = (1 << u) | (1 << v) | (1 << t)
        triple = any(c & T == T for c in C)
        distinct = all(r[(1 << i) | (1 << j)] == 2 for i, j in itertools.combinations([u, v, t], 2))
        if irr and distinct:
            e = sum(G.has_edge(i, j) for i, j in itertools.combinations([u, v, t], 2))
            if e >= 2:
                stats['irreducible_connected_triples'] += 1
                if not triple:
                    stats['connected_triple_counterexamples'] += 1
                    if d == 3:
                        raise AssertionError(('rank-three theorem', sorted(G.edges()), u, v, t))
            if not triple:
                if d == 3:
                    stats['rank_three_inaccessible'] += 1
                    assert e == 1, (sorted(G.edges()), u, v, t)
                stats['inaccessible_triple'] += 1
        if not full or triple:
            continue
        for a, b, z in ((u, v, t), (u, t, v), (v, t, u)):
            I = (1 << a) | (1 << b)
            Z = 1 << z
            Cs = [c for c in C if c & I == I]
            Ds = [c for c in C if c & Z and not c & I]
            found = False
            for D in Ds:
                q = quotient_circuit(r, D, I)
                skew = any(not c & D and r[c | D] == r[c] + r[D] for c in Cs)
                assert bool(q) == skew
                if q:
                    assert q in Cs and not q & D and r[q | D] == r[q] + r[D]
                    stats['positive_fixed_circuit'] += 1
                    found = True
                stats['fixed_circuit'] += 1
            hp = any(not F & I and F & Z and r[F ^ Z] == r[F] for F in hyperplanes)
            primal = any(not F & I and F & Z and K[F] & Z for F in hyperplanes)
            assert found == hp == primal
            stats['hyperplane_equivalence'] += 1
    if not full:
        return
    for u, v in itertools.combinations(G, 2):
        I = (1 << u) | (1 << v)
        Cs = [c for c in C if c & I == I]
        accessible = 0
        for c in Cs:
            accessible |= c
        Z = V & ~accessible & ~I
        free = V ^ I
        A = free
        while A:
            if K[A] == A and all(b & Z for b in component_masks(A, C)):
                q = quotient_circuit(r, A, I)
                skew = any(not c & A and r[c | A] == r[c] + r[A] for c in Cs)
                assert bool(q) == skew
                if q:
                    assert q in Cs and not q & A and r[q | A] == r[q] + r[A]
                    stats['positive_fixed_domain'] += 1
                stats['fixed_domain'] += 1
            A = (A - 1) & free


def main(attempt_target=1189):
    stats = collections.Counter()
    positive = []
    hashes = set()
    for G in nx.graph_atlas_g():
        if len(G) < 3 or not nx.is_biconnected(G):
            continue
        data = calc(G)
        if data:
            positive.append((G, data))
            hashes.add(nx.weisfeiler_lehman_graph_hash(G))
            stats['positive'] += 1
            triple_tests(G, data, stats, True)
    print('ATLAS', dict(stats), flush=True)
    stats2 = collections.Counter()
    rng = random.Random(8971245)
    while stats2['tests'] < attempt_target:
        G, _ = rng.choice(positive)
        n = len(G)
        if n >= 12:
            continue
        H = G.copy()
        op = rng.randrange(4)
        if op == 0:
            a = rng.randrange(n)
            H.add_node(n)
            H.add_edges_from((n, b) for b in list(G[a]) + [a])
        elif op == 1:
            a, b = rng.choice(list(G.edges))
            H.remove_edge(a, b)
            H.add_edges_from([(a, n), (b, n)])
        elif op == 2:
            k = rng.randrange(2, n + 1)
            H.add_edges_from((n, b) for b in rng.sample(list(G), k))
        else:
            a, b = rng.sample(list(G), 2)
            if H.has_edge(a, b):
                H.remove_edge(a, b)
            else:
                H.add_edge(a, b)
        if not nx.is_biconnected(H):
            continue
        h = nx.weisfeiler_lehman_graph_hash(H)
        if h in hashes:
            continue
        hashes.add(h)
        stats2['tests'] += 1
        data = calc(H)
        if not data:
            continue
        positive.append((H, data))
        stats2['positive'] += 1
        triple_tests(H, data, stats2, len(H) <= 8)
    print('MUTATIONS', dict(stats2), flush=True)
    print('PASS', nx.__version__)


if __name__ == '__main__':
    main()
