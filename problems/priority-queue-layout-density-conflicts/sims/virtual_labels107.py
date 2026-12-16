"""SCC-quotient weighted counts and explicit label-level obstructions.
Uses virtual_conflict107.py and NetworkX 3.6.1.
"""
from itertools import combinations, product
from math import prod
import random
import networkx as nx
import virtual_conflict107 as v


def quotient(E, input_lists, W):
    """Return exact SCC-pair quotient with weights and unary domain restrictions.
    Singleton vertices are left as one-node blocks; the solver propagates them.
    This is equivalent to propagating them before SCC construction, and does
    not change any counted coloring.
    """
    D = {u: set(p) for u, p in input_lists.items()}
    if any(not p for p in D.values()):
        return None
    B = {u for u in D if len(D[u]) == 2}
    I = nx.DiGraph()
    I.add_nodes_from((u, c) for u in B for c in D[u])
    def neg(u, c):
        return (u, next(iter(D[u] - {c})))
    for u, w in E:
        if u in B and w in B:
            for c in D[u] & D[w]:
                I.add_edge((u, c), neg(w, c))
                I.add_edge((w, c), neg(u, c))
    comp = {p: i for i, C in enumerate(nx.strongly_connected_components(I)) for p in C}
    groups = {}
    for u in B:
        a, b = sorted(comp[u, c] for c in D[u])
        if a == b:
            return None
        groups.setdefault((a, b), []).append(u)
    blocks = {}
    member = {}
    color = {}
    DD = {}
    WW = {}
    for cs, members in groups.items():
        q = min(members)
        blocks[q] = members
        DD[q] = {0, 1}
        for u in members:
            member[u] = q
            for b in (0, 1):
                color[u, b] = next(c for c in D[u] if comp[u, c] == cs[b])
        for b in (0, 1):
            WW[q, b] = prod(W[u, color[u, b]] for u in members)
    for u in D.keys() - B:
        blocks[u] = [u]
        member[u] = u
        DD[u] = set(D[u])
        for c in D[u]:
            color[u, c] = c
            WW[u, c] = W[u, c]
    for q, members in blocks.items():
        if len(members) > 1:
            assert nx.is_connected(nx.Graph([e for e in E if set(e) <= set(members)]))
    masks = {}
    # Use full pre-restriction domains when computing masks; collect unary
    # bans separately so edge processing order does not affect the quotient.
    unary = {q: set() for q in DD}
    for u, w in E:
        a, b = member[u], member[w]
        if a == b:
            unary[a].update(x for x in DD[a] if color[u, x] == color[w, x])
        else:
            if a > b:
                a, b, u, w = b, a, w, u
            m = masks.setdefault((a, b), set())
            m.update((x, y) for x, y in product(DD[a], DD[b]) if color[u, x] == color[w, y])
    for q in DD:
        DD[q] -= unary[q]
    assert v.ordered_property(masks)
    return DD, WW, masks, blocks


def pruned_decomposition(V, E, rng):
    """The weighted separator recursion, keeping only incident boundary vertices."""
    N = v.adjacency(V, E)
    s = 6*max(map(len, N.values()), default=0)+32
    bags, links = [], []
    def go(U, B):
        assert U and not U & B and len(B) <= 4*s
        V0 = U | B
        E0 = {e for e in E if set(e) <= V0}
        S = v.planar_separator(V0, E0, {u: int(u in B) for u in V0}, rng)
        if not S & U:
            S.add(min(U))
        i = len(bags)
        bags.append(B | S)
        V1 = V0-S
        for C in v.components(V1, {e for e in E0 if set(e) <= V1}):
            if C & U:
                incident = {u for u in S if N[u] & C}
                j = go(C & U, (C & B) | incident)
                links.append((i, j))
        return i
    if V:
        go(set(V), set())
    return bags, links


def weighted_count(E, D, W, rng, threshold):
    Q = quotient(E, D, W)
    if Q is None:
        return 0
    domains, weights, masks, _ = Q
    N = v.adjacency(domains, masks)
    def forbidden(a, x, b, y):
        return ((x, y) if a < b else (y, x)) in masks.get(v.pair(a, b), ())
    def reduce(A):
        if any(not d for d in A.values()):
            return 0
        factor = 1
        while True:
            u = next((q for q in A if len(A[q]) == 1), None)
            if u is None:
                return factor
            x = next(iter(A.pop(u)))
            factor *= weights[u, x]
            for b in N[u] & A.keys():
                A[b] = {y for y in A[b] if not forbidden(u, x, b, y)}
                if not A[b]:
                    return 0
    def terminal(A):
        if not A:
            return 1
        E0 = {e for e in masks if set(e) <= A.keys()}
        bags, links = pruned_decomposition(A, E0, rng)
        T = v.adjacency(range(len(bags)), links)
        def dp(i, p):
            bag = sorted(bags[i])
            interface = sorted(bags[i] & bags[p]) if p is not None else []
            children = [(sorted(bags[i] & bags[j]), dp(j, i)) for j in T[i] if j != p]
            result = {}
            for xs in product(*(sorted(A[u]) for u in bag)):
                C = dict(zip(bag, xs))
                if any(forbidden(a, C[a], b, C[b]) for a, b in combinations(bag, 2)):
                    continue
                z = prod(weights[u, C[u]] for u in bag if u not in interface)
                for I, table in children:
                    z *= table.get(tuple(C[u] for u in I), 0)
                key = tuple(C[u] for u in interface)
                result[key] = result.get(key, 0) + z
            return result
        return dp(0, None).get((), 0)
    def go(A):
        factor = reduce(A)
        if not factor:
            return 0
        if not A:
            return factor
        # All surviving quotient edges are nonvacuous because every member
        # has two distinct possible colors in the same three-color universe.
        for a, b in masks:
            if a in A and b in A:
                assert any(forbidden(a, x, b, y) for x, y in product(A[a], A[b]))
        u = max(A, key=lambda a: len(N[a] & A.keys()))
        deg = len(N[u] & A.keys())
        if deg < threshold:
            return factor * terminal(A)
        def impact(x):
            return sum(any(forbidden(u, x, b, y) for y in A[b]) for b in N[u] & A.keys())
        x = max(A[u], key=impact)
        assert 3*impact(x) >= deg
        P = {a: set(d) for a, d in A.items()}
        P[u] = {x}
        A[u].remove(x)
        return factor * (go(P) + go(A))
    return go({a: set(d) for a, d in domains.items()})


def literal_family(k):
    L = list(range(k))
    R = list(range(3*k, 4*k))
    P = [k+2*(k-i-1) for i in range(k)]
    Q = [p+1 for p in P]
    h, r, D = {}, {}, {}
    for i in range(k):
        h[L[i]] = 2*(k-i-1)+1
        h[P[i]] = h[L[i]]+1
        h[R[i]] = 4*k+2*(i+1)
        h[Q[i]] = h[R[i]]-1
        r[L[i]], r[P[i]], r[Q[i]], r[R[i]] = P[i], Q[i], R[i], R[i]
        D[L[i]] = D[R[i]] = v.COLORS
        D[P[i]], D[Q[i]] = (0, 2), (1, 2)
    E = {(a, b) for a, b in combinations(range(4*k), 2) if b <= r[a] and h[a] < h[b]}
    expected = ({(L[i], P[i]) for i in range(k)} | {(P[i], Q[i]) for i in range(k)}
                | {(Q[i], R[i]) for i in range(k)} | {(L[i], Q[j]) for i in range(k) for j in range(i+1, k)})
    assert E == expected
    return L, R, P, Q, E, D


def dense_chain(m, q):
    """Connected list-3 graph with K_m,m blocks and quotient degree <=3."""
    h, r, D = [], [], {}
    for i in range(q):
        start = len(h)
        pivot = start + 2*m
        # Descending heights within each bipartition, lower A than B.
        for j in range(2*m):
            h.append(m-j if j < m else 3*m-j+m)
            r.append(pivot)
            D[start+j] = (0, 1)
        h.append(10*m+2*i+1)
        r.append(pivot+1 if i+1 < q else pivot)
        D[pivot] = v.COLORS
        if i+1 < q:
            h.append(10*m+2*i+2)
            r.append(pivot+2+2*m)
            D[pivot+1] = (0, 1)
    E = {(a, b) for a, b in combinations(range(len(h)), 2) if b <= r[a] and h[a] < h[b]}
    return E, D


def main():
    rng = random.Random(1072026121402)
    ds = [(0,), (1,), (2,), (0, 1), (0, 2), (1, 2), v.COLORS]
    for i in range(1200):
        n = rng.randrange(3, 10)
        E = v.rank_graph(n, rng)
        D = {u: rng.choice(ds) for u in range(n)}
        W = {(u, c): rng.randrange(0, 5) for u in D for c in D[u]}
        exact = sum(prod(W[u, a[u]] for u in a) for a in v.brute_solutions(E, D))
        got = weighted_count(E, D, W, rng, rng.randrange(1, 5))
        assert exact == got, (E, D, W, exact, got)
    print('weighted SCC-quotient comparisons: 1200', flush=True)
    for k in range(1, 65):
        L, R, P, Q, E, D = literal_family(k)
        F, M = v.virtual(E, D)
        assert set(F) == set(L+R)
        chosen = {l: 0 for l in L} | {r: 1 for r in R}
        actual = {e for e, mask in M.items() if (chosen[e[0]], chosen[e[1]]) in mask}
        assert actual == set(zip(L, R))
    print('literal induced crossing matchings: k=1..64', flush=True)
    for k in range(1, 9):
        L, R, P, Q, E, D = literal_family(k)
        count = 0
        for s in product((0, 1), repeat=k):
            D1 = dict(D)
            for i, b in enumerate(s):
                if not b:
                    D1[L[i]], D1[R[i]] = (0,), (0, 2)
                else:
                    D1[L[i]], D1[R[i]] = (1, 2), (1,)
            got = next(v.brute_solutions(E, D1), None) is not None
            assert got == all(not b or len(set(s[i+1:])) <= 1 for i, b in enumerate(s))
            count += got
        assert count == 2*k
    print('exclusive selected-pattern checks: k=1..8', flush=True)
    for m, q in [(2, 1), (4, 3), (10, 5), (30, 8)]:
        E, D = dense_chain(m, q)
        W = {(u, c): 1 for u in D for c in D[u]}
        DD, WW, M, blocks = quotient(E, D, W)
        assert len(DD) == 3*q-1
        assert max(map(len, v.adjacency(DD, M).values())) <= 3
        assert weighted_count(E, D, W, rng, 4) == 2**(2*q-1)
    print('dense connected SCC-quotient stress families: 4', flush=True)

if __name__ == '__main__':
    main()
