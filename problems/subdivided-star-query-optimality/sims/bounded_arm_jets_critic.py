#!/usr/bin/env python3
"""Exact certificate for bounded-arm spider reconstruction (Critic, 2026-12-05).
Standard Python only. All vector equality is literal integer equality, except
rank certificates where invertible pivots modulo p imply rational full rank.
"""
from collections import Counter, defaultdict
from itertools import product, combinations_with_replacement
from functools import lru_cache

P = 1_000_000_007

@lru_cache(None)
def monomials(s, D):
    def comp(k, n):
        if k == 1:
            yield (n,)
        else:
            for i in range(n + 1):
                for tail in comp(k - 1, n - i):
                    yield (i,) + tail
    return tuple(a for d in range(1, D + 1) for a in comp(s, d))

def prefix(w, s):
    a = [0] * s
    f = {tuple(a): 1}
    for i in w:
        a[i] += 1
        f[tuple(a)] = 1
    return f

def factors(s, L):
    """All normalized factor types (name, polynomial, support size)."""
    fs = []
    for d in range(1, L + 1):
        for w in product(range(s), repeat=d):
            if d == 3 and w[0] == w[2]:
                continue
            fs.append((('P', w), prefix(w, s), len(set(w))))
    if L >= 3:
        for i in range(s):
            for j in range(i, s):
                a = [0] * s
                a[i] += 1
                a[j] += 1
                fs.append((('Q', (i, j)), {(0,) * s: 1, tuple(a): 1}, len({i, j})))
    return fs

def jet(f, s, D):
    """Integer coefficients of (sum x_i d/dx_i) f / f through degree D.
    Recurrence from f*jet = Euler(f), with f(0)=1 and jet(0)=0.
    """
    terms = [(b, v) for b, v in f.items() if any(b)]
    out = {}
    for a in monomials(s, D):
        v = sum(a) * f.get(a, 0)
        for b, c in terms:
            if all(x >= y for x, y in zip(a, b)):
                v -= c * out.get(tuple(x - y for x, y in zip(a, b)), 0)
        if v:
            out[a] = v
    return out

def rank_mod(rows, p=P):
    A = [[x % p for x in r] for r in rows]
    h = 0
    for j in range(len(A[0])):
        i = next((i for i in range(h, len(A)) if A[i][j]), None)
        if i is None:
            continue
        A[i], A[h] = A[h], A[i]
        inv = pow(A[h][j], -1, p)
        A[h] = [x * inv % p for x in A[h]]
        for i in range(h + 1, len(A)):
            a = A[i][j]
            if a:
                A[i] = [(x - a * y) % p for x, y in zip(A[i], A[h])]
        h += 1
        if h == len(A):
            break
    return h

def rank_certificate(L, D, expected):
    for s, m in enumerate(expected, 1):
        fs = [f for _, f, z in factors(s, L) if z == s]
        js = [jet(f, s, D) for f in fs]
        rows = [[j.get(a, 0) for j in js] for a in monomials(s, D) if all(a)]
        assert len(fs) == m and rank_mod(rows) == m
        print('rank PASS', L, D, s, m)

def enum_vectors(V, costs, budget):
    """All nonnegative factor multisets of total degree <= budget, exactly once."""
    zero = (0,) * len(V[0]) if V else ()
    def rec(start, left, v, ids):
        yield v, ids, left
        for i in range(start, len(V)):
            if costs[i] <= left:
                yield from rec(i, left - costs[i], tuple(a + b for a, b in zip(v, V[i])), ids + (i,))
    yield from rec(0, budget, zero, ())

def sparse_certificate(n, L):
    D, N = n - L - 1, n - 1
    for s in range(1, L + 1):
        fs = factors(s, L)
        hi = [f for _, f, z in fs if z == s]
        js = [jet(f, s, D) for f in hi]
        full = [a for a in monomials(s, D) if all(a)]
        rest = [a for a in monomials(s, D) if not all(a)]
        V = [tuple(j.get(a, 0) for a in full) for j in js]
        H = [tuple(j.get(a, 0) for a in rest) for j in js]
        costs = [max(map(sum, f)) for f in hi]
        groups = defaultdict(list)
        pairs = []
        total = 0
        for v, ids, left in enum_vectors(V, costs, N):
            total += 1
            for old, oldleft in groups[v]:
                pairs.append((old, oldleft, ids, left))
            groups[v].append((ids, left))
        if pairs:
            cap = max(max(a, b) for _, a, _, b in pairs)
            lo = [f for _, f, z in fs if z < s and max(map(sum, f)) <= cap]
            lj = [jet(f, s, D) for f in lo]
            W = [tuple(j.get(a, 0) for a in rest) for j in lj]
            wc = [max(map(sum, f)) for f in lo]
            @lru_cache(None)
            def low(b):
                if not lo:
                    return {(0,) * len(rest)}
                return {v for v, _, _ in enum_vectors(W, wc, b)}
            for x, a, y, b in pairs:
                diff = tuple(sum(H[i][j] for i in x) - sum(H[i][j] for i in y) for j in range(len(rest)))
                B = low(b)
                assert not any(tuple(u + v for u, v in zip(diff, w)) in B for w in low(a))
            print('sparse PASS', L, n, s, total, len(pairs), 'low sets', [(b, len(low(b))) for b in range(cap + 1)])
        else:
            print('sparse PASS', L, n, s, total, 0)

def partitions(n, L, lo=1):
    if n == 0:
        yield ()
    else:
        for a in range(lo, min(n, L) + 1):
            for tail in partitions(n - a, L, a):
                yield (a,) + tail

def connected_sets(lens):
    n = 1 + sum(lens)
    adj = [0] * n
    j = 1
    for l in lens:
        prev = 0
        for v in range(j, j + l):
            adj[prev] |= 1 << v
            adj[v] |= 1 << prev
            prev = v
        j += l
    out = []
    for mask in range(1, 1 << n):
        seen = mask & -mask
        while True:
            reach = seen
            for i in range(n):
                if seen >> i & 1:
                    reach |= adj[i] & mask
            if reach == seen:
                break
            seen = reach
        if seen == mask:
            out.append(tuple(i for i in range(n) if mask >> i & 1))
    return out

def deck(words, sets, n, k=4):
    B = n + 1
    vals = [1] + [B ** a for w in words for a in w]  # center label 0
    return tuple(sorted(Counter(sum(vals[i] for i in C) for C in sets).items()))

def order8():
    total = 0
    n, k = 8, 4
    for lens in partitions(n - 1, 3):
        if len(lens) < 3:
            continue
        sets = connected_sets(lens)
        opts = [combinations_with_replacement(tuple(product(range(k), repeat=l)), m) for l, m in sorted(Counter(lens).items())]
        seen = set()
        for blocks in product(*opts):
            words = tuple(w for block in blocks for w in block)
            sig = deck(words, sets, n, k)
            assert sig not in seen, (lens, words)
            seen.add(sig)
        total += len(seen)
        print('order8 PASS', lens, len(seen))
    print('order8 total', total)
    assert deck(((0,), (0,1), (1,0,1)), connected_sets((1,2,3)), 7) == deck(((1,), (1,0), (0,0,1)), connected_sets((1,2,3)), 7)
    assert deck(((0,), (0,1), (1,0,0,1,0)), connected_sets((1,2,5)), 9) == deck(((0,), (1,0), (0,1,0,0,1)), connected_sets((1,2,5)), 9)
    print('negative controls PASS')

if __name__ == '__main__':
    rank_certificate(3, 6, (3, 7, 6))
    rank_certificate(4, 10, (4, 21, 42, 24))
    sparse_certificate(9, 3)
    for n in (12, 13, 14):
        sparse_certificate(n, 4)
    order8()
