#!/usr/bin/env python3
"""Independent diagnostic for twin-quotient fort and minimal ZF formulae."""
from collections import Counter
from itertools import combinations, product
from math import comb, prod
from random import Random


def bits(x):
    while x:
        y = x & -x
        yield y.bit_length() - 1
        x ^= y


def quotient(k, code):
    q = [0] * k
    for p, (i, j) in enumerate(combinations(range(k), 2)):
        if code >> p & 1:
            q[i] |= 1 << j
            q[j] |= 1 << i
    return q


def expand(q, eps, sizes):
    cs, n = [], 0
    for t in sizes:
        cs.append(((1 << t) - 1) << n)
        n += t
    adj = []
    for i, c in enumerate(cs):
        external = sum(cs[j] for j in bits(q[i]))
        for v in bits(c):
            adj.append(external | ((c ^ (1 << v)) if eps[i] else 0))
    return adj, cs


def allowed(q, eps, sizes, f):
    return bool(f) and all(
        ((q[i] & f).bit_count() + eps[i] * ((f >> i) & 1)) != 1
        for i in range(len(q)) if sizes[i] >= 2 or not (f >> i & 1)
    )


def reduced(q, eps, sizes):
    k = len(q)
    N = sum(sizes)
    F = [False] + [allowed(q, eps, sizes, f) for f in range(1, 1 << k)]
    # contains at least one fort support: Boolean subset zeta transform.
    bad = F[:]
    for i in range(k):
        for f in range(1 << k):
            if f >> i & 1:
                bad[f] |= bad[f ^ (1 << i)]
    ZF, MF = Counter(), Counter()
    full = (1 << k) - 1
    for d in range(1 << k):
        w = prod(sizes[i] for i in bits(d))
        if not bad[d] and all(bad[d | (1 << i)] for i in bits(full ^ d)):
            ZF[N - d.bit_count()] += w
        if F[d] and all(not bad[d ^ (1 << i)] for i in bits(d)):
            MF[d.bit_count()] += w
    for i, t in enumerate(sizes):
        if t >= 2 and not F[1 << i]:
            MF[2] += comb(t, 2)
    return F, bad, ZF, MF


def oracle(adj):
    n = len(adj)
    full = (1 << n) - 1
    forces = [False] * (1 << n)
    forts = [False] * (1 << n)
    zhist, fhist = Counter(), Counter()
    for white in range(1 << n):
        w = white
        # Direct chronological zero forcing; no fort logic.
        while w:
            move = 0
            for u in bits(full ^ w):
                x = adj[u] & w
                if x and x & (x - 1) == 0:
                    move = x
                    break
            if not move:
                break
            w ^= move
        forces[white] = w == 0
        forts[white] = bool(white) and all(
            (adj[u] & white).bit_count() != 1 for u in bits(full ^ white)
        )
    for white in range(1 << n):
        if forces[white] and all(not forces[white | (1 << i)] for i in bits(full ^ white)):
            zhist[n - white.bit_count()] += 1
    # A fort can contain a smaller fort differing by >1 vertex, so use zeta.
    has = forts[:]
    for i in range(n):
        for s in range(1 << n):
            if s >> i & 1:
                has[s] |= has[s ^ (1 << i)]
    for f in range(1, 1 << n):
        if forts[f] and all(not has[f ^ (1 << i)] for i in bits(f)):
            fhist[f.bit_count()] += 1
    return forces, forts, zhist, fhist


def check(q, eps, sizes):
    adj, cs = expand(q, eps, sizes)
    F, bad, z, f = reduced(q, eps, sizes)
    forces, forts, zo, fo = oracle(adj)
    assert z == zo and f == fo, (q, eps, sizes, z, zo, f, fo)
    for white, truth in enumerate(forces):
        cnt = [(white & c).bit_count() for c in cs]
        d = sum(1 << i for i, x in enumerate(cnt) if x)
        assert truth == (max(cnt, default=0) <= 1 and not bad[d]), (q, eps, sizes, white)
        if max(cnt, default=0) <= 1:
            assert forts[white] == F[d], (q, eps, sizes, white)
    return 1 << len(adj)


def main():
    cases = subsets = 0
    for k in range(1, 4):
        for code in range(1 << comb(k, 2)):
            q = quotient(k, code)
            for eps in product((0, 1), repeat=k):
                for sizes in product((1, 2, 3), repeat=k):
                    subsets += check(q, eps, sizes)
                    cases += 1
    # All order-4 quotients and both types, all sizes in {1,2}.
    for code in range(1 << 6):
        q = quotient(4, code)
        for eps in product((0, 1), repeat=4):
            for sizes in product((1, 2), repeat=4):
                subsets += check(q, eps, sizes)
                cases += 1
    rng = Random(221204)
    for _ in range(300):
        k = rng.randrange(4, 8)
        q = quotient(k, rng.randrange(1 << comb(k, 2)))
        eps = tuple(rng.randrange(2) for _ in range(k))
        while True:
            sizes = tuple(rng.randrange(1, 4) for _ in range(k))
            if sum(sizes) <= 12:
                break
        subsets += check(q, eps, sizes)
        cases += 1
    print(f"PASS {cases} blowups, {subsets} actual white sets; exact forcing, all transversal forts, minimal forcing and minimal fort histograms")

if __name__ == '__main__':
    main()
