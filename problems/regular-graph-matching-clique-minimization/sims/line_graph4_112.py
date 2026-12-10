"""Exact depth-eight cavity certificate for L(B), B simple triangle-free cubic.
Requires Python 3 and SymPy (integer polynomial gcd/exact quotient only).
All polynomials have ascending integer coefficients; no numerical sampling.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from sympy.polys.densearith import dup_exquo
from sympy.polys.euclidtools import dup_gcd
from sympy.polys.domains import ZZ


def trim(a):
    a = list(a)
    while len(a) > 1 and a[-1] == 0:
        a.pop()
    return tuple(a)


@lru_cache(None)
def add(a, b):
    r = list(a) + [0] * max(0, len(b) - len(a))
    for i, c in enumerate(b):
        r[i] += c
    return trim(r)


@lru_cache(None)
def mul(a, b):
    if a == (0,) or b == (0,):
        return (0,)
    r = [0] * (len(a) + len(b) - 1)
    for i, c in enumerate(a):
        for j, d in enumerate(b):
            r[i + j] += c * d
    return trim(r)


@lru_cache(None)
def sub(a, b):
    return add(a, tuple(-v for v in b))


ZERO, ONE = ((0,), (1,)), ((1,), (1,))


@lru_cache(None)
def rat(a, b):
    a, b = trim(a), trim(b)
    assert b[0] > 0 and min(b) >= 0
    if a == (0,):
        return ZERO
    if a == b:
        return ONE
    # Reduction is only an optimization: verify the exact quotients.
    aa, bb = list(a[::-1]), list(b[::-1])
    g = dup_gcd(aa, bb, ZZ)
    c = tuple(dup_exquo(aa, g, ZZ)[::-1])
    d = tuple(dup_exquo(bb, g, ZZ)[::-1])
    gg = tuple(g[::-1])
    assert mul(c, gg) == a and mul(d, gg) == b
    if d[0] < 0:
        c, d = tuple(-v for v in c), tuple(-v for v in d)
    assert d[0] > 0 and min(d) >= 0
    return (c, d)


@lru_cache(None)
def radd(f, g):
    a, b = f
    c, d = g
    return rat(add(mul(a, d), mul(c, b)), mul(b, d))


@lru_cache(None)
def msg(f):
    a, b = f
    return rat(b, add(b, (0,) + a))


@lru_cache(None)
def ge(f, g):
    a, b = f
    c, d = g
    return all(v >= 0 for v in sub(mul(a, d), mul(c, b)))


def prune(S, high):
    # Keep a sufficient envelope for max (high) or min (not high).
    A = []
    for f in sorted(set(S)):
        if any(ge(g, f) if high else ge(f, g) for g in A):
            continue
        A = [g for g in A if not (ge(f, g) if high else ge(g, f))]
        A.append(f)
    assert A
    return tuple(sorted(A))


def sumsets(A, B, high):
    return prune((radd(f, g) for f in A for g in B), high)


@lru_cache(None)
def bounds(E, remaining, high):
    # E is the ordered list of distinct edges forming the line-graph path.
    # Last edge is current; all preceding edges are deleted in B.
    n = 1 + max(max(e) for e in E)
    adj = [set() for _ in range(n)]
    for u, v in E:
        assert u != v and v not in adj[u]
        adj[u].add(v)
        adj[v].add(u)
    cur = E[-1]
    capacity = [3 - len(adj[u]) for u in cur]
    assert min(capacity) >= 0
    if remaining == 0 or sum(capacity) == 0:
        return (ONE if high else rat((1,), (1, sum(capacity))),)
    childhigh = not high
    total = (ZERO,)
    for u, k in zip(cur, capacity):
        if not k:
            continue
        pools = []
        for v in range(n + 1):
            if v < n and (v == u or v in adj[u] or len(adj[v]) == 3
                          or adj[v] & adj[u]):
                continue
            e = tuple(sorted((u, v)))
            pool = bounds(E + (e,), remaining - 1, childhigh)
            # k distinct fresh vertices can have the same canonical child state.
            pools.extend([pool] * (k if v == n else 1))
        opts = set()
        for comb in set(combinations(pools, k)):
            part = (ZERO,)
            for pool in comb:
                part = sumsets(part, pool, childhigh)
            opts.update(part)
        total = sumsets(total, prune(opts, childhigh), childhigh)
    return prune((msg(s) for s in total), high)


# Compact expression DAG used independently in the Lean root-sign check.
TABLE = [(), (0,0), (1,), (1,1), (2,3,3), (4,4), (3,2), (0,0,0),
 (1,7,7), (3,8), (6,9), (5,10,10), (11,11), (0,2,3), (6,13,13),
 (14,14), (6,), (2,2), (17,17), (16,16,18), (15,19,19), (12,20,20),
 (21,21,21,21), (10,14), (23,19,19), (12,24,24), (25,25,25,25),
 (12,24,20), (27,27,27,27), (25,21,25,25), (25,21,25,21),
 (25,21,21,21), (27,21,27,27), (27,21,27,21), (27,21,21,21),
 (27,25,25,25), (27,25,27,25), (27,25,27,27), (27,25,25,21),
 (27,25,27,21), (27,25,21,21)]
ROOTS = [22,26,28,29,30,31,32,33,34,35,36,37,38,39,40]


def main():
    out = bounds(((0, 1),), 8, True)
    assert bounds.cache_info().misses == 4719
    assert len(out) == 15
    table = []
    for row in TABLE:
        s = ZERO
        for i in row:
            s = radd(s, table[i])
        table.append(msg(s))
    assert set(out) == {table[i] for i in ROOTS}
    for a, b in out:
        p = sub(mul((1,6,3), b), mul((1,10,15), a))
        assert min(p) >= 0 and max(p) > 0
    print('PASS: 4719 states; 15 root functions; degrees',
          sorted(len(b)-1 for a,b in out))
    print('PASS: exact DAG equality, all 15 strict cross-polynomial signs')


if __name__ == '__main__':
    main()
