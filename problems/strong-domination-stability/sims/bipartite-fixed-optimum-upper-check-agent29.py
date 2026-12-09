#!/usr/bin/env python3
"""Direct replay of the bounded upward-witness theorem, standard library only."""
from itertools import combinations
from functools import lru_cache
import random


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def covers(adj, live):
    deg = [(x & live).bit_count() for x in adj]
    return {v: (1 << v) | sum(1 << u for u in bits(adj[v] & live)
                                 if deg[v] >= deg[u])
            for v in bits(live)}


def strong_witness(adj, live, g):
    cov = covers(adj, live)
    opts = {u: tuple(v for v in cov if cov[v] >> u & 1) for u in cov}
    @lru_cache(None)
    def go(left, k):
        if not left:
            return ()
        if not k:
            return None
        if max((c & left).bit_count() for c in cov.values()) * k < left.bit_count():
            return None
        u = min(bits(left), key=lambda x: len(opts[x]))
        for v in sorted(opts[u], key=lambda x: -(cov[x] & left).bit_count()):
            ans = go(left & ~cov[v], k-1)
            if ans is not None:
                return (v,) + ans
        return None
    return go(live, g)


def brute_exists(adj, live, g):
    cov = covers(adj, live)
    for size in range(min(g, len(cov)) + 1):
        for choice in combinations(cov, size):
            union = 0
            for v in choice:
                union |= cov[v]
            if union == live:
                return True
    return False


def upward_witness(adj, a, g):
    """Returns a deletion mask, or None if both parts have at most g vertices."""
    n = len(adj)
    full = (1 << n) - 1
    sides = [(1 << a)-1, full ^ ((1 << a)-1)]
    sizes = [s.bit_count() for s in sides]
    if max(sizes) <= g:
        return None, 'small'
    if min(sizes) <= 2*g:
        return min(sides, key=int.bit_count), 'delete-part'
    orders = [sorted(bits(s), key=lambda v: (-adj[v].bit_count(), v)) for s in sides]
    i = max(range(2), key=lambda j: adj[orders[j][g]].bit_count())
    A, B = sides[i], sides[1-i]
    d = adj[orders[i][g]].bit_count()
    W = sum(1 << v for v in orders[i][:g+1])
    Q = sum(1 << v for v in bits(B) if adj[v].bit_count() > d)
    q = Q.bit_count()
    assert q <= g
    if d-q <= g+1:
        low = [v for v in bits(A) if adj[v].bit_count() <= d][:g+1]
        assert len(low) == g+1
        T = 0
        for v in low:
            T |= adj[v]
        return T, 'isolate'
    S = 0
    for _ in range(q+1):
        live = full & ~(Q | S)
        J = live & ~W
        D = strong_witness(adj, J, g)
        if D is None:
            return Q | S | W, 'query-obstruction'
        high = [v for v in bits(B & live) if (adj[v] & live).bit_count() >= d-q]
        X = sum(1 << v for v in D if A >> v & 1)
        for v in high:
            if not (adj[v] & X):
                assert v in D
                allowed = adj[v] & A & J
                assert allowed
                X |= allowed & -allowed
        assert X.bit_count() <= len(D) <= g
        assert not X & (Q | S | W)
        assert all(adj[v] & X for v in high)
        S |= X
    live = full & ~(Q | S)
    assert all((adj[v] & live).bit_count() < d-q for v in bits(B & live))
    assert all((adj[v] & live).bit_count() >= d-q for v in bits(W))
    return Q | S, 'forced-maxima'


def incidence(a, b, mask):
    adj = [0]*(a+b)
    for i in range(a):
        for j in range(b):
            if mask >> (i*b+j) & 1:
                adj[i] |= 1 << (a+j)
                adj[a+j] |= 1 << i
    return adj


def check(adj, a, g, stats, brute=False):
    T, branch = upward_witness(adj, a, g)
    stats[branch] = stats.get(branch, 0) + 1
    if T is None:
        assert max(a, len(adj)-a) <= g
        return
    live = ((1 << len(adj))-1) & ~T
    assert T.bit_count() <= (g+1)*(2*g+1)
    assert strong_witness(adj, live, g) is None
    if brute:
        assert not brute_exists(adj, live, g)


def main():
    stats = {}
    exact = 0
    for a in range(1, 5):
        for b in range(a, 5):
            for mask in range(1 << (a*b)):
                adj = incidence(a,b,mask)
                for g in range(1,4):
                    check(adj,a,g,stats,True)
                    exact += 1
    print('exhaustive graph/threshold pairs:', exact, 'branches:', stats, flush=True)
    rng = random.Random(20261201)
    stats2 = {}
    for t in range(3500):
        g = rng.randrange(1,7)
        a = rng.randrange(2*g+1, 4*g+11)
        b = rng.randrange(2*g+1, 4*g+11)
        p = rng.choice((.10,.25,.5,.75,.9,1.0))
        mask = sum(1<<j for j in range(a*b) if rng.random()<p)
        check(incidence(a,b,mask),a,g,stats2)
    print('random graph/threshold pairs: 3500; branches:',stats2, flush=True)

if __name__ == '__main__':
    main()
