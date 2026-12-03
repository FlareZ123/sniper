#!/usr/bin/env python3
"""Exact replay of height-five weighted hit formula; Python stdlib only."""
from random import Random
from itertools import product

# A prefix of a length-five hub tuple is a core vertex. The two separation
# rules are equivalent for the canonical (odd-depth) representatives.
def formula(weights):
    groups = {(): sum(weights.values())}
    for h, w in weights.items():
        for i in range(1, 6):
            v = h[:i]
            groups[v] = groups.get(v, 0) + w
    m = {}
    for h, w in weights.items():
        v = h[:4]
        m[v] = max(m.get(v, 0), w)
    M = {(): sum(m.values())}
    for v, w in m.items():
        for i in range(1, 5):
            u = v[:i]
            M[u] = M.get(u, 0) + w
    r = {b: 0 for b in M if len(b) == 2}
    for v in m:
        b, g = v[:2], v[:3]
        r[b] = max(r[b], groups[v] - M[g])
    R = sum(r.values())
    R_a = {a: sum(x for b, x in r.items() if b[:1] == a)
           for a in M if len(a) == 1}
    out = [M[()] + R]
    for u, t in groups.items():
        if len(u) == 1:
            out.append(t)
        elif len(u) == 2:
            out.append(t + M[()] - M[u[:1]])
        elif len(u) == 3:
            out.append(t + M[()] - M[u[:2]] + R - R_a[u[:1]])
    return max(out)


def oracle(weights, sep):
    # Independent DP over the full vertex tree with one length-four leg per
    # hub. Each original vertex is an allowed center. The score is a radius-4
    # ball's total hub weight, computed by the literal distance formula.
    hubs = list(weights)
    V = {()}
    for h in hubs:
        V.update(h[:i] for i in range(1, 6))
        V.update(h + (-1,) * i for i in range(1, 5))
    def dist(x, y):
        k = 0
        while k < min(len(x), len(y)) and x[k] == y[k]:
            k += 1
        return len(x) + len(y) - 2*k
    children = {v: [] for v in V}
    for v in V - {()}:
        children[v[:-1]].append(v)
    score = {v: sum(weights[h] for h in hubs if dist(v, h) <= 4) for v in V}
    # DP state is distance from subtree root to nearest center, truncated
    # at sep. When combining disjoint subtrees cross-distance is sum of
    # their nearest-center distances from the common root.
    def rec(v):
        dp = {sep: 0}
        if score[v] > 0:
            dp[0] = score[v]
        for c in children[v]:
            nxt = {}
            for i, wi in dp.items():
                for j, wj in rec_cache[c].items():
                    j = min(sep, j + 1)
                    if i+j >= sep:
                        k = min(i, j)
                        nxt[k] = max(nxt.get(k, -1), wi+wj)
            dp = nxt
        return dp
    rec_cache = {}
    for v in sorted(V, key=len, reverse=True):
        rec_cache[v] = rec(v)
    return max(rec_cache[()].values())


def main():
    rng = Random(371011)
    cases = 0
    allh = list(product(range(3), repeat=5))
    for i in range(600):
        h = rng.sample(allh, rng.randint(1, 40))
        weights = {x: rng.randrange(0, 20) for x in h}
        f = formula(weights)
        assert oracle(weights, 11) == f, (11, weights, f)
        assert oracle(weights, 12) == f, (12, weights, f)
        cases += 2
    for k in range(1, 16):
        weights = {(a, 0, 0, v, h): 1 for a in range(2*k)
                   for v in range(k) for h in range(k)}
        assert len(weights) == 2*k**3
        assert formula(weights) == 3*k*k-k
        if k <= 3:
            for sep in (11, 12):
                assert oracle(weights, sep) == 3*k*k-k
                cases += 1
    print(f'PASS {cases} independent DP comparisons; 15 exact construction cases')

if __name__ == '__main__':
    main()
