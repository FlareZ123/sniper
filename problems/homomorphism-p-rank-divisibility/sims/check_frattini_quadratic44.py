#!/usr/bin/env python3
"""Exhaustive finite diagnostics for class-two exponent-four Frattini data.

Vectors over F_2 are bit masks. This is diagnostic code, not a proof of
statements in unbounded dimension.
"""
from itertools import combinations, product
from functools import lru_cache
from math import gcd


def basis(xs, n):
    pivots = {}
    for x in xs:
        y = x
        for j in sorted(pivots):
            if (y >> j) & 1:
                y ^= pivots[j]
        if y:
            j = (y & -y).bit_length() - 1
            for i in list(pivots):
                if (pivots[i] >> j) & 1:
                    pivots[i] ^= y
            pivots[j] = y
    return tuple(pivots[j] for j in sorted(pivots))


def span(B):
    s = {0}
    for b in B:
        s |= {x ^ b for x in tuple(s)}
    return s


def subspaces(n):
    out = []
    for r in range(n + 1):
        for piv in combinations(range(n), r):
            slots = [(i, j) for i in range(r)
                     for j in range(piv[i] + 1, n) if j not in piv]
            for bits in range(1 << len(slots)):
                rows = [1 << j for j in piv]
                for k, (i, j) in enumerate(slots):
                    if (bits >> k) & 1:
                        rows[i] |= 1 << j
                out.append(tuple(rows))
    return tuple(out)


def wedge(u, v, d):
    out, pos = 0, d
    for i in range(d):
        for j in range(i + 1, d):
            if ((u >> i & 1) * (v >> j & 1)
                    + (u >> j & 1) * (v >> i & 1)) & 1:
                out |= 1 << pos
            pos += 1
    return out


def gamma(v, d):
    out, pos = v, d
    for i in range(d):
        for j in range(i + 1, d):
            if (v >> i & 1) and (v >> j & 1):
                out |= 1 << pos
            pos += 1
    return out


def cocycle(v, u, d):
    out = 0
    for i in range(d):
        if (v >> i & 1) and (u >> i & 1):
            out |= 1 << i
    pos = d
    for i in range(d):
        for j in range(i + 1, d):
            if (v >> j & 1) and (u >> i & 1):
                out |= 1 << pos
            pos += 1
    return out


def edim(d):
    return d + d * (d - 1) // 2


def g_images(cols, d):
    return tuple([gamma(x, d) for x in cols] +
                 [wedge(cols[i], cols[j], d)
                  for i in range(len(cols)) for j in range(i + 1, len(cols))])


def gmap(x, cols, d):
    imgs, y = g_images(cols, d), 0
    while x:
        b = x & -x
        y ^= imgs[b.bit_length() - 1]
        x ^= b
    return y


def gsub(S, d):
    return basis(g_images(S, d), edim(d))


@lru_cache(None)
def general_linear_group(d):
    out = [()]
    for _ in range(d):
        out = [a + (x,) for a in out for x in range(1, 1 << d)
               if x not in span(a)]
    return tuple(out)


@lru_cache(None)
def canonical(d, K):
    K = basis(K, edim(d))
    return min(basis((gmap(x, g, d) for x in K), edim(d))
               for g in general_linear_group(d))


def support_vector(z, d):
    good = [S for S in subspaces(d) if z in span(gsub(S, d))]
    assert good
    cur = span(good[0])
    for S in good[1:]:
        cur &= span(S)
    return basis(cur, d)


def support_subspace(K, d):
    return basis((x for z in K for x in support_vector(z, d)), d)


def full_support(K, d):
    return len(support_subspace(K, d)) == d


def induced(K, S, d):
    return basis((x for x in range(1 << edim(len(S)))
                  if gmap(x, S, d) in span(K)), edim(len(S)))


def profile(d, K, A):
    out = {}
    for S in subspaces(d):
        e = len(S)
        if e > A:
            continue
        KS = induced(K, S, d)
        if full_support(KS, e):
            typ = (e, canonical(e, KS))
            out[typ] = out.get(typ, 0) + 1
    return out


def direct_sum_relation(K1, d1, K2, d2):
    d = d1 + d2
    c1 = tuple(1 << i for i in range(d1))
    c2 = tuple(1 << (d1 + i) for i in range(d2))
    return basis([gmap(x, c1, d) for x in K1] +
                 [gmap(x, c2, d) for x in K2], edim(d))


def multiply_profiles(a, b, A):
    out = {}
    for (d, K), m in a.items():
        for (e, L), n in b.items():
            if d + e <= A:
                typ = (d + e, canonical(d + e,
                                        direct_sum_relation(K, d, L, e)))
                out[typ] = out.get(typ, 0) + m * n
    return {t: n for t, n in out.items() if n}


def quotient_representatives(K, n):
    KS = span(K)
    unseen, reps = set(range(1 << n)), []
    while unseen:
        x = min(unseen)
        coset = {x ^ k for k in KS}
        reps.append(min(coset))
        unseen -= coset
    return tuple(reps)


def test_quadratic_cocycle():
    polar_pairs = 0
    for d in range(1, 6):
        for v in range(1 << d):
            for u in range(1 << d):
                assert gamma(v ^ u, d) == (
                    gamma(v, d) ^ gamma(u, d) ^ wedge(v, u, d))
                assert cocycle(v, u, d) ^ cocycle(u, v, d) == wedge(v, u, d)
                assert cocycle(v, v, d) == gamma(v, d)
                polar_pairs += 1
                for w in range(1 << d):
                    assert (cocycle(v, u, d) ^ cocycle(v ^ u, w, d)
                            == cocycle(u, w, d) ^ cocycle(v, u ^ w, d))
    return polar_pairs


def test_subspace_intersection():
    count = 0
    for d in range(1, 5):
        ss = subspaces(d)
        for S in ss:
            for T in ss:
                assert (span(gsub(S, d)) & span(gsub(T, d))
                        == span(gsub(basis(span(S) & span(T), d), d)))
                count += 1
    return count


def test_block_diagonal():
    count = 0
    for d1, d2 in ((1, 1), (1, 2), (2, 2), (2, 3), (3, 3)):
        d = d1 + d2
        for S in subspaces(d):
            left = span(gsub(S, d))
            block_gens = (
                [gamma(x, d) for x in range(1 << d1)]
                + [gamma(x << d1, d) for x in range(1 << d2)]
                + [wedge(x, y, d) for x in range(1 << d1)
                   for y in range(1 << d1) if x < y]
                + [wedge(x << d1, y << d1, d) for x in range(1 << d2)
                   for y in range(1 << d2) if x < y])
            block = span(basis(block_gens, edim(d)))
            lhs = left & block
            S1 = basis((x for x in span(S) if x >> d1 == 0), d1)
            S2 = basis((x >> d1 for x in span(S)
                        if x & ((1 << d1) - 1) == 0), d2)
            im1 = span(gmap(x, tuple(1 << i for i in range(d1)), d)
                       for x in gsub(S1, d1))
            im2 = span(gmap(x, tuple(1 << (d1 + i) for i in range(d2)), d)
                       for x in gsub(S2, d2))
            assert lhs == span(basis(im1 | im2, edim(d)))
            assert im1 & im2 == {0}
            count += 1
    return count


def test_profile_multiplicativity():
    count = 0
    for d1, d2 in ((1, 1), (1, 2), (2, 1)):
        for K1 in subspaces(edim(d1)):
            for K2 in subspaces(edim(d2)):
                K = direct_sum_relation(K1, d1, K2, d2)
                lhs = profile(d1 + d2, K, 3)
                rhs = multiply_profiles(profile(d1, K1, 3),
                                        profile(d2, K2, 3), 3)
                assert lhs == rhs, (d1, d2, K1, K2, lhs, rhs)
                count += 1
    return count


def test_hom_counts():
    count = 0
    for ds in (1, 2):
        for dt in (1, 2):
            for Ks in subspaces(edim(ds)):
                for Kt in subspaces(edim(dt)):
                    Kt_span = span(Kt)
                    admissible = [cols for cols in product(
                        range(1 << dt), repeat=ds)
                        if all(gmap(k, cols, dt) in Kt_span for k in Ks)]
                    c = edim(dt) - len(Kt)
                    formula = (1 << (c * ds)) * len(admissible)
                    reps = quotient_representatives(Kt, edim(dt))
                    target_elements = [(v, z) for v in range(1 << dt)
                                       for z in reps]
                    brute = 0
                    for images in product(target_elements, repeat=ds):
                        cols = tuple(y[0] for y in images)
                        rel_images = ([gamma(v, dt) for v in cols]
                                      + [wedge(cols[i], cols[j], dt)
                                         for i in range(ds)
                                         for j in range(i + 1, ds)])
                        good = True
                        for rel in Ks:
                            z, idx = 0, 0
                            for bit in range(edim(ds)):
                                if (rel >> bit) & 1:
                                    z ^= rel_images[idx]
                                idx += 1
                            if z not in Kt_span:
                                good = False
                                break
                        if good:
                            brute += 1
                    assert brute == formula, (ds, dt, Ks, Kt, brute, formula)
                    count += 1
    return count


def aut_order(d, K):
    return sum(1 for g in general_linear_group(d)
               if basis((gmap(x, g, d) for x in K), edim(d)) == K)


def t_multiply(x, y, A):
    out = {}
    for (d, K), a in x.items():
        for (e, L), b in y.items():
            if d + e <= A:
                typ = (d + e, canonical(d + e,
                                        direct_sum_relation(K, d, L, e)))
                out[typ] = out.get(typ, 0) + a * b
    return {t: c for t, c in out.items() if c}


def t_inverse(x, A):
    unit = (0, ())
    assert x.get(unit, 0) == 1
    w = {t: -c for t, c in x.items() if t != unit}
    out, power = {unit: 1}, {unit: 1}
    for _ in range(A):
        power = t_multiply(power, w, A)
        for t, c in power.items():
            out[t] = out.get(t, 0) + c
    return {t: c for t, c in out.items() if c}


def t_power(x, n, A):
    if n < 0:
        return t_power(t_inverse(x, A), -n, A)
    out = {(0, ()): 1}
    while n:
        if n & 1:
            out = t_multiply(out, x, A)
        x = t_multiply(x, x, A)
        n //= 2
    return out


def mobius(r):
    return (-1) ** r * 2 ** (r * (r - 1) // 2)


def y_factor(d, K, A):
    out = {(0, ()): 1}
    for S in subspaces(d):
        z = profile(len(S), induced(K, S, d), A)
        out = t_multiply(out, t_power(z, mobius(d - len(S)), A), A)
    return out


def d_multiply(x, y, A, M):
    out = {}
    for (d, K), a in x.items():
        for (e, L), b in y.items():
            if d + e > A:
                continue
            typ = (d + e, canonical(d + e,
                                    direct_sum_relation(K, d, L, e)))
            coeff = aut_order(*typ) // (aut_order(d, K) * aut_order(e, L))
            out[typ] = (out.get(typ, 0) + a * b * coeff) % M
    return {t: c for t, c in out.items() if c % M}


def d_power(x, n, A, M):
    out = {(0, ()): 1}
    while n:
        if n & 1:
            out = d_multiply(out, x, A, M)
        x = d_multiply(x, x, A, M)
        n //= 2
    return out


def test_wreath_product_stabilizers():
    A = 3
    indecomp_by_dim, reps_by_dim = {}, {}
    for d in range(1, A + 1):
        reps = sorted({canonical(d, K) for K in subspaces(edim(d))
                       if full_support(K, d)})
        reps_by_dim[d] = reps
        indecomp = []
        for K in reps:
            decomposable = any(
                canonical(d, direct_sum_relation(K1, e, K2, d - e)) == K
                for e in range(1, d)
                for K1 in reps_by_dim[e]
                for K2 in reps_by_dim[d - e])
            if not decomposable:
                indecomp.append(K)
        indecomp_by_dim[d] = indecomp

    def factors(d, K):
        for e in range(1, d):
            for K1 in indecomp_by_dim[e]:
                for K2 in indecomp_by_dim[d - e]:
                    if canonical(d, direct_sum_relation(K1, e, K2, d - e)) == K:
                        return factors(e, K1) + factors(d - e, K2)
        return [(d, K)]

    count = 0
    for d, reps in reps_by_dim.items():
        for K in reps:
            fs = factors(d, K)
            multiplicities = {}
            for typ in fs:
                multiplicities[typ] = multiplicities.get(typ, 0) + 1
            expected = 1
            for (e, L), m in multiplicities.items():
                expected *= aut_order(e, L) ** m
                for j in range(2, m + 1):
                    expected *= j
            assert aut_order(d, K) == expected, (d, K, fs,
                                                  aut_order(d, K), expected)
            count += 1
    return count


def test_A2_profile_orders():
    A, tests = 2, 0
    reps_by_dim, indecomposables = {}, []
    for d in range(1, A + 1):
        reps = sorted({canonical(d, K) for K in subspaces(edim(d))
                       if full_support(K, d)})
        reps_by_dim[d] = reps
        for K in reps:
            decomposable = any(
                canonical(d, direct_sum_relation(K1, e, K2, d - e)) == K
                for e in range(1, d)
                for K1 in reps_by_dim[e]
                for K2 in reps_by_dim[d - e])
            if not decomposable:
                indecomposables.append((d, K))
    for d, K in indecomposables:
        a = aut_order(d, K)
        y = y_factor(d, K, A)
        phi_y = {t: c * aut_order(*t) for t, c in y.items()}
        for M in (3, 5, 7, 9, 15, 21, 25):
            expected = M // gcd(M, a)
            identity = {(0, ()): 1}
            assert d_power(phi_y, expected, A, M) == identity
            for k in range(1, expected):
                assert d_power(phi_y, k, A, M) != identity
            tests += 1
    return len(indecomposables), tests


def main():
    print("quadratic/cocycle checks:", test_quadratic_cocycle())
    print("subspace-intersection checks:", test_subspace_intersection())
    print("block-diagonal checks:", test_block_diagonal())
    print("profile multiplicativity checks:", test_profile_multiplicativity())
    print("explicit hom-count checks:", test_hom_counts())
    print("wreath-product stabilizer checks:", test_wreath_product_stabilizers())
    print("A=2 profile-order checks:", test_A2_profile_orders())


if __name__ == "__main__":
    main()
