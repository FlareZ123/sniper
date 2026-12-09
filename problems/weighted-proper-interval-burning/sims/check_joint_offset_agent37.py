"""Exact diagnostics for the A37 joint-offset improvement.
Pinned companion helpers: check_zero_demand_rounding_agent37.py,
blob 2d911db1f8f691763f43221c3c85b5f0696317b6.
No external dependencies. The analytic proof establishes all input sizes.
"""
from fractions import Fraction as Q
from math import isqrt
from itertools import product
from collections import Counter
from check_zero_demand_rounding_agent37 import (
    rng, stats as sibling_stats, intervals, load, profile, sparsify,
    charges, terminal, make_instance,
)

rng.seed(371207)
stats = Counter()
ROWS = [
    (1, 24, 0, Q(0)), (25, 72, 2, Q(6)),
    (73, 96, 3, Q(12)), (97, 200, 4, Q(16)),
    (201, 300, 5, Q(21)), (301, 336, 6, Q(26)),
    (337, 448, 7, Q(30)), (449, 648, 8, Q(34)),
    (649, 810, 9, Q(77, 2)), (811, 968, 10, Q(43)),
    (969, 1214, 11, Q(237, 5)), (1215, 1248, 12, Q(52)),
    (1249, 1456, 13, Q(56)), (1457, 1457, 14, Q(60)),
]


def ceil(x):
    return (x.numerator + x.denominator - 1) // x.denominator


def band(F):
    return next((m, u) for lo, hi, m, u in ROWS if lo <= F <= hi)


def bound(F):
    if F == 0:
        return Q(0)
    m, u = band(F)
    return Q(F, 2*m) + u if m else Q(F, 2)


def offset_options(block, d, k):
    a, b, S = block
    if b-a <= k:
        return [(0, Q(0), Q(0), [])]
    opts = []
    for s in range(k):
        cuts = [j for j in range(a+1, b) if (j-a) % k == s]
        d0, d1 = charges(a, b, S, cuts, d)
        opts.append((len(cuts), d0, d1, cuts))
    assert sum(o[0] for o in opts) == b-a-1
    assert max(o[0] for o in opts)-min(o[0] for o in opts) <= 1
    return opts


def choose_offsets(options, brute=False):
    # Collapse each block's alternatives to its best choice at each of
    # the at-most-two adjacent possible raw cut counts.
    best = []
    raw_mean = Q(0)
    charge_mean = Q(0)
    for opts in options:
        raw_mean += sum((Q(o[0]) for o in opts), Q(0))/len(opts)
        charge_mean += sum((o[2] for o in opts), Q(0))/len(opts)
        by_count = {}
        for o in opts:
            if o[0] not in by_count or (o[2], o[1], o[3]) < (by_count[o[0]][2], by_count[o[0]][1], by_count[o[0]][3]):
                by_count[o[0]] = o
        choices = sorted(by_count.values(), key=lambda o: o[0])
        assert len(choices) <= 2 and choices[-1][0]-choices[0][0] <= 1
        best.append(choices)
    low = sum(v[0][0] for v in best)
    b = ceil(raw_mean)-low
    assert b >= 0
    gains = sorted(((v[0][2]-v[1][2], i) for i, v in enumerate(best) if len(v)==2), reverse=True)
    high = {i for gain, i in gains[:b] if gain > 0}
    chosen = [v[int(i in high)] for i, v in enumerate(best)]
    count = sum(o[0] for o in chosen)
    d1 = sum((o[2] for o in chosen), Q(0))
    assert count <= ceil(raw_mean) and d1 <= charge_mean
    if brute:
        optimum = min(sum((o[2] for o in v), Q(0)) for v in product(*best)
                      if sum(o[0] for o in v) <= ceil(raw_mean))
        assert d1 == optimum
        stats['greedy_bruteforce'] += 1
    stats['offset_choices'] += len(options)
    return chosen, raw_mean, charge_mean


def phase(blocks, d, R, m):
    F = sum(b-a for a,b,S in blocks)
    k = 2*(m+1)
    H = k*m
    assert H < F
    f = profile(blocks, d, R)
    M = f[0]
    P = f[1] if R>1 else Q(0)
    assert P <= M and P <= F-M
    opts = [offset_options(block, d, k) for block in blocks]
    chosen, cmean, d1mean = choose_offsets(opts, len(blocks)<=14)
    D0 = sum((o[1] for o in chosen), Q(0))
    D1 = sum((o[2] for o in chosen), Q(0))
    assert D0 <= sum(o[0] for o in chosen) <= ceil(cmean)
    assert cmean <= Q(F-1, k)
    assert D0 <= Q(F, 2*m)
    assert D1 <= d1mean <= (F-M-P)/k
    chunks = []
    for (a,b,S), o in zip(blocks, chosen):
        for u,v in intervals([a]+o[3]+[b]):
            T = {}
            for p,w in S.items():
                q = (u,)+tuple(x for x in p if u<x<v)+(v,)
                T[q] = T.get(q,Q(0))+w
            chunks.append((u,v,T))
    assert all(v-u<=k for u,v,S in chunks)
    h = profile(chunks,d,R)
    assert h[0] == M+D0
    assert all(h[r] <= f[r]+D1 for r in range(1,R))
    out = sparsify(chunks,d,R,m)
    g = profile(out,d,R)
    assert max(g[r]-f[r] for r in range(R)) <= Q(F,2*m)
    frac = [(a,b,S) for a,b,S in out if len(S)>1]
    fixed = [(a,b,S) for a,b,S in out if len(S)==1]
    assert sum(b-a for a,b,S in frac) <= H
    stats['phases'] += 1
    return frac,fixed


def solve(blocks, d, R):
    F0 = sum(b-a for a,b,S in blocks)
    f = profile(blocks,d,R)
    fixed = []
    while blocks:
        F = sum(b-a for a,b,S in blocks)
        m = band(F)[0] if F<=1457 else (isqrt(2*F)+2)//4
        if not m:
            fixed += terminal(blocks,d,R)
            break
        blocks, done = phase(blocks,d,R,m)
        fixed += done
    g = profile(fixed,d,R)
    E = max(g[r]-f[r] for r in range(R))
    assert E <= 0 or 72*E*E <= 625*F0
    assert all(len(S)==1 for a,b,S in fixed)
    stats['instances'] += 1


def arithmetic():
    for i, (l,h,m,u) in enumerate(ROWS):
        assert l == (ROWS[i-1][1]+1 if i else 1)
        if m:
            H = 2*m*(m+1)
            assert H<l and bound(H)<=u
        for F in range(l,h+1):
            assert 72*bound(F)**2 <= 625*F
            assert bound(F)>=bound(F-1)
            stats['finite_arithmetic'] += 1
    for m in range(14,10001):
        assert 12+25*m <= 2*m*(m-1)
        assert m*(m+1)<(2*m-1)**2
        assert 2*m*(m+1)<=(2*m-1)**2
        stats['large_arithmetic'] += 1
    # Literal random adjacent-count alternatives, including zero/negative gains.
    for _ in range(300):
        options = []
        for _ in range(rng.randrange(1,10)):
            low = rng.randrange(0,20)
            opts = []
            for _ in range(rng.randrange(2,7)):
                c = low+rng.randrange(0,2)
                opts.append((c,Q(0),Q(rng.randrange(0,101),17),[]))
            options.append(opts)
        choose_offsets(options, True)
        stats['synthetic_offset_cases'] += 1


if __name__ == '__main__':
    arithmetic()
    for _ in range(72):
        N = rng.randrange(3,151)
        R = rng.randrange(2,15)
        groups = rng.randrange(1,min(11,N)+1)
        support = rng.randrange(2,7)
        solve(*make_instance(N,R,groups,support))
    for N in [200,257,350,500,700,1000,1500,1800]:
        solve(*make_instance(N,8,7,3))
    print('PASS', dict(stats), 'sibling pivots', sibling_stats['pivots'])
