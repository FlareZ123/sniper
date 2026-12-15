#!/usr/bin/env python3
"""Exact finite diagnostics for completed even-row relations (Agent 115).

No numerical tolerances.  Tests skew-completed adjacency, self-orthogonality,
affine dual moments with deleted diagonals, information-set independence,
and the weighted coefficient cancellation with arbitrary nonuniform weights.
"""
from fractions import Fraction as F
from itertools import combinations, product
from math import prod
from random import Random

RNG = Random(115508103)


def indices(mask):
    return [i for i in range(mask.bit_length()) if mask >> i & 1]


def xor_all(v):
    out = 0
    for x in v:
        out ^= x
    return out


def sign(b):
    return 1 - 2 * (b & 1)


def dot(a, b):
    return (a & b).bit_count() & 1


def tournament(q, bits, diag):
    rows = [((diag >> i) & 1) << i for i in range(q)]
    for (i, j), b in zip(combinations(range(q), 2), bits):
        rows[i] |= b << j
        rows[j] |= (1 - b) << i
    return rows


def paired_tournament(q):
    # Contiguous pairs have identical completed rows before switching.
    k = (q + 1) // 2
    base = tournament(k, [RNG.randrange(2) for _ in combinations(range(k), 2)], 0)
    rows = [0] * q
    for i, j in combinations(range(q), 2):
        b = 0 if i // 2 == j // 2 else ((base[i // 2] >> (j // 2)) & 1)
        rows[i] |= b << j
        rows[j] |= (1 - b) << i
    for i in range(q):
        j = i ^ 1
        if j < q:
            rows[i] |= ((rows[j] >> i) & 1) << i
    # Switching adds a constant to the even row-product signs.
    switch = RNG.randrange(1 << q)
    all_mask = (1 << q) - 1
    return [row ^ switch ^ (all_mask if switch >> i & 1 else 0)
            for i, row in enumerate(rows)]


def info_set(K, q, permitted):
    chosen = 0
    size = 1
    for i in indices(permitted):
        nxt = chosen | (1 << i)
        d = len({x & nxt for x in K})
        if d > size:
            assert d == 2 * size
            chosen, size = nxt, d
    assert size == len(K)
    return chosen


def mass(t, h):
    return prod((t[i] for i in indices(h)), start=F(1))


def coeff(t, allowed, k):
    if k < 0 or k > allowed.bit_count():
        return F(0)
    return sum((prod((t[i] for i in S), start=F(1))
                for S in combinations(indices(allowed), k)), F(0))


def test(rows):
    q = len(rows)
    full = (1 << q) - 1
    V = range(full + 1)
    for i, j in combinations(range(q), 2):
        assert ((rows[i] >> j) ^ (rows[j] >> i)) & 1
    products = [xor_all(rows[i] for i in indices(h)) for h in V]
    K = {h for h in V if h.bit_count() % 2 == 0 and products[h] in (0, full)}
    eps = {h: sign(products[h] != 0) for h in K}
    for a in K:
        for b in K:
            assert a ^ b in K and eps[a ^ b] == eps[a] * eps[b]
            assert dot(a, b) == 0
    I = info_set(K, q, full)
    J = info_set(K, q, full ^ I)
    assert I & J == 0
    assert I.bit_count() == J.bit_count() == len(K).bit_length() - 1

    dual = []
    for parity in (0, 1):
        C = [z for z in V if all(sign(dot(z, h)) == eps[h] ** parity for h in K)]
        assert len(C) * len(K) == len(V)
        for part in (I, full ^ I):
            counts = {z & part: 0 for z in C}
            for z in C:
                counts[z & part] += 1
            assert len(counts) == 1 << part.bit_count()
            assert len(set(counts.values())) == 1
        means = [F(sum(sign(dot(z, h)) for z in C), len(C)) for h in V]
        for h in V:
            assert means[h] == (eps[h] ** parity if h in K else 0)
        dual.append(means)

    # Exact Bernoulli law, with arbitrary unequal intensities up to one.
    t = [F(RNG.randint(1, 7), 7) for _ in range(q)]
    r = [x / (1 + x) for x in t]
    P = prod((1 + x for x in t), start=F(1))
    bern = [mass(t, D) / P for D in V]
    assert sum(bern) == 1
    U = [tuple(indices(h)) for h in V if h.bit_count() % 2 == 0]
    # Also repeated indices: the moment has a smaller odd-multiplicity support.
    U += [tuple(RNG.randrange(q) for _ in range(RNG.choice((2, 4, 6)))) for _ in range(12)]
    for h in K:
        U.append(tuple(indices(h)) + (0, 0))
    nmom = 0
    for seq in U:
        support = 0
        odd = 0
        for i in seq:
            support |= 1 << i
            odd ^= 1 << i
        assert odd.bit_count() % 2 == 0
        # Actual diagonal-zero product: zero if a root occurs in D.
        actual = sum(bern[D] * sign(dot(products[odd], D))
                     for D in V if not D & support)
        independent = prod((1 - r[y] if support >> y & 1 else
                            (1 - r[y] + r[y] * sign(products[odd] >> y))
                            for y in range(q)), start=F(1))
        assert actual == independent >= 0
        ref = sum(bern[D] * dual[D.bit_count() % 2][odd]
                  for D in V if not D & support)
        if odd in K:
            assert actual == ref
        else:
            assert ref == 0
        nmom += 1

    # Information-set weighted affine-coset inequality (squared, rational).
    # The stronger disjoint-set product bound also covers exact relations.
    bound = prod((1 + x*x for x in r), start=F(1))
    Cauchy = prod((1 + r[i]*r[i] for i in indices(I | J)), start=F(1))
    unseen = set(V)
    ncosets = ncoeff = 0
    while unseen:
        a = min(unseen)
        coset = {a ^ h for h in K}
        unseen -= coset
        S = sum(mass(r, h) for h in coset)
        assert S*S <= Cauchy <= bound
        # Exact diagonal-deleted coefficient as mass times a Bernoulli atom.
        for h in coset:
            allowed = full ^ h
            # Pick one degree per word, including empty and full complements.
            k = RNG.randrange(allowed.bit_count() + 1)
            raw = mass(t, h) * coeff(t, allowed, k)
            denom = prod((1 + t[i] for i in indices(allowed)), start=F(1))
            atom = sum((mass(t, D) for D in V
                        if D & h == 0 and D.bit_count() == k), F(0)) / denom
            assert raw == P * mass(r, h) * atom
            ncoeff += 1
        ncosets += 1
    assert (P*sum(mass(r, h) for h in K))**2 <= prod(
        ((1+x)**2+x*x for x in t), start=F(1))
    return len(K), nmom, ncosets, ncoeff


def main():
    count = total_words = moments = cosets = coeffs = nontrivial = negative = 0
    cases = []
    for q in range(1, 5):
        for bits in product((0, 1), repeat=q*(q-1)//2):
            for diag in range(1 << q):
                cases.append(tournament(q, bits, diag))
    for q in range(5, 9):
        for _ in range(24):
            cases.append(tournament(q, [RNG.randrange(2) for _ in combinations(range(q), 2)],
                                    RNG.randrange(1 << q)))
            cases.append(paired_tournament(q))
    for rows in cases:
        w, m, c, f = test(rows)
        count += 1
        total_words += w
        moments += m
        cosets += c
        coeffs += f
        nontrivial += w > 1
        full = (1 << len(rows)) - 1
        negative += any(h.bit_count() % 2 == 0 and
                        xor_all(rows[i] for i in indices(h)) == full
                        for h in range(full+1))
    print(f"PASS {count} completed tournaments; {nontrivial} nontrivial relation spaces; "
          f"{negative} negative constant cases; {total_words} code words; "
          f"{moments} moments; {cosets} affine cosets; {coeffs} exact coefficient identities")


if __name__ == '__main__':
    main()
