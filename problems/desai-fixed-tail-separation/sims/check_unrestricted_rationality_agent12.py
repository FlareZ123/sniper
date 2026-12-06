#!/usr/bin/env python3
"""Exact diagnostics for unrestricted Desai rationality classification.
Uses only the Python standard library. The asymptotic and analytic arguments
are proved in the manuscript, not inferred from these finite tests.
"""
from fractions import Fraction
from math import comb, factorial


def partitions(n, lo=2):
    if n == 0:
        yield ()
    else:
        for l in range(lo, n + 1):
            if n == l:
                yield (l,)
            elif n - l >= l:
                for t in partitions(n - l, l):
                    yield (l,) + t


def poly(ls):
    """Integer coefficients of prod (1-(-t)^l)."""
    p = [1]
    for l in ls:
        s = 1 if l % 2 else -1
        p += [0] * l
        for i in range(len(p) - 1, l - 1, -1):
            p[i] += s * p[i - l]
    return p


def mul(p, q):
    r = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        if a:
            for j, b in enumerate(q):
                if b:
                    r[i + j] += a * b
    return r


def parity(ls):
    return sum(l % 2 == 0 for l in ls) % 2


def weights(m):
    fs = [factorial(i) for i in range(m + 4)]
    return ([fs[h] * fs[m - h] for h in range(m + 1)],
            [fs[h + 1] * fs[m - h + 1] for h in range(m + 1)],
            fs[m + 1], fs[m + 3])


def nums(p, w):
    return (sum(a * b for a, b in zip(w[0], p)),
            sum(a * b for a, b in zip(w[1], p)))


def normalized(p, w):
    a, b = nums(p, w)
    return Fraction(a, w[2]), Fraction(4 * b, w[3])


def check_endpoint_and_profiles(max_mass=50):
    count = single = 0
    profiles = {}
    for M in range(2, max_mass + 1):
        ws = [weights(M + e) for e in (0, 1)]
        bases = [mul([1] + [0] * (M - 1) + [(-1)**e],
                     [1, -1] if e else [1]) for e in (0, 1)]
        bn = [nums(bases[e], ws[e]) for e in (0, 1)]
        for ls in partitions(M):
            e = parity(ls)
            p = mul(poly(ls), [1, -1] if e else [1])
            assert p == p[::-1]
            key = (e,) + normalized(p, ws[e])
            assert key not in profiles, (profiles.get(key), ls, key)
            profiles[key] = ls
            if len(ls) < 2:
                continue
            count += 1
            a, b = nums(p, ws[e])
            if a == bn[e][0]:
                single += 1
                assert b != bn[e][1], (M, ls)
    return count, single, len(profiles)


def check_fixed_tails(maxN=32):
    tails = [(), (2,), (3,), (4,), (2, 3), (3, 3), (2, 2, 5), (6, 7), (2, 3, 4, 5)]
    count = single = 0
    for rho in tails:
        a, lo, P, e0 = sum(rho), max(rho, default=1) + 1, poly(rho), parity(rho)
        for N in range(2 * lo, maxN + 1):
            ws = {}
            for e in (0, 1):
                m = N + a + e
                A = mul(P, [1, -1] if e else [1])
                B = mul(A, [1] + [0] * (N - 1) + [(-1)**(e ^ e0)])
                w = weights(m)
                ws[e] = A, w, nums(B, w)
            for ls in partitions(N, lo):
                if len(ls) < 2:
                    continue
                e = e0 ^ parity(ls)
                A, w, base = ws[e]
                q = mul(A, poly(ls))
                assert q == q[::-1]
                got = nums(q, w)
                count += 1
                if got[0] == base[0]:
                    single += 1
                    assert got[1] != base[1], (rho, ls)
    return count, single


def witt_counts(mult, degree, L):
    """Formal prod (1-q^l)^b_l = 1-mult*q^degree."""
    b = [0] * (L + 1)
    for l in range(1, L + 1):
        A = degree * mult**(l // degree) if l % degree == 0 else 0
        R = A - sum(k * b[k] for k in range(1, l) if l % k == 0)
        assert R >= 0 and R % l == 0
        b[l] = R // l
    return b


def check_witt_tail():
    count = 0
    for mult in (2, 3, 4):
        for d in (2, 3, 4):
            for k in (3, 4, 5):
                L = d * k
                b = witt_counts(mult, d, L + 1)
                assert b[L] > 0
                prefix = tuple(l for l in range(2, L) for _ in range(b[l]))
                # Missing or excess next cycle count, plus mixed-parity escaping mass.
                for c in (0, b[L] + 1):
                    ls = prefix + (L,) * c + (L + 1, L + 2, 2 * L + 1)
                    M, e = sum(ls), parity(ls)
                    m = M + e
                    actual = mul(poly(ls), [1, -1] if e else [1])
                    assert actual == actual[::-1]
                    P = [1] + [0] * (d - 1) + [-mult * (-1)**d]
                    Q = mul(P, [1, -1] if e else [1])
                    assert 2 * (len(Q) - 1) < m
                    base = [0] * (m + 1)
                    for h, a in enumerate(Q):
                        base[h] += a
                        base[m - h] += a
                    assert actual[:L] == base[:L]
                    assert actual[L] - base[L] == (-1)**(L + 1) * (c - b[L]) != 0
                    w = weights(m)
                    assert nums(actual, w) != nums(base, w), (mult, d, L, c)
                    count += 1
    return count


def check_beta_and_groups():
    steps = groups = 0
    for m in range(4, 121):
        for h in range(m):
            K0 = Fraction(2, (m + 1) * comb(m, h))
            K0next = Fraction(2, (m + 1) * comb(m, h + 1))
            K1 = Fraction(8 * factorial(h + 1) * factorial(m - h + 1), factorial(m + 3))
            r = Fraction(4 * (h + 1) * (m - h + 1), (m + 2) * (m + 3))
            rn = Fraction(4 * (h + 2) * (m - h), (m + 2) * (m + 3))
            assert K1 == r * K0
            assert K0next / K0 == Fraction(h + 1, m - h)
            assert rn - r == Fraction(4 * (m - 2*h - 1), (m + 2) * (m + 3))
            steps += 1
    for L in range(2, 17):
        for R in range(4, 40):
            for r in range(2, R // 2 + 1):
                assert comb(R * L, r * L) >= comb(R, r)**L
                assert comb(R * L + L - 1, r * L) >= comb(R, r)**L
                groups += 2
    return steps, groups


if __name__ == '__main__':
    a, b, p = check_endpoint_and_profiles()
    c, d = check_fixed_tails()
    e = check_witt_tail()
    f, g = check_beta_and_groups()
    print(f'PASS {a} multi-cycle endpoint tests ({b} first-moment collisions, zero double), '
          f'{p} distinct bounded-mass profiles, {c} fixed-tail comparisons '
          f'({d} first-moment collisions, zero double), {e} Witt-prefix mismatch tests, '
          f'{f} beta identities, {g} binomial group inequalities')
