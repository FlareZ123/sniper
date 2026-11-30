#!/usr/bin/env python3
"""Direct degree-recomputed strong-domination checker for the Agent 29 bipartite construction.
Python 3, dependency-free; computes exact optimum as a unit-cost set cover of all
surviving vertices. No reduction-specific assumptions in exact_gamma().
"""
from functools import lru_cache
from itertools import combinations


def bits(x):
    while x:
        l = x & -x
        yield l.bit_length() - 1
        x ^= l


def exact_gamma(adj, residual):
    vs = list(bits(residual))
    deg = {v: (adj[v] & residual).bit_count() for v in vs}
    cover = {}
    options = {v: [] for v in vs}
    for v in vs:
        c = 1 << v
        for w in bits(adj[v] & residual):
            if deg[v] >= deg[w]:
                c |= 1 << w
        cover[v] = c
        for w in bits(c):
            options[w].append(v)
    forced = {opt[0] for opt in options.values() if len(opt) == 1}
    rem = residual
    for v in forced:
        rem &= ~cover[v]

    @lru_cache(None)
    def go(r):
        if not r:
            return 0
        pivot = min(bits(r), key=lambda v: len(options[v]))
        masks = sorted({cover[v] & r for v in options[pivot]}, key=int.bit_count, reverse=True)
        maximal = []
        for m in masks:
            if not any(m & ~q == 0 for q in maximal):
                maximal.append(m)
        return 1 + min(go(r & ~m) for m in maximal)

    return len(forced) + go(rem)


def build(sets, universe, e, k):
    adj = []
    def new(count):
        start = len(adj)
        adj.extend([0] * count)
        return list(range(start, start + count))
    def link(A, B):
        for u in A:
            for v in B:
                adj[u] |= 1 << v
                adj[v] |= 1 << u
    choices = [new(k + 1) for _ in sets]
    elements = {x: new(k if x == e else k+1) for x in universe}
    M = sum(map(len, choices))
    N = sum(map(len, elements.values()))
    q = M + k + 1
    dummy = new(q + N + k + 1)
    guards = new(q)
    link([v for vs in choices for v in vs] + dummy, guards)
    for S, vs in zip(sets, choices):
        for x in S:
            link(vs, elements[x])
    for guard in guards:
        A, B = new(3), new(3)
        link(A, B)
        link(A, [guard])
    return adj, elements, q


def tau(sets, U):
    U = set(U)
    for r in range(len(sets) + 1):
        for ss in combinations(sets, r):
            if U <= set().union(*ss):
                return r
    raise AssertionError('not covered')


def run():
    cases = [([{'e'}, {'a'}], ['e', 'a']),
             ([{'e', 'a'}, {'a'}], ['e', 'a'])]
    total = 0
    for k in (1, 2):
        for sets, U in cases:
            adj, elem, q = build(sets, U, 'e', k)
            n = len(adj)
            full = (1 << n) - 1
            checked = 0
            st = None
            g0 = 2*q + tau(sets, U)
            for d in range(k+1):
                for S in combinations(range(n), d):
                    deleted = sum(1 << v for v in S)
                    U2 = [x for x in U if any(not (deleted >> v & 1) for v in elem[x])]
                    expected = 2*q + tau(sets, U2)
                    got = exact_gamma(adj, full ^ deleted)
                    assert got == expected, (k, sets, S, got, expected)
                    if got != g0 and st is None:
                        st = d
                    checked += 1
            assert st == (k if tau(sets, U[1:]) < tau(sets, U) else None)
            # This special (k+1)-deletion removes the entire non-e element type.
            deleted = sum(1 << v for v in elem['a'])
            assert exact_gamma(adj, full ^ deleted) == 2*q + tau(sets, ['e'])
            total += checked
            print(f'PASS k={k} n={n} tau={tau(sets,U)} critical_within_budget={st} all_residuals={checked}', flush=True)
    print(f'PASS {total} direct exact residual checks plus 4 special fallback checks')


if __name__ == '__main__':
    run()
