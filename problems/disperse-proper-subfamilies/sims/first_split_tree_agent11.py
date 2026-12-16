"""Independent checks of the variable-threshold tree recurrence and link classes.

Python 3, deterministic. Analytic proofs do not depend on this finite sample.
A leaf is an integer; an internal node is (left, right, cap0).
"""
from itertools import combinations
from random import Random

rng = Random(20261203)


def leaves(T):
    if isinstance(T, int):
        return (T,)
    return leaves(T[0]) + leaves(T[1])


def make_tree(V, k, allowed):
    if len(V) == 1:
        return V[0]
    i = rng.randrange(1, len(V))
    return (make_tree(V[:i], k, allowed), make_tree(V[i:], k, allowed),
            rng.choice(allowed))


def edge(T, Q):
    if isinstance(T, int):
        raise ValueError("a k-set must split")
    L, R, a = T
    left = set(leaves(L))
    p = sum(v in left for v in Q)
    if p == len(Q):
        return edge(L, Q)
    if p == 0:
        return edge(R, Q)
    return int(p > a)


def recurrence(T, k):
    if isinstance(T, int):
        return 1, 1
    L, R, a = T
    b = k - 1 - a
    nL, nR = len(leaves(L)), len(leaves(R))
    xL, yL = recurrence(L, k)
    xR, yR = recurrence(R, k)
    small = min(nL + nR, k - 1)
    return (max(small, xL, xR + min(nL, a)),
            max(small, yR, yL + min(nR, b)))


def forbidden_four(V, adj):
    # Degree multisets uniquely characterize P4, C4 and 2K2 on four vertices.
    types = set()
    for Q in combinations(V, 4):
        d = tuple(sorted(sum(adj(x, y) for y in Q if y != x) for x in Q))
        if d == (1, 1, 2, 2):
            types.add('P4')
        if d == (2, 2, 2, 2):
            types.add('C4')
        if d == (1, 1, 1, 1):
            types.add('2K2')
    return types


def brute(T, k):
    V = leaves(T)
    E = {Q: edge(T, Q) for Q in combinations(V, k)}
    h = [0, 0]
    for size in range(len(V) + 1):
        for S in combinations(V, size):
            colors = {E[Q] for Q in combinations(S, k)}
            for c in (0, 1):
                if 1-c not in colors:
                    h[c] = size
    assert tuple(h) == recurrence(T, k), (T, k, h, recurrence(T, k))
    return E


def run():
    trees = local = links = fours = 0
    for k in range(3, 8):
        regimes = [('cograph', tuple(range(1, k-1)))]
        if k >= 4:
            regimes += [('TP', (1,)), ('coTP', (k-2,))]
        if k >= 5:
            regimes += [('threshold', tuple(range(2, k-2)))]
        for mode, caps in regimes:
            for _ in range(25):
                n = rng.randrange(k, 11)
                T = make_tree(tuple(range(n)), k, caps)
                V = leaves(T)
                E = brute(T, k)
                trees += 1
                permitted = {0, 1, k, k+1} | {k-a for a in caps}
                for Q in combinations(V, k+1):
                    assert sum(E[S] for S in combinations(Q, k)) in permitted
                    local += 1
                for A in combinations(V, k-2):
                    U = tuple(x for x in V if x not in A)
                    bad = forbidden_four(U, lambda x, y: E[tuple(sorted(A+(x,y)))])
                    assert 'P4' not in bad, (T, k, A, bad)
                    if mode in ('TP', 'threshold'):
                        assert 'C4' not in bad, (T, k, A, bad)
                    if mode in ('coTP', 'threshold'):
                        assert '2K2' not in bad, (T, k, A, bad)
                    links += 1
                    fours += len(list(combinations(U, 4)))
    # On a labelled P5, C5, and their complements, the majority triple lift
    # has an induced P4 in the middle-vertex link. Check directly.
    V = tuple(range(5))
    for cycle in (False, True):
        for complement in (False, True):
            G = {frozenset((i,i+1)) for i in range(4)}
            if cycle:
                G.add(frozenset((0,4)))
            def g(x,y):
                return (frozenset((x,y)) in G) ^ complement
            def maj(x,y,z):
                return sum((g(x,y),g(x,z),g(y,z))) >= 2
            assert 'P4' in forbidden_four((0,1,3,4), lambda x,y: maj(2,x,y))
    print(f'PASS: {trees} variable trees, {local} local sets, {links} links, '
          f'{fours} induced 4-sets, 4 majority-lift forbidden witnesses')


if __name__ == '__main__':
    run()
