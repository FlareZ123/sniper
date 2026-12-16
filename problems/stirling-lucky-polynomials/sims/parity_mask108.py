"""Exact scalar bounds for parity-specific exterior endpoint/time masks and even-two pure states.
Run: python parity_mask108.py --mixed 6 --pure 9
"""
from argparse import ArgumentParser
from collections import Counter, defaultdict
from itertools import product
from math import comb, factorial
from functools import lru_cache
from odd_unit_deque108 import carries, chains
from even_two108 import literal as even_two_paths


def paths(c):
    if not any(c):
        yield ()
        return
    q = carries(c)
    q += list(range(q[-1]-1, -1, -1))
    h = max((i for i, a in enumerate(c) if a == 1), default=-1)
    for j, a in enumerate(c):
        if not (a == 2 and j > h or a == 1 and j == h):
            continue
        b = j
        while q[b] > 0:
            b += 1
        for tail in paths(c[:j]+(a-1,)+c[j+1:]):
            yield ((j, b),)+tail


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def mask_bound(c, w, pi, D):
    """Record either endpoint set or time set of the opposite parity (choose per size).
    D is a nonnegative displacement threshold on the opposite parity. No cap required.
    """
    n = len(c)
    e = carries(c)[-1]
    M = sum(d % 2 == pi for d in w)
    H = len(w)-M
    long = sum(d % 2 != pi and d > D for d in w)
    short = sum(d % 2 != pi and 0 < d <= D for d in w)
    forced_long = sum(d % 2 != pi and d > D and d >= n for d in w)
    forced_short = sum(d % 2 != pi and 0 < d <= D and d >= n for d in w)
    forced_own = sum(d % 2 == pi and d >= n for d in w)
    own_positive = sum(d % 2 == pi and d > 0 for d in w)
    low = min(D, e)
    total = 0
    for s in range(max(0, e-M), min(e, H, long+short)+1):
        r = e-s
        if not forced_own <= r <= own_positive:
            continue
        endpoints = sum(C(low, u)*C(e-low, s-u) for u in range(low+1) if 0 <= s-u <= long)
        times = sum(C(short-forced_short, v-forced_short)*C(long-forced_long, s-v-forced_long)
                    for v in range(min(D, short)+1))
        total += min(endpoints, times)*factorial(M)//factorial(r)
    return total


def cluster_info(c):
    # Delete only initially unoccupied zero coordinates, preserving every interval length.
    q = carries(c)
    c = tuple(x for j, x in enumerate(c) if x or (j and q[j-1]))
    cs = []
    R = 0
    run = 0
    for j, x in enumerate(c):
        if x == 2:
            if not cs or j-cs[-1][-1] > 2:
                cs.append([])
            cs[-1].append(j)
            run += 1
        else:
            R += run//2
            run = 0
    R += run//2
    return cs, R


@lru_cache(None)
def even_orbit_poly(t, R):
    p = [1]
    for _ in range(R):
        z = [0]*(len(p)+2)
        for i, a in enumerate(p):
            z[i] += 2*a
            z[i+1] += 2*a
            z[i+2] += a
        p = z
    for _ in range(t-2*R):
        z = [0]*(len(p)+1)
        for i, a in enumerate(p):
            z[i] += a
            z[i+1] += a
        p = z
    return p


@lru_cache(None)
def pure_bounds(t, e, b, R, K):
    g = t-e
    z = t-b
    B = min(C(b+K-1, b), C(z+K-1, z), C(t, b))
    fac = factorial(t)
    return {
        'endpoint': sum(C(min(2, e), s)*fac//factorial(e-s) for s in range(min(2, e)+1)),
        'projection': B*factorial(min(t, g+2)),
        'chain': K**b*factorial(z),
        'chain_weight': B*factorial(b)*factorial(z)//2**max(0, b-K),
        'odd_order': fac*sum(C(R, k) for k in range(min(b, R)+1))//2**R,
        'even_order': fac*even_orbit_poly(t, R)[b]//(2**R*C(t, b)),
    }


def mixed(max_n):
    stats = Counter()
    for n in range(1, max_n+1):
        for c in product(range(3), repeat=n):
            if not any(c):
                continue
            g = Counter(tuple(b-j for j, b in path) for path in paths(c))
            for w, count in g.items():
                for pi in range(2):
                    for D in (0, 1, 2, 3, 5):
                        assert mask_bound(c, w, pi, D) >= count, (c, w, count, pi, D)
                        stats['mask_bounds'] += 1
                stats['fibers'] += 1
                stats['histories'] += count
        print('mixed', n, dict(stats), flush=True)


def pure(max_n):
    stats = Counter()
    for n in range(1, max_n+1):
        for c in product((0, 2), repeat=n):
            if not any(c):
                continue
            t = c.count(2)
            e = carries(c)[-1]
            cs, R = cluster_info(c)
            K = len(cs)
            assert 1 <= K <= min(2*R-e+2, (t-e)//2+1)
            groups = defaultdict(Counter)
            for path in even_two_paths(c):
                w = tuple(b-j for j, b in path)
                B = tuple(sorted(j for j, b in path if b-j == 2))
                # Local propagation across both 1 and 2 gaps.
                times = {j: i for i, (j, b) in enumerate(path) if b-j == 2}
                last = {j: i for i, (j, b) in enumerate(path)}
                for j in B:
                    for k in (j+1, j+2):
                        if k<n and c[k]==2:
                            assert k in times and last[k]<times[j]
                            stats['gap_propagation'] += 1
                A = {j+1 for j, b in path if (b-j)%2}
                E = {b for j, b in path if (b-j)%2}
                row = chains(A, E, set(), set())
                assert row is not None and row[1]
                k = sum(x<=n for x in E)
                assert k<=t-e+2
                groups[w][B] += 1
                stats['histories'] += 1
            for w, G in groups.items():
                b = w.count(2)
                N = sum(G.values())
                vals = pure_bounds(t, e, b, R, K)
                assert all(x>=N for x in vals.values()), (c, w, N, vals)
                for B, count in G.items():
                    assert count<=factorial(min(t,t-e+2))
                stats['fibers'] += 1
                stats['conditional_B'] += len(G)
                stats['scalar_bounds'] += len(vals)
                stats['target_certified'] += min(vals.values())<=factorial(t-e//2)
        print('pure', n, dict(stats), flush=True)


if __name__ == '__main__':
    p = ArgumentParser()
    p.add_argument('--mixed', type=int, default=6)
    p.add_argument('--pure', type=int, default=9)
    a = p.parse_args()
    mixed(a.mixed)
    pure(a.pure)
    print('PASS', flush=True)
