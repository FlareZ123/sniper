#!/usr/bin/env python3
"""Exact rational regression tests, not a proof of the analytic theorem."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from random import Random


def conv(a, b, mod):
    out = defaultdict(Q)
    for x, px in a.items():
        for y, py in b.items():
            z = x + y if mod is None else (x + y) % mod
            out[z] += px * py
    return dict(out)


def neg(a, mod):
    return {(-x if mod is None else -x % mod): p for x, p in a.items()}


def sym(a, mod):
    return conv(a, neg(a, mod), mod)


def sum_laws(laws, mod):
    out = {0: Q(1)}
    for law in laws:
        out = conv(out, law, mod)
    return out


def fair_diff_sym(g, mod):
    out = defaultdict(Q)
    for d, w in [(1, Q(5, 6)), (2, Q(1, 6))]:
        law = defaultdict(Q)
        law[0] += Q(1, 2)
        for s in (-1, 1):
            k = s*d*g if mod is None else (s*d*g) % mod
            law[k] += Q(1, 4)
        for x, p in law.items():
            out[x] += w*p
    return dict(out)


def anchor_average(mu, mod):
    out = defaultdict(Q)
    for a0, w in mu.items():
        law = sum_laws([fair_diff_sym(a-a0, mod) for a in mu if a != a0], mod)
        for x, p in law.items():
            out[x] += w*p
    return dict(out)


def check_fourier(laws, mod):
    eta = min(p for mu in laws for p in mu.values())
    M = (eta.denominator + eta.numerator-1)//eta.numerator
    S = sum_laws(laws, mod)
    repeated_collision = sum_laws([sym(S, mod)]*M, mod)[0]
    mean_comparator_collision = sum_laws([anchor_average(mu, mod) for mu in laws], mod)[0]
    assert repeated_collision <= mean_comparator_collision, (laws, mod, M, repeated_collision, mean_comparator_collision)
    assert sum(S.values()) == 1
    return M


def check_toggle(laws, mod):
    anchors = [next(iter(mu)) for mu in laws]
    coords = [(i, a) for i,mu in enumerate(laws) for a in mu if a != anchors[i]]
    N = len(coords)
    bits = list(product((0,1), repeat=N))
    law_f, law_fp, law_w = defaultdict(Q), defaultdict(Q), defaultdict(Q)
    modkey = lambda x: x if mod is None else x % mod
    fw = lambda b: modkey(sum(v*(a-anchors[i]) for v,(i,a) in zip(b,coords)))
    for xs in product(*[list(mu) for mu in laws]):
        px = Q(1)
        for x,mu in zip(xs,laws): px *= mu[x]
        for b in bits:
            bp = tuple(v ^ (xs[i] == a) for v,(i,a) in zip(b,coords))
            f, fp = fw(b), fw(bp)
            w = px / (2**N)
            law_f[f] += w
            law_fp[fp] += w
            law_w[modkey(fp-f)] += w
    signed_laws = []
    for mu,a0 in zip(laws, anchors):
        law = defaultdict(Q)
        for a,p in mu.items():
            law[modkey(a-a0)] += p/2
            law[modkey(a0-a)] += p/2
        signed_laws.append(law)
    assert law_f == law_fp
    assert dict(law_w) == sum_laws(signed_laws, mod)
    S = sum_laws(laws, mod)
    assert all(modkey(s-sum(anchors)) in law_f for s in S)


def main():
    rng = Random(1301412)
    ncases = 0
    maxM = 0
    for mod in (2,3,4,5,6,8,9,11,13,16,19):
        for _ in range(25):
            laws=[]
            for i in range(rng.randint(1,4)):
                k = rng.randint(1,min(4,mod))
                vals=rng.sample(range(mod),k)
                ns=[rng.randint(1,5) for _ in vals]
                laws.append({x:Q(c,sum(ns)) for x,c in zip(vals,ns)})
            maxM=max(maxM,check_fourier(laws,mod));ncases+=1
    for _ in range(25):
        laws=[]
        for i in range(rng.randint(1,2)):
            vals=rng.sample(range(-3,4),rng.randint(1,3))
            ns=[rng.randint(1,3) for _ in vals]
            laws.append({x:Q(c,sum(ns)) for x,c in zip(vals,ns)})
        maxM=max(maxM,check_fourier(laws,None));ncases+=1
    for _ in range(100):
        mod=rng.choice([None,3,4,5,7,9]); laws=[]
        for i in range(rng.randint(1,3)):
            vals=rng.sample(range(-3,4) if mod is None else range(mod),rng.randint(1,3))
            ns=[rng.randint(1,5) for _ in vals]
            laws.append({x:Q(c,sum(ns)) for x,c in zip(vals,ns)})
        check_toggle(laws,mod)
    print(f'PASS {ncases} exact collision-transfer cases (max repetitions {maxM}), 100 exact toggle/categorical-support cases')

if __name__ == '__main__':
    main()
