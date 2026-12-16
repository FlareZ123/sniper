"""Exact rank-oracle algorithm and targeted tests for simultaneous PSD subdivisions.

Python 3 standard library only.  Input: finite simple G, F subset E(G), and
rank(S) for the *dual* of the PSD closure matroid of G.  The algorithm assumes
old matroidality; no tests below substitute for the analytic proof.
"""
from itertools import combinations
from functools import lru_cache
from random import Random


def subsets(S, k):
    S = sorted(S)
    for i in range(min(k, len(S)) + 1):
        yield from map(frozenset, combinations(S, i))


def edge(u, v):
    return (min(u, v), max(u, v))


def endpoints(F):
    return frozenset(v for e in F for v in e)


def induced(E, S):
    return frozenset((u, v) for u, v in E if u in S and v in S)


def adj(V, E):
    D = {v: set() for v in V}
    for u, v in E:
        if u in D and v in D:
            D[u].add(v)
            D[v].add(u)
    return D


def components(V, E):
    D = adj(V, E)
    rem = set(V)
    C = []
    while rem:
        x = min(rem)
        seen = {x}
        todo = [x]
        for u in todo:
            for v in sorted(D[u] - seen):
                seen.add(v)
                todo.append(v)
        rem -= seen
        C.append(frozenset(seen))
    return C


def spanning_paths(V, E, P):
    """Union of tree paths joining the terminals; None if impossible."""
    if not P <= V or not P:
        return None
    D = adj(V, E)
    root = min(P)
    parent = {root: None}
    todo = [root]
    for u in todo:
        for v in sorted(D[u]):
            if v not in parent:
                parent[v] = u
                todo.append(v)
    if not P <= parent.keys():
        return None
    J = set()
    for u in P:
        while parent[u] is not None:
            v = parent[u]
            J.add(edge(u, v))
            u = v
    return frozenset(J)


def tree_or_cycle(V, E, want_cycle=False):
    """Spanning forest, or a single simple cycle (None if acyclic)."""
    D = adj(V, E)
    parent, T = {}, set()
    for root in sorted(V):
        if root in parent:
            continue
        parent[root] = None
        todo = [root]
        for u in todo:
            for v in sorted(D[u]):
                if v not in parent:
                    parent[v] = u
                    T.add(edge(u, v))
                    todo.append(v)
    T = frozenset(T)
    if not want_cycle:
        return T
    if not E - T:
        return None
    e = min(E - T)
    return spanning_paths(V, T, frozenset(e)) | {e}


def cyclic(rank, A):
    return all(rank(A - {x}) == rank(A) for x in A)


def witness(V, E, F, rank, A, I):
    X = endpoints(I)
    return (bool(I) and I <= F and I <= induced(E, A) and A <= V
            and cyclic(rank, A)
            and set(components(A, induced(E, A) - I)) == set(components(A, E))
            and len(X) - rank(A) + rank(A - X) <= len(I))


def allowed_regions(V, E, F, rank, Q, K, R):
    a = rank(K)
    flat = frozenset(v for v in V if rank(K | {v}) == a)
    if not Q <= flat:
        return None
    FR = F - frozenset(e for e in F if Q.intersection(e) and e not in R)
    D = adj(V, E - R)
    L = [C | frozenset(v for v in flat - Q if D[v] & C)
         for C in components(Q, E - R)]
    return flat, FR, L


def reconstruct(V, E, F, rank, Q, K, R, extra=(), blocks=None):
    """The constructive kernel: no bound on path length; blocks=None asks for cycle."""
    if not Q or not K or not cyclic(rank, K) or rank(K) == 0:
        return None
    T = Q | K | frozenset(extra)
    data = allowed_regions(V, E, F, rank, Q, K, R)
    if data is None:
        return None
    flat, FR, regions = data
    if not T <= flat:
        return None
    if blocks is None:
        for L in regions:
            J = tree_or_cycle(L, induced(FR, L), True)
            if J:
                A = T | endpoints(J)
                assert witness(V, E, F, rank, A, J)
                return A, J
        return None
    if not blocks or any(len(P) < 2 for P in blocks):
        return None
    B = frozenset().union(*blocks)
    if not B <= T or sum(map(len, blocks)) != len(B):
        return None
    if rank(T - B) > rank(K) - len(blocks):
        return None
    U = frozenset()
    for P in blocks:
        for L in regions:
            J = spanning_paths(L, FR, P)
            if J:
                U |= J
                break
        else:
            return None
    # Paths may overlap or merge different guessed components. No need for
    # vertex-disjointness: merging only helps the rank inequality.
    J = tree_or_cycle(endpoints(U), U)
    A = T | endpoints(J)
    assert witness(V, E, F, rank, A, J)
    return A, J


def partitions(S, limit):
    """All partitions of arbitrary subsets into <=limit blocks of size >=2."""
    S = tuple(sorted(S))
    def go(i, blocks):
        if i == len(S):
            if blocks and all(len(P) >= 2 for P in blocks):
                yield tuple(map(frozenset, blocks))
            return
        x = S[i]
        yield from go(i + 1, blocks)
        for j in range(len(blocks)):
            new = [P.copy() for P in blocks]
            new[j].append(x)
            yield from go(i + 1, new)
        if len(blocks) < limit:
            yield from go(i + 1, blocks + [[x]])
    yield from go(0, [])


def find_obstruction(V, E, F, rank):
    """Return a witness or None, in n^{O(d)} time, d=rank(V)."""
    if not F:
        return None
    V = endpoints(E)  # discard old isolated vertices (dual loops)
    d = rank(V)
    for K in subsets(V, 2*d):
        a = rank(K)
        if a == 0 or len(K) < 2 or not cyclic(rank, K):
            continue
        flat = frozenset(v for v in V if rank(K | {v}) == a)
        # Cycle search. Q covers all selected-cycle vertices, not necessarily
        # the entire flat; it may be disconnected.
        for Q in subsets(flat, 6*a):
            if not Q:
                continue
            incident = frozenset(e for e in F if Q.intersection(e))
            for R in subsets(incident, 12*a):
                ans = reconstruct(V, E, F, rank, Q, K, R)
                if ans is not None:
                    return ans
        # Forest search. Extra terminals ensure every original selected tree
        # has at least two terminals; there is no enumeration of its paths.
        for Q in subsets(flat, 4*a):
            if not Q:
                continue
            incident = frozenset(e for e in F if Q.intersection(e))
            for extra in subsets(flat - (Q | K), 2*a):
                T = Q | K | extra
                for blocks in partitions(T, a):
                    B = frozenset().union(*blocks)
                    if rank(T - B) > a - len(blocks):
                        continue
                    for R in subsets(incident, 14*a):
                        ans = reconstruct(V, E, F, rank, Q, K, R, extra, blocks)
                        if ans is not None:
                            return ans
    return None


def core(rank, A):
    B = frozenset()
    for v in sorted(A):
        if rank(B | {v}) > rank(B):
            B |= {v}
    K = B
    for b in B:
        x = next(x for x in sorted(A - B)
                 if rank((B - {b}) | {x}) == rank(B))
        K |= {x}
    assert cyclic(rank, K) and rank(K) == rank(A) and len(K) <= 2*rank(A)
    return K


def dominating(A, H):
    D = adj(A, H)
    Q = set()
    for C in components(A, H):
        q = {min(C)}
        while True:
            near = q | set().union(*(D[v] for v in q))
            if near >= C:
                break
            x, y = min((x, y) for x in C - near for y in D[x] & near)
            q.update((x, y))
        Q |= q
    return frozenset(Q)


def guided(V, E, F, rank, A, I):
    """Extract small guesses from any witness, then forget its long paths."""
    A = A & endpoints(E)
    a = rank(A)
    J = tree_or_cycle(endpoints(I), I, True)
    if J:
        H = induced(E, A) - J
        Q, K = dominating(A, H), core(rank, A)
        R = frozenset(e for e in J if Q.intersection(e))
        assert len(Q) <= 6*a and len(R) <= 12*a
        return reconstruct(V, E, F, rank, Q, K, R), 'cycle'
    H = induced(E, A) - I
    X = endpoints(I)
    Q, K = dominating(A, H), core(rank, A)
    C = components(X, I)
    extra = endpoints(min(induced(I, Cj)) for Cj in C)
    T = Q | K | extra
    blocks = tuple(T & Cj for Cj in C)
    J = frozenset().union(*(spanning_paths(Cj, I, P) for Cj, P in zip(C, blocks)))
    R = frozenset(e for e in J if Q.intersection(e))
    assert len(Q) <= 4*a and len(R) <= 14*a and len(C) <= a
    return reconstruct(V, E, F, rank, Q, K, R, extra, blocks), 'forest'


def complete(n):
    return frozenset(combinations(range(n), 2))


def cycle(n):
    return frozenset(edge(i, (i+1) % n) for i in range(n))


def uniform(d):
    return lru_cache(None)(lambda S: min(d, len(S)))


def literal_witnesses(V, E, F, rank):
    for A in subsets(V, len(V)):
        if not cyclic(rank, A):
            continue
        FE = induced(F, A)
        for I in subsets(FE, len(FE)):
            if witness(V, E, F, rank, A, I):
                yield A, I


def tests():
    rng = Random(168902)
    cases = [('K3', 3, complete(3), uniform(1)), ('K4', 4, complete(4), uniform(1)),
             ('C4', 4, cycle(4), uniform(2)), ('K5', 5, complete(5), uniform(1))]
    count = {'forest': 0, 'cycle': 0, 'changed': 0, 'full': 0}
    for label, n, E, rank in cases:
        V = frozenset(range(n))
        for A, I in literal_witnesses(V, E, E, rank):
            # Include random additional edges, so reconstruction need not
            # reproduce the original selected forest/cycle or its residual.
            F = I | frozenset(e for e in E-I if rng.randrange(2))
            out, kind = guided(V, E, F, rank, A, I)
            assert out is not None and witness(V, E, F, rank, *out)
            count[kind] += 1
            count['changed'] += out != (A, I)
        # Exhaustive tiny supports using the actual search, not just the
        # guided construction. K4 negative cases are larger; sample four.
        if n == 3:
            FF = subsets(E, len(E))
        elif label == 'K4':
            FF = [frozenset(), frozenset({(0,1)}),
                  frozenset({(0,1),(1,2),(2,3)}), E]
        else:
            continue
        for F in FF:
            expected = next(literal_witnesses(V, E, F, rank), None)
            actual = find_obstruction(V, E, F, rank)
            assert bool(expected) == bool(actual), (label,F,expected,actual)
            count['full'] += 1
    # Rank-two nonuniform example: disjoint union of two four-vertex
    # cliques. The supplied rank is the exact old dual rank.
    E = frozenset(combinations(range(4),2)) | frozenset(combinations(range(4,8),2))
    V = frozenset(range(8))
    @lru_cache(None)
    def rank(S):
        return int(bool(S & set(range(4)))) + int(bool(S & set(range(4,8))))
    for _ in range(120):
        F = frozenset(e for e in E if rng.randrange(2))
        A = frozenset(v for v in V if rng.randrange(3))
        I = frozenset(e for e in induced(F,A) if rng.randrange(2))
        if witness(V,E,F,rank,A,I):
            out, kind = guided(V,E,F,rank,A,I)
            assert out is not None and witness(V,E,F,rank,*out)
            count[kind] += 1
            count['changed'] += out != (A,I)
    print('PASS',count)


if __name__ == '__main__':
    tests()
