#!/usr/bin/env python3
"""Literal rank-band/dyadic residual checks; standard library only.
Run: python3 lifetime_bands.py. Geometry and asymptotics are analytic.
"""
from collections import Counter, defaultdict
from itertools import product
import random


def ordered(M):
    p = len(M[0])
    for i, u in enumerate(M):
        for v in M[i+1:]:
            seen = False
            for a, b in zip(u, v):
                if a > b:
                    seen = True
                if a < b and seen:
                    return False
    return True


def trace(M):
    q, p = len(M), len(M[0])
    pi = sorted(range(q), key=lambda i: (tuple(-x for x in M[i]), i))
    states, swaps = [], Counter()
    crossed = set()
    for j in range(p):
        for k in range(1, q):
            x = k
            while x and M[pi[x]][j] > M[pi[x-1]][j]:
                a, b = pi[x-1], pi[x]
                pair = tuple(sorted((a, b)))
                assert pair not in crossed
                crossed.add(pair)
                swaps[x] += 1
                pi[x-1], pi[x] = b, a
                x -= 1
        states.append(tuple(pi))
    return states, swaps


def dyadic(l, r):
    # Half-open zero-based [l,r), maximal aligned dyadic intervals.
    out = []
    while l < r:
        t = 1
        while l % (2*t) == 0 and l + 2*t <= r:
            t *= 2
        out.append((l, t))
        l += t
    assert all(v <= 2 for v in Counter(t for _, t in out).values())
    return out


def certify(M, b):
    q, p = len(M), len(M[0])
    states, C = trace(M)
    k = [sum(M[u][j] for u in range(q)) for j in range(p)]
    J = {h for h in range(1, q) if any(0 < x < q and abs(h-x) < b for x in k)}
    A = sum(C[h] for h in J)
    choices = []
    for s in range(b):
        grid = sorted({0, q} | {h for h in range(1, q) if h % b == s})
        a = [max(h for h in grid if h <= x) for x in k]
        e = [min(h for h in grid if h >= x) for x in k]
        B = sorted({0, q} | set(a) | set(e))
        assert set(B[1:-1]) <= J
        choices.append((sum(C[h] for h in B[1:-1]), B, a, e))
    assert sum(c for c, *_ in choices) <= A
    c, B, a, e = min(choices)
    assert c*b <= A
    # Each state yields band membership; collect maximal query runs.
    rankband = [next((lo, hi) for lo, hi in zip(B, B[1:]) if lo < h <= hi)
                for h in range(1, q+1)]
    active = [dict(zip(state, rankband)) for state in states]
    runs = []
    for u in range(q):
        lo = 0
        for j in range(1, p+1):
            if j == p or active[j][u] != active[lo][u]:
                runs.append((u, lo, j, active[lo][u]))
                lo = j
    R = len(runs)
    assert R <= q + 2*c
    # Full pairs independently: the three-threshold test of each run.
    complete = Counter()
    for u, lo, hi, band in runs:
        for j in range(lo, hi):
            if band[1] <= a[j]:
                complete[u,j] += 1
    queries = defaultdict(list)
    for j in range(p):
        if a[j] != e[j]:
            assert e[j]-a[j] <= b
            assert (a[j], e[j]) in zip(B, B[1:])
            queries[a[j],e[j]].append(j)
    nodes = defaultdict(list)
    for u, lo, hi, band in runs:
        Q = queries.get(band, [])
        I = [i for i,j in enumerate(Q) if lo <= j < hi]
        if I:
            assert I == list(range(I[0], I[-1]+1))
            for v,t in dyadic(I[0], I[-1]+1):
                nodes[band,v,t].append(u)
    partial = Counter()
    sizes = defaultdict(list)
    for (band,v,t), rows in nodes.items():
        Q = queries[band][v:v+t]
        assert len(Q) == t and len(rows) == len(set(rows)) <= b
        assert all(active[j][u] == band for u in rows for j in Q)
        assert ordered([tuple(M[u][j] for j in Q) for u in sorted(rows)])
        sizes[t].append(len(rows))
        for u in rows:
            for j in Q:
                partial[u,j] += 1
    for t, rs in sizes.items():
        assert len(rs)*t <= p
        assert sum(rs) <= min(2*R, b*p//t)
    for j,state in enumerate(states):
        for h,u in enumerate(state, 1):
            assert complete[u,j] == (h <= a[j])
            assert partial[u,j] == (a[j] < h <= e[j])
            assert M[u][j] == (h <= k[j])
            assert complete[u,j] + partial[u,j]*M[u][j] == M[u][j]
    return len(nodes), R


def main():
    matrices = cases = nodes = runs = 0
    for q,p in [(1,4),(2,4),(3,3),(3,4),(4,3),(4,4)]:
        for bits in product((0,1), repeat=q*p):
            M = [bits[i*p:(i+1)*p] for i in range(q)]
            if not ordered(M):
                continue
            matrices += 1
            for b in range(1,q+3):
                x,y = certify(M,b)
                nodes += x; runs += y; cases += 1
    rng = random.Random(52)
    for _ in range(250):
        q,p = rng.randrange(2,20), rng.randrange(2,30)
        # Straight-line lower-halfplane incidence: descending slopes.
        lines = [(q-i, rng.randrange(-q*p,q*p)) for i in range(q)]
        pts = [(j, rng.randrange(-q*p,2*q*p)) for j in range(p)]
        # One if point is ABOVE line: for i<i', slope_i>slope_i',
        # (1,0) can occur only before crossing, not after. Reverse rows
        # if necessary; the chosen convention below is one if below.
        M = [tuple(int(y < a*x+c) for x,y in pts) for a,c in lines]
        assert ordered(M)
        matrices += 1
        for b in {1,2,q,max(1,q//3),rng.randrange(1,q+3)}:
            x,y = certify(M,b)
            nodes += x; runs += y; cases += 1
    print(f'PASS matrices={matrices} cases={cases} nodes={nodes} runs={runs}')

if __name__ == '__main__':
    main()
