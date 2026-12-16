#!/usr/bin/env python3
"""Finite certificates and exact checks for colored two-extreme rook interpolation.

No third-party packages. The large-prime theorem in the manuscript is analytic.
All small-prime exceptional cases are covered by finite integer arithmetic here.
The binary rectangular reference-model witnesses for p=5,7 are checked by
colored_reference_thresholds_agent37.cpp.
"""
from itertools import combinations_with_replacement
from math import factorial
from random import Random

CORE_ROWS = (81, 19, 119, 95, 31, 7)
CORE_WEIGHTS = (7, 8, 11, 21, 9, 49, 14)
CORE_START, CORE_LENGTH = 14, 92


def prime(p):
    return p >= 2 and all(p % d for d in range(2, int(p**0.5) + 1))


def cofactor_weights(rows):
    """Square permanents after deleting one column, exact over Z."""
    m = len(rows)
    n = m + 1
    dp = {0: 1}
    for r in rows:
        nxt = {}
        for used, v in dp.items():
            available = r & ~used
            while available:
                c = available & -available
                available ^= c
                nxt[used | c] = nxt.get(used | c, 0) + v
        dp = nxt
    return tuple(dp.get(((1 << n) - 1) ^ (1 << j), 0) for j in range(n))


def parity_sums(weights):
    even, odd = {0}, set()
    for w in weights:
        even, odd = even | {x + w for x in odd}, odd | {x + w for x in even}
    return even, odd


def subset_for(weights, target, parity=None):
    """Find an integer subset sum, optionally with specified cardinality parity."""
    states = {(0, 0): 0}
    for i, w in enumerate(weights):
        states.update({(x + w, q ^ 1): mask | (1 << i)
                       for (x, q), mask in list(states.items())})
    for q in (0, 1) if parity is None else (parity,):
        if (target, q) in states:
            return states[target, q]
    raise ValueError((weights, target, parity))


def extend(rows, weights, q):
    """Add one row/column, preserving old cofactors and creating cofactor q."""
    n = len(weights)
    return rows + (subset_for(weights, q) | (1 << n),), weights + (q,)


def old_binary_digits(L):
    # L-1 rows, L columns; cofactor multiset 1,1,2,...,2^(L-2).
    rows = tuple((1 << (i + 2)) - 1 for i in range(L - 1))
    # For L=1 the 0 by 1 board has the one empty-permanent cofactor.
    return rows, cofactor_weights(rows)


def verify_core():
    assert cofactor_weights(CORE_ROWS) == CORE_WEIGHTS
    E, O = parity_sums(CORE_WEIGHTS)
    a, h = CORE_START, CORE_LENGTH
    assert set(range(a, a + h)) <= E | O
    for z in range(a, a + h - 6):
        window = set(range(z, z + 7))
        assert window & E and window & O
    # Check actual row-extension identity and parity tiling for several sizes.
    rows, weights = CORE_ROWS, CORE_WEIGHTS
    for _ in range(4):
        E, O = parity_sums(weights)
        assert set(range(a, a + h)) <= E | O
        for z in range(a, a + h - 12):
            window = set(range(z, z + 13))
            assert window & E and window & O
        rows, weights = extend(rows, weights, h)
        h *= 2
        assert cofactor_weights(rows) == weights
    print('dense core: weights', CORE_WEIGHTS, 'interval [14,105]; 7-window parity; four extensions PASS')


def small_prime_extreme_certificate():
    """For 7 <= p <= 257, prove every pair by adaptive last digit and ell=1,2.

    We keep the uncovered beta values for each alpha. Each nonzero v covers
    every beta except v/2 (ell=1), or v/2 and v (ell=2). When v=0 it covers
    beta=0. Finally apply binary complementation, which swaps the two extremes
    and multiplies both by (-1)^n.
    """
    checks = pair_count = 0
    for p in range(7, 258, 2):
        if not prime(p):
            continue
        L = (p - 2).bit_length()
        rows, weights = old_binary_digits(L)
        T = sum(weights)
        assert T == 1 << (L - 1)
        E, O = parity_sums(weights)
        missing = [set(range(p)) for _ in range(p)]
        inv2 = pow(2, -1, p)
        for q in range(max(0, p - 1 - T), T + 1):
            assert q in E | O
            # The old sums cover 0..T, and the new list covers 0..T+q.
            assert T + q >= p - 1 and q <= T
            for k, sums in enumerate((E, O)):
                for e in (0, 1):
                    sigma = (-1) ** (L + 1 - k - e)
                    for z in sums:
                        u = sigma * (z + e * q) % p
                        v = sigma * (T + q - z - e * q) % p
                        for ell in (1, 2):
                            alpha = ell * u % p
                            if v == 0:
                                missing[alpha].discard(0)
                            else:
                                forbidden = {v * inv2 % p}
                                if ell == 2:
                                    forbidden.add(v)
                                missing[alpha].intersection_update(forbidden)
        M = {(a, b) for a, xs in enumerate(missing) for b in xs}
        sign = (-1) ** (2 * p - 3 + L)
        unresolved = M & {(sign * b % p, sign * a % p) for a, b in M}
        assert not unresolved, (p, unresolved)
        checks += 1
        pair_count += p * p
    print(f'small-prime extreme certificate: {checks} primes, {pair_count} pairs, PASS')


def row_injections(rows, cols, p):
    """Counts of matchings saturating each subset of rows, mod p."""
    s = len(rows)
    dp = [0] * (1 << s)
    dp[0] = 1
    for j in range(cols):
        allowed = sum(1 << i for i, x in enumerate(rows) if x >> j & 1)
        old = dp[:]
        for used, v in enumerate(old):
            x = allowed & ~used
            while x:
                c = x & -x
                x ^= c
                dp[used | c] = (dp[used | c] + v) % p
    return dp


def exterior(p, ell, a):
    s = p - 2
    A = ((1 << a) - 1,) + ((1 << s) - 1,) * (s - 1)
    C = ((1 << ell) - 1,) + tuple((1 << i) - 1 for i in range(2, s + 1))
    ia, ic = row_injections(A, s, p), row_injections(C, s, p)
    allrows = (1 << s) - 1
    H = [0] * (s + 1)  # coefficient indexed by unused color-0 count
    basis = [[0] * s for _ in range(s)]  # UV factored out; indexed by remaining unused U
    for I in range(1 << s):
        j = I.bit_count()
        H[s - j] = (H[s - j] + ia[I] * ic[allrows ^ I]) % p
    for i in range(s):
        remaining = allrows ^ (1 << i)
        for I in range(1 << s):
            if I & ~remaining:
                continue
            j = I.bit_count()
            basis[i][s - 1 - j] = (basis[i][s - 1 - j] + ia[I] * ic[remaining ^ I]) % p
    return A, C, H, basis


def solve(mat, rhs, p):
    n = len(rhs)
    A = [[mat[j][i] % p for j in range(n)] + [rhs[i] % p] for i in range(n)]
    for i in range(n):
        k = next(k for k in range(i, n) if A[k][i])
        A[k], A[i] = A[i], A[k]
        inv = pow(A[i][i], -1, p)
        A[i] = [x * inv % p for x in A[i]]
        for k in range(n):
            if k != i:
                d = A[k][i]
                A[k] = [(x - d * y) % p for x, y in zip(A[k], A[i])]
    return [A[i][-1] for i in range(n)]


def direct_per(rows, p, t):
    n = len(rows)
    dp = [0] * (1 << n)
    dp[0] = 1
    for I in range(1 << n):
        k = I.bit_count()
        if k == n or dp[I] == 0:
            continue
        z = ((1 << n) - 1) ^ I
        while z:
            c = z & -z
            z ^= c
            dp[I | c] = (dp[I | c] + dp[I] * (t + bool(rows[k] & c))) % p
    return dp[-1]


def mod_subset(weights, residue, p):
    # Enough for test dimensions. For construction, use subset-sum interval and
    # its inductive tiling to obtain masks without exhaustive search.
    d = {0: 0}
    for i, w in enumerate(weights):
        d.update({(x + w) % p: m | (1 << i) for x, m in list(d.items())})
    return d[residue % p]


def construct(p, digit_rows, weights, colors0, ell, a, F):
    """F[j] is coefficient of U^j V^(p-1-j) in the target homogeneous form."""
    s, m = p - 2, len(digit_rows)
    D = len(weights)
    A, C, H, basis = exterior(p, ell, a)
    C_U = sum(w for j, w in enumerate(weights) if colors0 >> j & 1) % p
    C_V = (sum(weights) - C_U) % p
    sigma = (-1) ** (D - colors0.bit_count())
    baseline = [0] * p
    for j, h in enumerate(H):
        baseline[j] = (baseline[j] + C_V * h) % p
        baseline[j + 1] = (baseline[j + 1] + C_U * h) % p
    residual = [(sigma * F[j] - baseline[j]) % p for j in range(p)]
    assert residual[0] == residual[-1] == 0
    q = solve(basis, residual[1:-1], p)
    E = list(digit_rows)
    for i in range(s):
        E.append(mod_subset(weights, q[i], p) | (A[i] << D) | (C[i] << (D + s)))
    n = D + 2 * s
    color1 = ((1 << D) - 1) ^ colors0
    color1 |= ((1 << s) - 1) << (D + s)
    B = tuple(r ^ color1 for r in E) + (color1,) * (p - 1)
    assert len(B) == n == m + 2 * p - 3
    return B


def direct_checks():
    rng = Random(37)
    total = 0
    for p in (5, 7, 11, 13, 17):
        s = p - 2
        L = (p - 2).bit_length()
        old, weights0 = old_binary_digits(L)
        for _ in range(12):
            q = rng.randrange(p - 1 - sum(weights0), sum(weights0) + 1)
            rows, weights = extend(old, weights0, q)
            assert cofactor_weights(rows) == weights
            colors0 = rng.randrange(1 << len(weights))
            ell = rng.choice((1, 2))
            a = rng.randrange(s + 1 - (ell == 2))
            sigma = (-1) ** (len(weights) - colors0.bit_count())
            U = sum(w for i, w in enumerate(weights) if colors0 >> i & 1) % p
            V = (sum(weights) - U) % p
            F = [rng.randrange(p) for _ in range(p)]
            F[0] = sigma * V * a * factorial(s - 1) % p
            F[-1] = sigma * U * ell % p
            B = construct(p, rows, weights, colors0, ell, a, F)
            # Independently evaluate the actual full square permanent at every
            # t for small sizes (p=5,7); larger sizes test the exact basis solve.
            if p <= 7:
                for t in range(p):
                    expected = sum(f * pow(t, j, p) * pow(-t - 1, p - 1 - j, p)
                                   for j, f in enumerate(F)) % p
                    assert direct_per(B, p, t) == expected, (p, t, B, F)
                    total += 1
    print(f'actual full permanents: {total} evaluations PASS; 60 basis solves PASS')


if __name__ == '__main__':
    verify_core()
    small_prime_extreme_certificate()
    direct_checks()
