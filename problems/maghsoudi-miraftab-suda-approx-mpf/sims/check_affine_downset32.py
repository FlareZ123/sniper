#!/usr/bin/env python3
"""Finite diagnostics; the manuscript gives the all-dimension proof."""
from fractions import Fraction as F
from itertools import product
import random


def downsets(m):
    n = 1 << m
    for mask in range(1 << n):
        if all(not (mask >> x & 1) or all(mask >> (x ^ (1 << j)) & 1
                   for j in range(m) if x >> j & 1) for x in range(n)):
            yield [x for x in range(n) if mask >> x & 1]


def affine_image(columns, offset, domain):
    out = set()
    for x in domain:
        y = offset
        for i, col in enumerate(columns):
            if x >> i & 1:
                y ^= col
        out.add(y)
    return out


def cumulative(m, xs):
    counts = [0] * (m + 1)
    for x in xs:
        counts[x.bit_count()] += 1
    for i in range(1, m + 1):
        counts[i] += counts[i - 1]
    return counts


def check(m, cols, off, d):
    a = cumulative(m, affine_image(cols, off, d))
    b = cumulative(m, d)
    assert all(x <= y for x, y in zip(a, b)), (m, cols, off, d, a, b)


def check_half_params():
    a, b, g, delta = F(1, 850), F(1, 60), F(1, 26), F(1, 2**21)
    sparse_q = 2*a+b*b
    assert F(1, 512) < sparse_q < F(1, 2)
    assert delta < F(2, 5)*a*a
    s = F(21, 4)*sparse_q  # H(sparse_q)/2, log2(1/sparse_q)<9, log2(e)<3/2
    h = 23*delta
    margins = (b*(1-b)-F(23, 2)*a-h,
               F(2, 5)*g*(1-2*g)-s-2*h,
               F(1, 4)-6*g-s-h)
    assert all(x > 0 for x in margins)
    assert 4**5 > 4*3**5  # log2(4/3)>2/5
    return margins


def check_dyadic(k):
    q = F(1, 2**k)
    a, b, g, delta = F(1, 2**(4*k+15)), F(1, 2**(2*k+7)), F(1, 2**(k+5)), F(1, 2**(9*k+32))
    s = a + b*b/2
    assert s == 2*a and delta == q*a*a/4
    hs = (4*k+16)*s
    ha = (4*k+17)*a
    hd = (9*k+34)*delta
    pack = q*q*g/16
    bal = q*b/2
    assert hs <= F(5, 16)*pack
    assert hd <= pack/16
    assert ha+hd <= bal/4
    assert delta <= q*q*g/4
    assert q*(F(1, 4)-3*g)-3*g-hs-hd >= q/16


def repair_to_regular(n, edges, d):
    """Deterministic edit certificate for the conditioning corollary."""
    assert 0 <= d < n and n*d % 2 == 0
    universe = {(i,j) for i in range(n) for j in range(i+1,n)}
    e = set(edges)
    deg = [0]*n
    for i,j in e:
        deg[i] += 1; deg[j] += 1
    D = sum(abs(v-d) for v in deg)
    steps = 0
    target = n*d//2
    while len(e) < target:
        i,j = min(universe-e); e.add((i,j)); deg[i]+=1; deg[j]+=1; steps+=1
    while len(e) > target:
        i,j = min(e); e.remove((i,j)); deg[i]-=1; deg[j]-=1; steps+=1
    def edge(i,j): return tuple(sorted((i,j)))
    while any(v != d for v in deg):
        u = next(i for i,v in enumerate(deg) if v>d)
        v = next(i for i,x in enumerate(deg) if x<d)
        w = next(w for w in range(n) if w not in (u,v) and edge(u,w) in e and edge(v,w) not in e)
        e.remove(edge(u,w)); e.add(edge(v,w)); deg[u]-=1; deg[v]+=1; steps+=2
    assert all(v == d for v in deg) and len(e)==target
    assert 2*steps <= 5*D and len(e.symmetric_difference(edges)) <= steps
    return e


def main():
    exhaustive = 0
    for m in range(4):
        ds = list(downsets(m))
        for cols in product(range(1 << m), repeat=m):
            for off in range(1 << m):
                for d in ds:
                    check(m, cols, off, d); exhaustive += 1
    rng = random.Random(2026121432)
    randomized = 0
    for m in range(4, 10):
        for _ in range(1000):
            # Downward closure of random maxima, including non-pair examples.
            maxima = [rng.randrange(1 << m) for _ in range(rng.randrange(1,10))]
            d = [x for x in range(1 << m) if any(x & y == x for y in maxima)]
            check(m, [rng.randrange(1<<m) for _ in range(m)], rng.randrange(1<<m), d)
            randomized += 1
    regular = 0
    for n in range(2, 7):
        uv = [(i,j) for i in range(n) for j in range(i+1,n)]
        # Exhaustive through n=5; seed-sampled n=6.
        masks = range(1<<len(uv)) if n<=5 else [rng.randrange(1<<len(uv)) for _ in range(1000)]
        for mask in masks:
            e = {x for i,x in enumerate(uv) if mask >> i & 1}
            for d in range(n):
                if n*d%2==0:
                    repair_to_regular(n,e,d);regular+=1
    margins=check_half_params()
    for k in range(1,101): check_dyadic(k)
    print('PASS affine images:',exhaustive,'exhaustive,',randomized,'seeded larger')
    print('PASS regular repairs:',regular)
    print('PASS exact half-density margins:',*[str(x) for x in margins])
    print('PASS dyadic arithmetic k=1..100 (general proof uses monotonic ratios)')

if __name__ == '__main__': main()
