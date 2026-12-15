"""Exact arithmetic regression for the integral-overlay and quota lemmas.
This does not test the planar topology or universal dissection theorem.
"""
from collections import defaultdict
from fractions import Fraction as F
from math import floor, ceil
import random


def margins(edges, x):
    out = defaultdict(F)
    for (a, b), z in zip(edges, x):
        out[0, a] += z
        out[1, b] += z
    return dict(out)


def round_overlay(edges, values):
    """Preserve integer margins of any finite bipartite multigraph exactly."""
    x = list(map(F, values))
    lo, hi = list(map(floor, x)), list(map(ceil, x))
    initial = margins(edges, x)
    assert all(v.denominator == 1 for v in initial.values())
    steps = 0
    while True:
        adj = defaultdict(list)
        for i, ((a, b), v) in enumerate(zip(edges, x)):
            if v.denominator != 1:
                u, w = (0, a), (1, b)
                adj[u].append((i, w))
                adj[w].append((i, u))
        if not adj:
            break
        assert min(map(len, adj.values())) >= 2
        u = next(iter(adj))
        seen, walk, prev = {u: 0}, [], -1
        while True:
            i, v = next((i, v) for i, v in adj[u] if i != prev)
            walk.append(i)
            if v in seen:
                cycle = walk[seen[v]:]
                break
            seen[v] = len(walk)
            u, prev = v, i
        assert len(cycle) >= 2 and len(cycle) % 2 == 0
        assert len(set(cycle)) == len(cycle)
        t = min((hi[i] - x[i] if j % 2 == 0 else x[i] - lo[i])
                for j, i in enumerate(cycle))
        assert t > 0
        for j, i in enumerate(cycle):
            x[i] += t if j % 2 == 0 else -t
        steps += 1
        assert steps <= len(x)
        assert margins(edges, x) == initial
        assert all(a <= z <= b for a, z, b in zip(lo, x, hi))
    assert all(z.denominator == 1 for z in x)
    return list(map(int, x)), steps


def quotas(length, total, boundaries):
    """Round equal baseline quotas while preserving every component cut."""
    bounds = sorted({0, length, *boundaries})
    out = []
    for a, b in zip(bounds, bounds[1:]):
        t = F(total * (b - a), length)
        assert t.denominator == 1
        q, r = divmod(int(t), b - a)
        out.extend([q + 1] * r + [q] * (b - a - r))
    assert sum(out) == total
    assert all(abs(F(v) - F(total, length)) < 1 for v in out)
    assert all(sum(out[:b]) == F(total * b, length) for b in bounds)
    return out


def run():
    rng = random.Random(401215)
    cases = steps = parallel = 0
    for _ in range(2500):
        # Complete rectangle support with independent extra parallel edges.
        a, b = rng.randint(2, 8), rng.randint(2, 8)
        edges = [(i, j) for i in range(a) for j in range(b)]
        edges += [rng.choice(edges) for _ in range(rng.randrange(9))]
        x = [F(rng.randint(10, 30)) for _ in edges]
        for _ in range(rng.randint(1, 15)):
            if len(edges) > a*b and rng.randrange(3) == 0:
                i = rng.randrange(a*b, len(edges)); j = edges.index(edges[i])
                cyc = [i, j]; parallel += 1
            else:
                i, j = rng.sample(range(a), 2)
                k, l = rng.sample(range(b), 2)
                cyc = [i*b+k, j*b+k, j*b+l, i*b+l]
            t = F(rng.randint(1, 9), rng.randint(10, 31))
            for k, i in enumerate(cyc):
                x[i] += t if k % 2 == 0 else -t
        y, s = round_overlay(edges, x)
        assert margins(edges, y) == margins(edges, x)
        assert all(v > 0 for v in y)
        cases += 1; steps += s
    # Sparse disconnected support, a length-six cycle and a parallel pair.
    e = [(0,0),(1,0),(1,1),(2,1),(2,2),(0,2),(3,3),(3,3)]
    x = [F(3,2),F(5,2)]*3 + [F(1,3),F(2,3)]
    y,s = round_overlay(e,x)
    assert margins(e,x) == margins(e,y)
    cases += 1; steps += s
    count = 0
    for _ in range(3000):
        d = rng.randint(1, 25); m = rng.randint(1, 12)
        l = d*m; n = d*rng.randint(m, m+100)
        boundaries = [m*i for i in range(1,d) if rng.randrange(2)]
        assert min(quotas(l,n,boundaries)) > 0
        count += 1
    prime_cases = 0
    for p in range(2, 72):
        if any(p%d == 0 for d in range(2,p)):
            continue
        for a in range(1,p):
            for b in range(1,p):
                assert (a*b)%p != 0
                prime_cases += 1
    print(f'PASS: {cases} integral-overlay multigraphs, {steps} cycle updates, '
          f'{parallel} generated parallel-edge perturbations, {count} quota cases, '
          f'{prime_cases} prime four-grid obstructions')

if __name__ == '__main__':
    run()
