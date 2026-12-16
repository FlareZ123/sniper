#!/usr/bin/env python3
"""Deterministic constant-factor approximation for global closed-neighborhood
identifying coloring of simple planar graphs. Proof: planar-approx-agent75.md.
Requires networkx. Constants are intentionally not optimized. The implementation
uses sparse counters and only the witness patterns needed for the proof.
"""
from collections import Counter, defaultdict
from itertools import combinations
import math
import random
import networkx as nx

RANK = 9
SELECT_MAX = 2 * RANK + 2
BASE_MAX = 26 * SELECT_MAX + 7
WCOL17 = math.comb(19, 2) * 35


def subsets(a, proper=False):
    a = tuple(a)
    for r in range(len(a) + (0 if proper else 1)):
        yield from combinations(a, r)


def rootceil(n, k):
    if n <= 1:
        return 1
    lo, hi = 1, n
    while lo < hi:
        m = (lo + hi) // 2
        if m**k >= n:
            hi = m
        else:
            lo = m + 1
    return lo


def validate(G, colors):
    if set(colors) != set(G) or any(colors[x] == colors[y] for x, y in G.edges):
        return False
    seen = {}
    for v in G:
        N = frozenset([v, *G[v]])
        code = frozenset(colors[x] for x in N)
        if code in seen and seen[code] != N:
            return False
        seen[code] = N
    return True


def witness_hypergraph(G):
    N = {v: set(G[v]) | {v} for v in G}
    selected, initial, witnesses = {}, {}, {}
    conflict = nx.Graph()
    conflict.add_nodes_from(G)
    for v, Nv in N.items():
        if len(Nv) < RANK:
            initial[v] = tuple(sorted(Nv))
            witnesses[v] = ()
            S = Nv.copy()
        else:
            I = (v, *sorted(G[v])[:RANK-1])
            initial[v] = I
            containing = set.intersection(*(N[x] for x in I))
            assert len(containing) <= RANK + 2
            extra = {min(Nv - N[w]) for w in containing if Nv - N[w]}
            witnesses[v] = tuple(sorted(extra))
            S = set(I) | extra
        assert len(S) <= SELECT_MAX
        selected[v] = S
        conflict.add_edges_from((x, y) for x in S for y in Nv if x != y)
    base = nx.coloring.greedy_color(conflict, strategy='smallest_last')
    B = len(set(base.values()))
    assert B <= BASE_MAX
    canonical = {}
    for v, Nv in N.items():
        d = {}
        for x in sorted(Nv):
            d.setdefault(base[x], x)
        canonical[v] = d
        assert selected[v] <= set(d.values())
    # Only the initial and single-witness replacement patterns are necessary.
    # Every pattern is an RANK-set of unique-in-N[v] base labels.
    patterns = set()
    own = set()
    for v, I in initial.items():
        if len(I) < RANK:
            own.add(tuple(sorted(I)))
            continue
        W = [I, *((*I[:-1], x) for x in witnesses[v] if x not in I)]
        for A in W:
            assert len(set(A)) == RANK
            own.add(tuple(sorted(A)))
            patterns.add(tuple(sorted(base[x] for x in A)))
    # Canonical matched patterns for every large neighborhood.
    edges = own.copy()
    for v, d in canonical.items():
        if len(N[v]) >= RANK:
            for J in patterns:
                if all(j in d for j in J):
                    edges.add(tuple(sorted(d[j] for j in J)))
    # Co-occurrence graph: all canonical reps of each neighborhood, even if not
    # all of them belong to some hyperedge. This has the shallow-minor model.
    K = nx.Graph()
    K.add_nodes_from(G)
    for d in canonical.values():
        K.add_edges_from(combinations(d.values(), 2))
    return base, sorted(edges), K


def order_and_refine(K, B):
    a = (B + 1) * WCOL17
    D, E = 4*a, 8*a*a
    rem = set(K)
    kd = {v: set(K[v]) for v in K}
    ad = {v: set(K[v]) for v in K}
    L = K.copy()
    rev = []
    while rem:
        x = min((v for v in rem if len(kd[v]) <= D),
                key=lambda v: (len(ad[v]), len(kd[v]), v))
        assert len(ad[x]) <= E
        for u, v in combinations(kd[x], 2):
            ad[u].add(v)
            ad[v].add(u)
            L.add_edge(u, v)
        for u in kd[x]:
            kd[u].remove(x)
        for u in ad[x]:
            ad[u].remove(x)
        rem.remove(x)
        rev.append(x)
    order = rev[::-1]
    pos = {v: i for i, v in enumerate(order)}
    c = {}
    for x in order:
        used = {c[y] for y in L[x] if y in c}
        j = 0
        while j in used:
            j += 1
        c[x] = j
        assert j <= E
        earlier = [y for y in K[x] if pos[y] < pos[x]]
        assert len({c[y] for y in earlier}) == len(earlier)
    return order, c


def pack(edges, beta, order, check_all=False):
    """The general bounded-rank hypergraph codegree packing lemma."""
    codegrees = Counter()
    for A in edges:
        for C in subsets(A, proper=True):
            codegrees[len(A), C] += 1
    q = max((rootceil(n, s-len(C)) for (s, C), n in codegrees.items()), default=1)
    P = len(set(beta.values()))
    T = sum(math.comb(P-1, s-1)*2**(s-1) for s in range(1, min(RANK,P)+1))
    incidence = defaultdict(list)
    records = []
    loads = Counter()
    for A in edges:
        pairs = tuple(sorted((beta[x], x) for x in A))
        J = tuple(j for j, _ in pairs)
        assert len(set(J)) == len(J)
        records.append((J, pairs))
        loads[J, ()] += 1
        for x in A:
            incidence[x].append((J, pairs))
    suff = {}
    for x in order:
        j = beta[x]
        inc = Counter()
        for J, pairs in incidence[x]:
            old = tuple((i, suff[y]) for i, y in pairs if y in suff)
            for p in subsets(old):
                inc[J, p] += 1
        # All edges of one class with the same prior label subset have the
        # same actual previously colored vertices, by the refinement.
        assert len(inc) == len({(J, tuple(i for i, _ in p)) for J, p in inc})
        assert len(inc) <= T
        constr = []
        for (J, p), delta in inc.items():
            t, s = len(p)+1, len(J)
            cap = 1 if t == s else 2*q**(s-t)
            assert delta <= q**(s-t)
            constr.append((J, p, delta, cap))
        a = 1
        while True:
            target = [(J, tuple(sorted((*p, (j, a))))) for J, p, _, _ in constr]
            if all(loads[key] + delta <= cap
                   for key, (_, _, delta, cap) in zip(target, constr)):
                break
            a += 1
        assert a <= 2*q*len(inc)+1 <= 2*q*T+1
        suff[x] = a
        for key, (_, _, delta, _) in zip(target, constr):
            loads[key] += delta
        if check_all:
            for (J, p), n in loads.items():
                t, s = len(p), len(J)
                assert n <= (1 if t == s else 2*q**(s-t))
    colors = {x: (beta[x], suff[x]) for x in order}
    signatures = {frozenset(colors[x] for x in A) for A in edges}
    assert len(signatures) == len(edges)
    return colors, q, max(suff.values(), default=0)


def approximate(G, check_all=False):
    if not G:
        return {}, (0,0,0,0)
    H = nx.convert_node_labels_to_integers(G, label_attribute='original')
    base, edges, K = witness_hypergraph(H)
    B = len(set(base.values()))
    order, refinement = order_and_refine(K, B)
    beta = {v: (base[v], refinement[v]) for v in H}
    colors, q, suffix = pack(edges, beta, order, check_all)
    assert validate(H, colors)
    return {H.nodes[v]['original']: c for v,c in colors.items()}, (len(edges), B, q, suffix)


def stacked_triangulation(n, seed):
    rng = random.Random(seed)
    G = nx.complete_graph(3)
    faces = [(0,1,2)]
    for v in range(3,n):
        a,b,c = faces.pop(rng.randrange(len(faces)))
        G.add_edges_from([(v,a),(v,b),(v,c)])
        faces.extend([(v,a,b),(v,b,c),(v,c,a)])
    return G


def run_tests():
    atlas = [G for G in nx.graph_atlas_g() if len(G) and nx.check_planarity(G)[0]]
    for G in atlas:
        C, stats = approximate(G, check_all=True)
        assert validate(G, C)
    print('planar graph atlas:', len(atlas), flush=True)
    cases = []
    for n in (10, 20, 40, 80):
        cases += [nx.star_graph(n), nx.complete_bipartite_graph(2,n), nx.wheel_graph(n), nx.path_graph(n)]
    for n in (10,20,40):
        cases += [stacked_triangulation(n,i) for i in range(3)]
    cases += [nx.grid_2d_graph(5,5), nx.icosahedral_graph(), nx.dodecahedral_graph()]
    for i,G in enumerate(cases):
        assert nx.check_planarity(G)[0]
        C, stats = approximate(G)
        assert validate(G,C)
        print(i, len(G), len(set(C.values())), stats, flush=True)
    print('larger planar cases:',len(cases), flush=True)

if __name__ == '__main__':
    run_tests()
