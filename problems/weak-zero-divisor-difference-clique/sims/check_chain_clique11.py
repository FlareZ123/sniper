#!/usr/bin/env python3
"""Independent exact formula/census for products of finite chain rings.
Standard library, no external solvers. Ring-level tests use Z/(p**k).
"""
from itertools import product, combinations
from math import prod
from functools import lru_cache
import random


def w_coord(q, d):
    return 1 if d == 0 else (q - 1) * q ** (d - 1)


def weight(q, d):
    return prod(w_coord(qi, di) for qi, di in zip(q, d))


def masks(k):
    return [d for d in product(*(range(ki + 1) for ki in k))
            if any(d) and d != k]


def axis(d):
    s = [i for i, di in enumerate(d) if di > 0]
    return s[0] if len(s) == 1 else None


def hyper(k, d):
    s = [i for i, (ki, di) in enumerate(zip(k, d)) if di < ki]
    return s[0] if len(s) == 1 else None


def adjacent_types(k, a, b):
    h = hyper(k, a)
    if h is not None and k[h] == 1 and hyper(k, b) == h:
        return False
    return any(x + y > z for x, y, z in zip(a, b, k))


def formula(k, q):
    n = len(k)
    assert n >= 3
    middle = [d for d in masks(k) if axis(d) is None and hyper(k, d) is None]
    middle_set = set(middle)
    w = {d: weight(q, d) for d in middle}
    pairs, fixed = [], []
    for d in middle:
        c = tuple(ki - di for ki, di in zip(k, d))
        assert c in middle_set
        if d < c:
            pairs.append((d, c))
        elif d == c:
            fixed.append(d)
    assert len(fixed) <= 1
    def G(pred):
        return (sum(max(w[a] if pred(a) else 0, w[b] if pred(b) else 0)
                    for a, b in pairs) + sum(pred(d) for d in fixed))
    def H(i, lo):
        if k[i] == 1:
            return int(lo <= 0)
        return prod(w_coord(q[j], k[j]) for j in range(n) if j != i) * sum(
            w_coord(q[i], d) for d in range(lo, k[i]))
    def A(i, m):
        if 2*m > k[i]:
            return sum(w_coord(q[i], d) for d in range(m, k[i]+1))
        return 1 + sum(w_coord(q[i], d) for d in range(k[i]-m+1, k[i]+1))
    h = [H(i, 0) for i in range(n)]
    no_axis = G(lambda d: True) + sum(h)
    axis_cases = [A(i, m) + H(i, k[i]-m+1) + sum(h[j] for j in range(n) if j != i)
                  + G(lambda d: d[i] > k[i]-m)
                  for i in range(n) for m in range(1, k[i]+1)]
    return max([no_axis] + axis_cases)


def exact_quotient(k, q):
    """Independent weighted maximum clique over valuation classes.
    No complement structure, formula branches or selection are used.
    """
    d = masks(k)
    weights = [weight(q,a) if adjacent_types(k,a,a) else 1 for a in d]
    nbr = [sum(1 << j for j,b in enumerate(d) if j != i and adjacent_types(k,a,b))
           for i,a in enumerate(d)]
    best = 0
    nodes = 0
    # Enumerate maximal cliques by Bron-Kerbosch pivoting.
    def rec(P, X, cur):
        nonlocal best, nodes
        nodes += 1
        if not P:
            if not X:
                best = max(best, cur)
            return
        # All weights are positive. Choose a pivot maximizing available degree.
        union = P | X
        ids = []
        while union:
            bit = union & -union
            ids.append(bit.bit_length()-1)
            union ^= bit
        u = max(ids, key=lambda i: (nbr[i] & P).bit_count())
        branch = P & ~nbr[u]
        while branch:
            bit = branch & -branch
            i = bit.bit_length()-1
            rec(P & nbr[i], X & nbr[i], cur + weights[i])
            P ^= bit
            X |= bit
            branch ^= bit
    rec((1 << len(d)) - 1, 0, 0)
    return best, nodes


def literal(k, p):
    """Build adjacency directly from annihilator witnesses in product Z/p^k."""
    mods = tuple(pi**ki for pi,ki in zip(p,k))
    R = list(product(*(range(m) for m in mods)))
    z = (0,)*len(k)
    def zero_product(a,b):
        return all(x*y % m == 0 for x,y,m in zip(a,b,mods))
    nz = [a for a in R if a != z]
    ann = {a: [b for b in nz if zero_product(a,b)] for a in nz}
    V = [a for a in nz if ann[a]]
    def deficiency(a):
        out = []
        for x,pi,ki in zip(a,p,k):
            if x == 0:
                out.append(0)
            else:
                v = 0
                while x % pi == 0:
                    x //= pi
                    v += 1
                out.append(ki-v)
        return tuple(out)
    tested = 0
    for a,b in combinations(V,2):
        weak = any(zero_product(r,s) for r in ann[a] for s in ann[b])
        real = weak and not zero_product(a,b)
        assert real == adjacent_types(k,deficiency(a),deficiency(b)), (k,p,a,b)
        tested += 1
    counts = {}
    for a in V:
        d = deficiency(a)
        counts[d] = counts.get(d,0)+1
    assert set(counts) == set(masks(k))
    assert all(c == weight(p,d) for d,c in counts.items())
    return len(V), tested


def main():
    rng = random.Random(20261210)
    profiles = set()
    for k in product(range(1,4),repeat=3):
        profiles.add((k,(2,2,2)))
        for _ in range(3):
            profiles.add((k,tuple(rng.choice((2,3,4,5,7)) for _ in k)))
    for k in product(range(1,3),repeat=4):
        profiles.add((k,(2,)*4))
        profiles.add((k,tuple(rng.choice((2,3,4,5)) for _ in k)))
    for _ in range(8):
        k=(1,)*5
        profiles.add((k,tuple(rng.choice((2,3,4,5,7)) for _ in k)))
    nodes = 0
    for k,q in sorted(profiles):
        f = formula(k,q)
        v,n = exact_quotient(k,q)
        assert f == v, (k,q,f,v)
        nodes += n
    print(f"quotient profiles={len(profiles)} Bron-Kerbosch nodes={nodes} PASS")
    tests=[((1,1,1),(2,2,3)),((2,1,1),(2,2,3)),((2,2,1),(2,2,2)),
           ((3,1,1),(2,2,2)),((2,1,1),(3,2,2)),((2,2,2),(2,2,2)),
           ((1,1,1,1),(2,2,2,2)),((2,1,1,1),(2,2,2,2))]
    total=0
    for k,p in tests:
        n, m = literal(k,p)
        total+=m
        print(f"literal k={k} p={p} vertices={n} unordered_pairs={m} clique={formula(k,p)}")
    print(f"literal rings={len(tests)} pairs={total} PASS")

if __name__ == '__main__':
    main()
