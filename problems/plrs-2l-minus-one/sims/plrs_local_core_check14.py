#!/usr/bin/env python3
"""Exact diagnostics for conditional/global product tilting (not a proof)."""
from fractions import Fraction as F
from itertools import product, combinations
from math import prod, lcm
import random


def orthogonal_case(hits, values, beta, delta, degree):
    # hits: (Pr(hit), W(0), W(1)); all three exact rationals.
    k = len(hits)
    p = [h[0] for h in hits]
    w = [(h[1], h[2]) for h in hits]
    a = [(1-p[i])*w[i][0]+p[i]*w[i][1] for i in range(k)]
    h = [1-v*v for v in a]
    assert all((1-p[i])*w[i][0]**2+p[i]*w[i][1]**2 == 1 for i in range(k))
    assert all(w[i][1]**2 == 1-delta for i in range(k))
    assert all(0 <= h[i] <= 2*delta*p[i] for i in range(k))
    subsets = [set(s) for j in range(min(k, degree)+1) for s in combinations(range(k), j)]
    mass = lambda S, inds: prod(h[i] if i in S else 1-h[i] for i in inds)
    trunc_mass = sum(mass(S, range(k)) for S in subsets)
    direct_mass = direct_b = F(0)
    for bits in product((0,1), repeat=k):
        prob = prod(p[i] if bits[i] else 1-p[i] for i in range(k))
        if not prob:
            continue
        W = sum(prod(w[i][bits[i]]-a[i] if i in S else a[i] for i in range(k)) for S in subsets)
        b = beta + sum(v*x for v,x in zip(values,bits))
        direct_mass += prob*W*W
        direct_b += prob*b*W*W
    alpha = [p[i]*values[i] for i in range(k)]
    A = sum(alpha)
    boundary = F(0)
    for i in range(k):
        inds = [j for j in range(k) if j != i]
        v = sum(mass(set(S), inds) for S in combinations(inds,degree))
        boundary += delta*alpha[i]*a[i]**2*v
    assert direct_mass == trunc_mass
    assert direct_b == (beta + (1-delta)*A)*trunc_mass + boundary
    return direct_b, A


def run():
    rng = random.Random(1412213)
    families = {
        F(1): [(F(0),F(1),F(0))] + [(1-F(1,j*j),F(j),F(0)) for j in range(2,6)],
        F(3,4): [(F(0),F(1),F(1,2))],
    }
    for u in (F(3,2),F(2),F(5,2),F(3)):
        p = (u*u-1)/(u*u-F(1,4))
        families[F(3,4)].append((p,u,F(1,2)))
    cases = 0
    for delta, opts in families.items():
        for _ in range(80):
            k = rng.randint(1,6)
            hits = [rng.choice(opts) for _ in range(k)]
            vals = [rng.randint(1,6) for _ in range(k)]
            beta = rng.randint(-7,3)
            for degree in range(k+1):
                orthogonal_case(hits, vals, beta, delta, degree)
                cases += 1
    # Nonnegative q_i-periodic local envelopes, including pure+mixed tables.
    q = 60
    periods = [1,2,3,4,5,6,10,12,15,20,30,60]
    local = 0
    for _ in range(100):
        u = rng.choice(periods)
        P = rng.choice([7,11,13])
        g = [[rng.randint(-5,9) for x in range(P)] for r in range(u)]
        alpha = [F(sum(row),P)-min(row) for row in g]
        avg = sum(alpha)/u
        assert all(0 <= a <= u*avg for a in alpha)
        local += u
    # Pure-free mixed components: tensor products of exact centered tables.
    fourier = 0
    for _ in range(100):
        us = rng.sample(periods[1:], rng.randint(1,4))
        P = rng.choice([7,11,13])
        f = [[F(0) for _ in range(P)] for _ in range(q)]
        for u in us:
            a = [rng.randint(-5,5) for _ in range(u)]
            c = [rng.randint(-4,4) for _ in range(P)]
            a = [v-F(sum(a),u) for v in a]
            c = [v-F(sum(c),P) for v in c]
            for r in range(q):
                for x in range(P):
                    f[r][x] += a[r%u]*c[x]
        assert all(sum(row)==0 for row in f)
        assert all(sum(f[r][x] for r in range(q))==0 for x in range(P))
        alpha = [-min(row) for row in f]
        avg = sum(alpha)/q
        D = sum(u-1 for u in us)
        assert max(alpha) <= 2*D*avg
        fourier += q
    # CRT empirical-vs-full-period mean error used for products of terms.
    empirical = 0
    for _ in range(100):
        qs = rng.sample([4,3,5,7,11,13],rng.randint(1,4))
        P = lcm(*qs)
        tabs = [[rng.randint(-4,4) for _ in range(u)] for u in qs]
        f = [prod(tab[n%u] for tab,u in zip(tabs,qs)) for n in range(P)]
        mu = F(sum(f),P)
        N = rng.randint(1,3*P)
        sample = F(sum(f[n%P] for n in range(N)),N)
        assert abs(sample-mu) <= F(2*P*max(map(abs,f)),N)
        empirical += 1
    print(f'PASS: {cases} exact truncation identities; {local} local envelope entries; '
          f'{fourier} mixed centered core entries; {empirical} CRT mean tests')


if __name__ == '__main__':
    run()
