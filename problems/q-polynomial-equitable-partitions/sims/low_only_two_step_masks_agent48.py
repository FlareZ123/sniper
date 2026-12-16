#!/usr/bin/env python3
"""Exact support-mask and arithmetic checks for the t=5 residual.

For vectors over an odd prime field, two vectors with support masks M,N
can sum to a vector with support Y exactly when
    M symmetric_difference N subset Y subset M union N.
The script checks this identity over F_3 in small dimensions, exhausts all
one-/two-mask families through five coordinates, and checks the exact
integer inequalities/divisibility used in the one-/two-mask obstruction.
"""
from itertools import product, combinations


def support_mask(v):
    return sum((1 << i) for i, x in enumerate(v) if x != 0)


def masks(n):
    return list(range(1, 1 << n))


def two_sum_supports(n, q, m, k):
    xs = [v for v in product(range(q), repeat=n) if support_mask(v) == m]
    ys = [v for v in product(range(q), repeat=n) if support_mask(v) == k]
    return {support_mask(tuple((x[i] + y[i]) % q for i in range(n)))
            for x in xs for y in ys}


def interval_supports(n, m, k):
    lo = m ^ k
    hi = m | k
    return {y for y in range(1 << n)
            if (lo & ~y) == 0 and (y & ~hi) == 0}


def check_interval_identity():
    checks = 0
    for n in (1, 2, 3):
        for m in range(1 << n):
            for k in range(1 << n):
                got = two_sum_supports(n, 3, m, k)
                expected = interval_supports(n, m, k)
                assert got == expected, (n, m, k, got, expected)
                checks += 1
    return checks


def family_covers_all_supports(family, n):
    for y in range(1, 1 << n):
        if y in family:
            continue
        if not any(y in interval_supports(n, m, k)
                   for m in family for k in family):
            return False
    return True


def check_small_families():
    checked = 0
    valid_singletons = 0
    valid_pairs = 0
    no_full_pairs = 0
    for n in range(2, 6):
        ms = masks(n)
        full = (1 << n) - 1
        for m in ms:
            family = {m}
            checked += 1
            if family_covers_all_supports(family, n):
                valid_singletons += 1
                assert m == full, (n, m)
        for m, k in combinations(ms, 2):
            family = {m, k}
            checked += 1
            if family_covers_all_supports(family, n):
                valid_pairs += 1
                assert m | k == full, (n, m, k)
                if full not in family:
                    no_full_pairs += 1
                    assert (m ^ k).bit_count() == 2, (n, m, k)
                    assert m.bit_count() == n - 1 and k.bit_count() == n - 1, (n, m, k)
    for n in range(2, 6):
        full = (1 << n) - 1
        for i, j in combinations(range(n), 2):
            family = {full ^ (1 << i), full ^ (1 << j)}
            assert family_covers_all_supports(family, n), (n, i, j)
    return {"families_checked": checked, "valid_singleton_families": valid_singletons,
            "valid_two_mask_families": valid_pairs, "valid_two_mask_no_full": no_full_pairs}


def check_divisibility_elimination():
    q, r, s = 3, 5, 7
    Q = q * r * s
    for B in range(Q):
        for C in range(Q):
            if (q * C) % Q == 0 and (r * B) % Q == 0 and (s * (B + C)) % Q == 0:
                assert B == 0 and C == 0, (B, C)
    return {"prime_triple": (q, r, s), "modulus": Q, "residue_pairs_checked": Q * Q}


def check_ramanujan_patterns():
    primes = (3, 5, 7, 11, 13)
    q, r, s = primes[:3]
    Q = 1
    for p in primes:
        Q *= p
    full = set(range(5))
    M = full - {0}
    N = full - {1}

    def R(mask, zero):
        value = 1
        for i in mask:
            value *= primes[i] - 1 if i in zero else -1
        return value

    eps = (-1) ** 4
    assert R(full, set()) == -1
    assert R(full, {0}) - R(full, set()) == q
    assert R(M, set()) == eps and R(N, set()) == eps
    assert R(M, {0}) - R(M, set()) == 0
    assert R(N, {0}) - R(N, set()) == -eps * q
    assert R(M, {1}) - R(M, set()) == -eps * r
    assert R(N, {1}) - R(N, set()) == 0
    assert R(M, {2}) - R(M, set()) == -eps * s
    assert R(N, {2}) - R(N, set()) == -eps * s
    return {"thin_primes": primes, "Q": Q, "patterns": "PASS"}


def check_spectral_bound():
    assert 4 * 33**2 < 6 * 28**2
    assert 2**5 == 32
    assert 2 * (2**4) == 32
    return {"squared_comparison": "4*33^2 < 6*28^2",
            "ratio_bound": "55/56 < 1", "P_min": 32}


def main():
    print({"F3_interval_cases": check_interval_identity(),
           "small_family_cases": check_small_families(),
           "divisibility_check": check_divisibility_elimination(),
           "ramanujan_patterns": check_ramanujan_patterns(),
           "spectral_bound": check_spectral_bound(), "status": "PASS"})


if __name__ == "__main__":
    main()
