#!/usr/bin/env python3
"""Exact finite regression for the arbitrary omega-pole spectrum theorem.
No external dependencies. The general proof is in the companion manuscript.
"""
from heapq import heappush, heappop
from math import gcd
from random import Random
from itertools import combinations


def prime_powers(n):
    out = []
    p = 2
    while p*p <= n:
        if n % p == 0:
            q = 1
            while n % p == 0:
                n //= p
                q *= p
            out.append((p, q))
        p += 1
    if n > 1:
        out.append((n, n))
    return out


def divisors(n):
    return [d for d in range(1, n+1) if n % d == 0]


def phi(n):
    r = n
    for p, _ in prime_powers(n):
        r = r // p * (p-1)
    return r


def mu(n):
    fs = prime_powers(n)
    return 0 if any(p != q for p, q in fs) else (-1)**len(fs)


def ramanujan(q, x):
    return sum(d * mu(q//d) for d in divisors(gcd(q, x)))


def weights(m, mixed):
    blocks = [q for _, q in prime_powers(m)]
    bs = [(m//q)*(q+1) for q in blocks]
    inv = [pow(b, -1, q) for b, q in zip(bs, blocks)]
    M = 2*sum(map(phi, mixed)) + 1
    return [sum((r*i % q)*b for i, q, b in zip(inv, blocks, bs))
            + m*(M*sum(r % q != 0 for q in blocks)
                 + sum(phi(q)-ramanujan(q, r) for q in mixed))
            for r in range(m)]


def check_apery(w):
    m = len(w)
    assert w[0] == 0
    assert all(v % m == r and (r == 0 or v > m) for r, v in enumerate(w))
    assert all(w[(a+b) % m] <= w[a]+w[b]
               for a in range(m) for b in range(m))


def minimal_atoms(w):
    m = len(w)
    return [m] + [w[r] for r in range(1, m)
                  if all(w[x]+w[(r-x) % m] > w[r]
                         for x in range(1,m) if x != r)]


def distances(m, edges):
    ds = [None]*m
    ds[0] = 0
    heap = [(0, 0)]
    while heap:
        d,r = heappop(heap)
        if d != ds[r]:
            continue
        for h,c in edges:
            s, v = (r+h) % m, d+c
            if ds[s] is None or v < ds[s]:
                ds[s] = v
                heappush(heap,(v,s))
    return ds


def intercepts(w):
    m = len(w)
    atoms = minimal_atoms(w)[1:]
    C = [w[(-r) % m] for r in range(m)]
    for s,y in enumerate(w):
        edges = [(b % m,b-m) for b in atoms if y-b < w[(s-b) % m]]
        ds = distances(m,edges)
        for r in range(m):
            cost = ds[(r+s) % m]
            if cost is not None:
                C[r] = max(C[r], y-cost)
    return C


def spectrum(C):
    """Integer trace of squared Fourier value, no floating point or CAS."""
    m = len(C)
    result = set()
    for q in divisors(m)[1:]:
        folded = [sum(C[r::q]) for r in range(q)]
        cs = [ramanujan(q,r) for r in range(q)]
        norm = sum(a*b*cs[(r-s) % q] for r,a in enumerate(folded)
                   for s,b in enumerate(folded))
        assert norm >= 0
        if norm:
            result.add(q)
    return result


def check_pattern(m, selected):
    mandatory = {q for q in divisors(m)[1:] if len(prime_powers(q)) == 1}
    w = weights(m, selected)
    check_apery(w)
    scaled = [(m+1)*v for v in w]
    C = intercepts(scaled)
    assert C == [scaled[(-r) % m] for r in range(m)]
    assert spectrum(C) == mandatory | set(selected), (m, selected)
    return scaled


def main():
    tested = 0
    for m in range(1,61):
        mixed = [q for q in divisors(m)[1:] if len(prime_powers(q)) >= 2]
        for k in range(len(mixed)+1):
            for selected in combinations(mixed,k):
                check_pattern(m, selected)
                tested += 1
    rng = Random(104)
    for m in (72, 84, 90, 120, 210):
        mixed = [q for q in divisors(m)[1:] if len(prime_powers(q)) >= 2]
        for _ in range(5):
            check_pattern(m, [q for q in mixed if rng.randrange(2)])
            tested += 1
    scaled = check_pattern(30, [30])
    print('m=30, mixed factor 30 only: atoms', sorted(minimal_atoms(scaled)))
    print('spectrum', sorted(spectrum(intercepts(scaled))))
    print('PASS', tested, 'exact pole patterns')
    for _ in range(250):
        m = rng.randrange(2, 46)
        # Including one generator in residue 1 guarantees connectivity.
        gens = [m+1]+[rng.randrange(m+1, 6*m) for _ in range(4)]
        w = distances(m, [(a % m, a) for a in gens])
        check_apery(w)
        sc = [(m+1)*v for v in w]
        assert intercepts(sc) == [sc[(-r) % m] for r in range(m)]
    print('PASS 250 independently generated Apéry tables under scaling')


if __name__ == '__main__':
    main()
