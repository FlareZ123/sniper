#!/usr/bin/env python3
"""Exact diagnostics for the row-product fair-core comparison (Agent 115)."""
from fractions import Fraction
from itertools import combinations
from math import factorial, prod
from random import Random

RNG = Random(1155081)


def indices(mask):
    return [i for i in range(mask.bit_length()) if mask >> i & 1]


def sgn(bit):
    return -1 if bit & 1 else 1


def dot(x, y):
    return (x & y).bit_count() & 1


def span(rows):
    out = {0}
    for a in rows:
        out |= {a ^ b for b in out}
    return out


def tournament(q):
    a = [[0] * q for _ in range(q)]
    for i, j in combinations(range(q), 2):
        a[i][j] = RNG.choice((-1, 1))
        a[j][i] = -a[i][j]
    return a


def subsets(q, k):
    return [sum(1 << i for i in I) for I in combinations(range(q), k)]


def submasks(mask):
    u = mask
    while True:
        yield u
        if u == 0:
            break
        u = (u - 1) & mask


def info_set(H, q):
    chosen = 0
    old = 1
    for i in range(q):
        nxt = chosen | (1 << i)
        size = len({h & nxt for h in H})
        if size > old:
            assert size == 2 * old
            chosen, old = nxt, size
    assert old == len(H)
    return chosen


def test_case(q, m, r):
    n = m - r
    a, b = tournament(q), tournament(r)
    diag = [RNG.choice((-1, 1)) for _ in range(q)]
    weights = [RNG.randint(1, 4) for _ in range(q)]
    W = sum(weights)
    masks = [RNG.randrange(1 << q) for _ in range(r)]
    signs = [RNG.choice((-1, 1)) for _ in range(r)]
    H = span(masks)
    d = len(H).bit_length() - 1
    assert len(H) == 1 << d
    total = 0
    for h in masks:
        total ^= h
    row = lambda i, y: diag[i] if i == y else a[i][y]
    profile = lambda h, y: prod(row(i, y) for i in indices(h))
    f = [[signs[x] * profile(masks[x], y) for y in range(q)] for x in range(r)]
    c = (m - 1) // 2 & 1
    tau = [sgn(c + r) * prod(f[x][y] for x in range(r)) for y in range(q)]
    targets = [sgn(c) * prod(b[x][z] for z in range(r) if z != x) for x in range(r)]
    adjusted = [targets[x] * signs[x] ** n for x in range(r)]
    matches = [z for z in range(1 << q) if all(sgn(dot(z, h)) == t for h, t in zip(masks, adjusted))]
    assert len(matches) in (0, 1 << (q - d))
    if matches:
        eta = {h: sgn(dot(matches[0], h)) for h in H}
        assert all(all(sgn(dot(z, h)) == eta[h] for h in H) for z in matches)
    else:
        eta = {}
    # The rank-deficiency character average, with denominators cleared.
    assert len(matches) * (1 << r) == ((1 << (q + r - d)) if matches else 0)

    Slist = subsets(q, n)
    actual = exterior = 0
    F = {h: 0 for h in H}
    split = {h: 0 for h in H}
    endpoints = {h: 0 for h in H}
    exceptional = {h: 0 for h in H}
    for S in Slist:
        I = indices(S)
        wS = prod(weights[y] for y in I)
        A = all(prod(f[x][y] for y in I) == targets[x] for x in range(r))
        G = all(prod(a[y][z] for z in I if z != y) == tau[y] for y in I)
        if A:
            assert prod(tau[y] for y in I) == sgn(n * (n - 1) // 2)
            exterior += wS
            if G:
                actual += wS
        for h in H:
            twist = prod(profile(h, y) for y in I)
            if G:
                F[h] += (1 << n) * wS * twist
            ep = wS * twist * (1 + sgn(n * (n - 1) // 2) * prod(tau[y] for y in I))
            endpoints[h] += ep
        if matches:
            indicator = sum(eta[h] * prod(profile(h, y) for y in I) for h in H)
            assert indicator == len(H) * int(A)
        else:
            assert not A
        for U in submasks(S):
            D = S ^ U
            J, K = indices(U), indices(D)
            j = len(J)
            cut = prod(a[i][y] for i in J for y in K)
            base = wS * sgn(j * (j - 1) // 2) * prod(tau[i] for i in J) * cut
            # Independent swapped long-side formula; skewness supplies the sign.
            if j > n // 2 and K:
                swapped = (wS * sgn(j * (j - 1) // 2 + j * len(K))
                           * prod(tau[i] for i in J) * prod(a[y][i] for y in K for i in J))
                assert base == swapped
            for h in H:
                val = base * prod(profile(h, y) for y in I)
                split[h] += val
                if U and D and ((j <= n // 2 and h == U) or (j > n // 2 and h ^ total == D)):
                    exceptional[h] += abs(val)
    assert F == split
    if matches:
        assert sum(eta[h] * F[h] for h in H) == len(H) * (1 << n) * actual
        assert sum(eta[h] * endpoints[h] for h in H) == 2 * len(H) * exterior
    else:
        assert actual == exterior == 0

    t = [Fraction(n * x, W) for x in weights]
    enum = sum(prod(t[i] for i in indices(h)) for h in H)
    # Exact-match contribution from both short-side parametrizations.
    assert Fraction(factorial(n) * sum(exceptional.values()), W ** n) <= 2 * (enum - 1)
    if max(t) <= 1:
        I = info_set(H, q)
        assert enum <= prod(1 + t[i] for i in indices(I))
        union = 0
        for h in masks:
            union |= h
        assert I & ~union == 0
        assert enum <= prod(prod(1 + t[i] for i in indices(h)) for h in masks)
    return len(H), len(Slist)


def short_relation_test():
    # Quotient by a long all-ones relation. This verifies the low-weight span
    # argument without assuming the row-mask map is globally injective.
    for r in range(1, 5):
        J = 2
        q = (r + 1) * J + 1
        kernel = (1 << q) - 1
        phi = lambda x: x ^ kernel if x >> (q - 1) else x
        for _ in range(30):
            H = span(phi(RNG.randrange(1 << q)) for _ in range(r))
            short = [u for k in range(J + 1) for u in subsets(q, k) if phi(u) in H]
            L = span(short)
            assert len(L) <= len(H)
            assert len({phi(u) for u in short}) == len(short)
            t = Fraction(1, 3)
            assert sum(t ** u.bit_count() for u in short) <= (1 + t) ** (len(H).bit_length() - 1)


def main():
    cases = groups = sets = 0
    for _ in range(420):
        q = RNG.randint(3, 8)
        m = RNG.choice((3, 5, 7))
        r = RNG.randint(max(0, m - q), m - 1)
        g, s = test_case(q, m, r)
        cases += 1
        groups += g
        sets += s
    short_relation_test()
    print(f"PASS cases={cases} group_elements={groups} core_subsets={sets} short_relation_cases=120")


if __name__ == '__main__':
    main()
