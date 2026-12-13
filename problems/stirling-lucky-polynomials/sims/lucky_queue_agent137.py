#!/usr/bin/env python3
"""Diagnostics for the continuous Stirling-queue coupling, not proof by simulation.
Usage: python3 lucky_queue_agent137.py --reps 160 --sizes 500 2000 8000
The two-sided stationary process is approximated by a finite prehistory.
The true marginal uses Dirichlet(1/2)^3 splits and iid uniform points;
finite precision is checked, and an entire replicate is retried in Decimal
coordinates if endpoints collide. No empirical result is an exact theorem.
"""
import argparse
import bisect
import heapq
import math
import random
import statistics
from decimal import Decimal, localcontext

MU = 1 - math.log(2)
VAR = 3 * math.log(2) - 2


def step(q, c):
    return max(0, q + c - 1)


def arithmetic_checks():
    checks = 0
    for l in range(12):
        for h in range(l, 12):
            for a in range(3):
                for c in range(3):
                    eps = abs(a-c)
                    loss = int(l == 0 < h and a == 0)
                    assert step(h, max(c, a))-step(l, min(c, a)) <= h-l+eps-loss
                    assert step(h, c)-step(l, c) == h-l-int(l == 0 < h and c == 0)
                    assert step(l, c)-l == c-1+int(l == c == 0)
                    checks += 1
    return checks


def feed(heap, u, cap=1.0):
    if u < cap:
        heapq.heappush(heap, u)
        heapq.heappush(heap, u)
    if heap:
        heapq.heappop(heap)


def d_formula(u, m):
    w = -math.log1p(-m)
    if u < m:
        return -math.log1p(-u)
    if u < 0.5:
        return -2*math.log1p(-u) - 1 - w
    return 2*math.log(2) - 1 - w


def potential(heap, a):
    return sum(math.log((1-p)/(1-a)) for p in heap if p < a)


def poisson_checks(seed=137):
    rng = random.Random(seed)
    heap = []
    a = 0.47
    mua = 2*a + math.log1p(-a)
    checks = 0
    for _ in range(10000):
        u = rng.random()
        m = min(heap[0], a) if heap else a
        j = int(u < m)
        idle = -math.log1p(-min(u, m))
        input_centered = 2*max(0.0, math.log((1-u)/(1-a))) + 2*a + 2*math.log1p(-a)
        d = j-idle-input_centered
        before = potential(heap, a)
        feed(heap, u, a)
        after = potential(heap, a)
        assert abs(j-mua-d-(after-before)) < 1e-10
        checks += 1
    return checks


def replicate(seed, n, burn, use_decimal=False):
    rng = random.Random(seed)
    true_hi, finite_hi, stationary_hi = [], [], []
    if use_decimal:
        endpoints = [Decimal(0), Decimal(1)]
    else:
        endpoints = [0.0, 1.0]
    for _ in range(burn):
        feed(stationary_hi, rng.random(), 0.5)
    it = ic = js = 0
    e_tc = e_cs = e_ts = 0
    md = maxerr = 0.0
    for t in range(1, n+1):
        u = rng.random()
        x = Decimal.from_float(u) if use_decimal else u
        i = int(not true_hi or x < true_hi[0])
        c = int(not finite_hi or u < finite_hi[0])
        m = min(stationary_hi[0], 0.5) if stationary_hi else 0.5
        j = int(u < m)
        md += d_formula(u, m)
        it += i
        ic += c
        js += j
        e_tc += abs(i-c)
        e_cs += abs(c-j)
        e_ts += abs(i-j)
        maxerr = max(maxerr, abs(it-MU*t-md))
        # The same uniform point chooses the containing true gap.
        z = bisect.bisect_right(endpoints, x)
        a, b = endpoints[z-1], endpoints[z]
        g = [rng.gammavariate(0.5, 1.0) for _ in range(3)]
        if use_decimal:
            g = [Decimal.from_float(p) for p in g]
        total = sum(g)
        p = a+(b-a)*g[0]/total
        q = a+(b-a)*(g[0]+g[1])/total
        if not a < p < q < b:
            raise ArithmeticError('rounded split')
        endpoints[z:z] = [p, q]
        heapq.heappush(true_hi, p)
        heapq.heappush(true_hi, q)
        heapq.heappop(true_hi)
        feed(finite_hi, u)
        feed(stationary_hi, u, 0.5)
    return (it, ic, js, e_tc, e_cs, e_ts, md, maxerr)


def summarize(n, reps, seed):
    rows = []
    retries = 0
    burn = max(10000, 2*n)
    for k in range(reps):
        s = seed + 1000003*n + k
        try:
            result = replicate(s, n, burn)
        except ArithmeticError:
            retries += 1
            with localcontext() as ctx:
                ctx.prec = 100
                result = replicate(s, n, burn, True)
        rows.append(result)
    cols = list(zip(*rows))
    means = [statistics.mean(c) for c in cols]
    v = [statistics.variance(c)/n for c in (cols[0], cols[1], cols[2], cols[6])]
    rms = math.sqrt(statistics.mean((r[0]-MU*n-r[6])**2 for r in rows))
    print(f'n={n} reps={reps} burn={burn} decimal_retries={retries}')
    print('  mean luck/n true finite burnin:', ' '.join(f'{m/n:.8f}' for m in means[:3]))
    print('  variance/n true finite burnin martingale:', ' '.join(f'{x:.8f}' for x in v))
    print('  mean mismatch true-finite finite-burnin true-burnin:', ' '.join(f'{m:.4f}' for m in means[3:6]))
    print(f'  terminal martingale remainder RMS={rms:.4f}, mean max error={means[7]:.4f}')


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--reps', type=int, default=160)
    p.add_argument('--sizes', type=int, nargs='+', default=[500, 2000, 8000])
    p.add_argument('--seed', type=int, default=137)
    a = p.parse_args()
    print('reflection checks:', arithmetic_checks())
    print('truncated Poisson checks:', poisson_checks(a.seed))
    print(f'predicted mu={MU:.12f}, variance={VAR:.12f}')
    for n in a.sizes:
        summarize(n, a.reps, a.seed)

if __name__ == '__main__':
    main()
