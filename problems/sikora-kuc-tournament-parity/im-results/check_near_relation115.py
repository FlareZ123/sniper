#!/usr/bin/env python3
"""Exact diagnostics for weighted two-information-set overlap and defects."""
from fractions import Fraction as F
from itertools import combinations
from math import prod
from random import Random
from check_exact_relations115 import indices, xor_all, tournament, paired_tournament, dot, mass

RNG = Random(115508104)


def basis(words):
    pivots = {}
    chosen = []
    for w in words:
        x = w
        while x:
            h = x.bit_length() - 1
            if h in pivots:
                x ^= pivots[h]
            else:
                pivots[h] = x
                chosen.append(w)
                break
    return chosen


def span(B):
    C = [0]
    for x in B:
        C += [y ^ x for y in C]
    return C


def info_sets(C, q, d):
    return [sum(1 << i for i in S) for S in combinations(range(q), d)
            if len({x & sum(1 << i for i in S) for x in C}) == len(C)]


def defect(rows, u, c):
    q = len(rows)
    return xor_all(rows[i] for i in indices(u)) ^ (((1 << q) - 1) if c else 0)


def test(rows, B, t, common=None):
    q = len(rows)
    full = (1 << q) - 1
    V = range(full + 1)
    B = basis(B)
    C = span(B)
    assert all(x.bit_count() % 2 == 0 for x in C)
    d = len(B)
    G = [sum(dot(a, b) << j for j, b in enumerate(B)) for a in B]
    rg = len(basis(G))
    assert rg % 2 == 0
    W = 0
    E = []
    for u in B:
        c = min((0, 1), key=lambda c: sum(t[i] for i in indices(defect(rows, u, c))))
        if common is not None:
            outside = full ^ common
            assert (defect(rows, u, 0) & outside) in (0, outside)
            c = int(bool(outside and (defect(rows, u, 0) & outside) == outside))
        e = defect(rows, u, c)
        E.append(e)
        W |= e
    re = len(basis(E))
    if common is not None:
        assert W & ~common == 0
    for i, u in enumerate(B):
        for j, v in enumerate(B):
            assert dot(u, v) == (dot(u, E[j]) ^ dot(v, E[i]))
    assert rg <= 2 * re

    infos = info_sets(C, q, d)
    assert infos
    cost = [sum(t[i] for i in indices(z)) for z in V]
    I, J = min(((i, j) for i in infos for j in infos), key=lambda pair: cost[pair[0] & pair[1]])
    R = I & J
    assert cost[R] <= rg * max(t)
    assert cost[R] <= cost[W]
    assert any((i & j).bit_count() <= rg for i in infos for j in infos)
    assert any(i & j & ~W == 0 for i in infos for j in infos)

    r = [x / (1 + x) for x in t]
    P = prod((1 + x for x in t), start=F(1))
    bound = prod((1 + r[i] * r[i] for i in indices(I ^ J)), start=F(1))
    bound *= prod(((1 + r[i])**2 for i in indices(R)), start=F(1))
    # Complete affine cosets, not just homogeneous code.
    unseen = set(V)
    ncosets = 0
    while unseen:
        a = min(unseen)
        A = {a ^ x for x in C}
        unseen -= A
        Z = sum(mass(r, u) for u in A)
        assert Z*Z <= bound
        assert (P*Z)**2 <= prod(
            (((1 + 2*t[i])**2) if R >> i & 1 else ((1+t[i])**2+t[i]**2)
             for i in range(q)), start=F(1))
        ncosets += 1

    # Conditional D constraints match completed row products even if C
    # contains nonconstant profiles. Each disjoint nonoverlap part is uniform.
    D = RNG.randrange(1 << q)
    actual = sum(dot(row, D) << i for i, row in enumerate(rows))
    dual = [z for z in V if all(dot(z, u) == dot(actual, u) for u in B)]
    assert len(dual) * len(C) == len(V)
    for part in (I & ~J, full ^ I):
        counts = {z & part: 0 for z in dual}
        for z in dual:
            counts[z & part] += 1
        assert len(counts) == 1 << part.bit_count() and len(set(counts.values())) == 1
    for u in V:
        s = sum(1 - 2*dot(z, u) for z in dual)
        assert s == (len(dual) * (1-2*dot(actual, u)) if u in C else 0)
    return len(C), len(infos), ncosets, rg, R.bit_count(), W.bit_count()


def main():
    cases = words = ninfos = cosets = nonorth = nonzero = common_cases = 0
    for q in range(2, 10):
        full = (1 << q) - 1
        even = [u for u in range(full + 1) if u.bit_count() % 2 == 0]
        for k in range(24):
            rows = paired_tournament(q) if k % 3 == 0 else tournament(
                q, [RNG.randrange(2) for _ in combinations(range(q), 2)], RNG.randrange(full+1))
            t = [F(RNG.randint(1, 13), 13) for _ in range(q)]
            # Arbitrary even space.
            B = [RNG.choice(even) for _ in range(RNG.randrange(q+1))]
            for code, W in ((B, None), (None, RNG.randrange(full+1))):
                if W is not None:
                    outside = full ^ W
                    code = [u for u in even if (defect(rows, u, 0) & outside) in (0, outside)]
                    common_cases += 1
                w, i, c, rg, ov, _ = test(rows, code, t, W)
                cases += 1
                words += w
                ninfos += i
                cosets += c
                nonorth += rg > 0
                nonzero += ov > 0
    print(f"PASS {cases} code cases ({common_cases} common-defect cases); {words} words; "
          f"{ninfos} information sets; {cosets} affine cosets; {nonorth} nonorthogonal spaces; "
          f"{nonzero} unavoidable overlap cases")


if __name__ == '__main__':
    main()
