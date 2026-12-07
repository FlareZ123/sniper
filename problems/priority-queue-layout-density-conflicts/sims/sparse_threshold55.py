#!/usr/bin/env python3
"""Sparse linked-bundle reduction and exact live-threshold optimization.

No third-party packages. We test every subset of small boxed instances
against literal endpoint assignments; no external FPT solver is simulated
or claimed.  The sparse graph is the exact input to KKPW Theorem 4.1.
"""
from collections import defaultdict, deque
from dataclasses import dataclass
from itertools import product
import random


@dataclass(frozen=True)
class Copy:
    a: int
    l: int
    u: int
    c: int
    w: int = 1


def arcs(A):
    return [[j for j, y in enumerate(A) if x.a < y.a <= x.l]
            for x in A]


def closure(A, E, keep):
    # Independent explicit reachability (not the two-record recurrence).
    R = []
    for i in range(len(A)):
        todo = [i] if keep >> i & 1 else []
        seen = set(todo)
        while todo:
            v = todo.pop()
            for y in E[v]:
                if keep >> y & 1 and y not in seen:
                    seen.add(y)
                    todo.append(y)
        R.append(seen)
    return R


def bad_sources(A, E, keep):
    R = closure(A, E, keep)
    return {i for i, x in enumerate(A) if keep >> i & 1
            and any(A[y].c != x.c and any(A[z].l > x.u for z in R[y])
                    for y in E[i])}


def literal(A, domain, keep):
    K = [i for i in range(len(A)) if keep >> i & 1]
    D = [[b for b in domain if A[i].l <= b <= A[i].u] for i in K]
    for e in product(*D):
        if all(not (A[i].a < A[j].a <= e[p] < e[q] and A[i].c != A[j].c)
               for p, i in enumerate(K) for q, j in enumerate(K)):
            return True
    return False


def sparse_graph(A):
    n = len(A)
    E = arcs(A)
    R = closure(A, E, (1 << n) - 1)
    rel = {}
    for U in sorted({x.u for x in A}):
        F = set().union(*(R[y] for i, x in enumerate(A) if x.u == U
                         for y in E[i] if A[y].c != x.c))
        H = {v for v in range(n) if any(A[z].l > U for z in R[v])}
        if F & H:
            rel[U] = F & H
    G = defaultdict(list)
    s, t = ('s',), ('t',)

    def edge(u, v, gate=None):
        G[u].append((v, gate))

    for i, x in enumerate(A):
        edge(s, ('q', i), i)
        for y in E[i]:
            if A[y].c != x.c and y in rel.get(x.u, ()):
                edge(('q', i), ('i', x.u, y))
    for U, V in rel.items():
        for v in V:
            pin, pout = ('i', U, v), ('o', U, v)
            edge(pin, pout, v)
            edge(pout, s)  # safe return to the global source links the bundle
            if A[v].l > U:
                edge(pout, t)
            for y in E[v]:
                if y in V:
                    edge(pout, ('i', U, y))
    for v in range(n):
        layers = [U for U, V in rel.items() if v in V]
        for j, U in enumerate(layers):
            for W in layers[j + 1:]:
                edge(('i', U, v), ('i', W, v))
                edge(('o', U, v), ('o', W, v))
    return G, rel


def cut_bad(G, keep):
    s, t = ('s',), ('t',)
    todo = [s]
    seen = {s}
    while todo:
        v = todo.pop()
        for w, gate in G[v]:
            if w not in seen and (gate is None or keep >> gate & 1):
                if w == t:
                    return True
                seen.add(w)
                todo.append(w)
    return False


def pair(A, indices):
    """Two earliest records of distinct colors; -1 is absent."""
    I = sorted({i for i in indices if i >= 0}, key=lambda i: (A[i].a, i))
    if not I:
        return (-1, -1)
    f = I[0]
    return (f, next((i for i in I if A[i].c != A[f].c), -1))


def hit(A, p, L, exclude=None):
    f, s = p
    i = s if f >= 0 and A[f].c == exclude else f
    return i >= 0 and A[i].a <= L


def solve_live(A):
    """Return minimum deletion weight and mask for every exact cardinality.

    Group-internal choices use a second DP with a frozen old profile. The
    number of choices at a tied anchor is not an exponential factor.
    """
    n = len(A)
    E = arcs(A)
    active = bad_sources(A, E, (1 << n) - 1)
    by_anchor = defaultdict(list)
    for i, x in enumerate(A):
        by_anchor[x.a].append(i)
    groups = [by_anchor[a] for a in sorted(by_anchor, reverse=True)]
    order = [i for group in groups for i in group]
    full = set(order)
    pos = 0
    live = ()
    empty = (-1, -1)
    states = {( (empty,), 0): (0, 0)}  # profile, deleted count -> weight, mask
    width = 0
    max_states = 1

    def improve(D, key, val):
        if key not in D or val < D[key]:
            D[key] = val

    for group in groups:
        old_suffix = order[:pos]
        pos += len(group)
        suffix = order[:pos]
        left = full.difference(suffix)
        T = {A[i].u for i in left & active}
        low_a = min(A[i].a for i in suffix)
        high_l = max(A[i].l for i in suffix)
        new_live = tuple(sorted(U for U in T if low_a <= U < high_l))
        width = max(width, len(new_live))
        old_index = {U: i + 1 for i, U in enumerate(live)}
        next_states = {}
        for (profile, k), val in states.items():
            def old_record(U):
                if U in old_index:
                    return profile[old_index[U]]
                if not old_suffix or all(A[i].l <= U for i in old_suffix):
                    return empty
                if all(A[i].a > U for i in old_suffix):
                    return profile[0]
                raise AssertionError(('lost live threshold', U, live))

            initial = (profile[0],) + tuple(old_record(U) for U in new_live)
            inner = {(initial, k): val}
            for i in group:
                x = A[i]
                allowed = i not in active or not hit(A, old_record(x.u), x.l, x.c)
                high = [x.l > U or hit(A, old_record(U), x.l) for U in new_live]
                inner_next = {}
                for (p, j), (w, mask) in inner.items():
                    improve(inner_next, (p, j + 1), (w + x.w, mask | (1 << i)))
                    if allowed:
                        q = (pair(A, (*p[0], i)),) + tuple(
                            pair(A, (*r, i)) if h else r for r, h in zip(p[1:], high))
                        improve(inner_next, (q, j), (w, mask))
                inner = inner_next
            for key, value in inner.items():
                improve(next_states, key, value)
        states, live = next_states, new_live
        max_states = max(max_states, len(states))
    ans = {}
    for (_, k), val in states.items():
        improve(ans, k, val)
    return ans, width, max_states


def check(A, B, literal_check=True):
    n = len(A)
    E = arcs(A)
    G, rel = sparse_graph(A)
    optimum = {}
    for keep in range(1 << n):
        bad = bool(bad_sources(A, E, keep))
        assert cut_bad(G, keep) == bad, (A, keep, 'cut')
        if literal_check:
            assert literal(A, B, keep) == (not bad), (A, keep, 'endpoint')
        if not bad:
            mask = ((1 << n) - 1) ^ keep
            k = mask.bit_count()
            val = (sum(x.w for i, x in enumerate(A) if mask >> i & 1), mask)
            if k not in optimum or val < optimum[k]:
                optimum[k] = val
    ans, w, states = solve_live(A)
    assert ans == optimum, (A, ans, optimum, 'DP')
    return 1 << n, w, states, max((sum(v in W for W in rel.values())
                                  for v in range(n)), default=0)


def main():
    rng = random.Random(551215)
    comparisons = 0
    width = 0
    max_states = 0
    for _ in range(600):
        n = rng.randrange(1, 8)
        B = sorted(rng.sample(range(8), rng.randrange(2, 9)))
        A = []
        for i in range(n):
            l, u = sorted(rng.choices(B, k=2))
            a = rng.randrange(l + 1)
            A.append(Copy(a, l, u, rng.randrange(4), rng.randrange(8)))
        nsub, w, s, _ = check(A, B)
        comparisons += nsub
        width = max(width, w)
        max_states = max(max_states, s)
    for _ in range(100):
        n = rng.randrange(8, 11)
        A = []
        for i in range(n):
            a = rng.randrange(10)
            l = rng.randrange(a, 12)
            u = rng.randrange(l, 13)
            A.append(Copy(a, l, u, rng.randrange(3), rng.randrange(20)))
        nsub, w, s, _ = check(A, list(range(13)), False)
        comparisons += nsub
        width = max(width, w)
        max_states = max(max_states, s)
    # Unbounded global number of distinct obstructed thresholds, but only
    # one live threshold and one path-layer per copy: disjoint obstructions.
    for m in (1, 5, 25, 40):
        A = [x for i in range(m) for x in
             (Copy(5*i, 5*i+1, 5*i+1, 0, 4), Copy(5*i+1, 5*i+2, 5*i+2, 1, 7))]
        # Earlier neutral containing interval makes the minimum-arc
        # underlying graph connected without affecting bad paths.
        A.append(Copy(0, 5*m+1, 5*m+1, 2, 1000))
        G, rel = sparse_graph(A)
        assert len(rel) == m
        assert max(sum(v in W for W in rel.values()) for v in range(len(A))) == 1
        ans, w, _ = solve_live(A)
        assert min(z[0] for z in ans.values()) == 4*m
        assert w <= 1
    # Sparse parameter is genuinely not bounded by the optimum: one common
    # high target can be on arbitrarily many different thresholds.
    for m in (2, 10, 30):
        A = [Copy(i, m, m+i, 0) for i in range(m)] + [Copy(m, 2*m, 2*m, 1)]
        A += [Copy(m+i, m+i, m+i, 1) for i in range(1, m)]
        G, rel = sparse_graph(A)
        assert len(rel) == m and all(m in W for W in rel.values())
        # Distinct lower-end comparison classes, even after rank compression.
        assert len({tuple(x.l > U for x in A) for U in rel}) == m
        full = (1 << len(A)) - 1
        assert not cut_bad(G, full ^ (1 << m))
        assert cut_bad(G, full)
    print('PASS 700 boxed instances,', comparisons, 'subset comparisons;')
    print('600 literal endpoint exhaustive instances; max random live width', width,
          'and max states', max_states)
    print('4 unbounded-global-threshold separation cases, 3 optimum-one limitations')


if __name__ == '__main__':
    main()
