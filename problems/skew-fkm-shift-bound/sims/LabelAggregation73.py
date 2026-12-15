#!/usr/bin/env python3
"""Exact cross-label aggregation for the skew-ribbon cut expansion.

All arithmetic is rational. The local-label replay and interval transform are
independent implementations of the same finite sum. Exhaustive positivity
checks are finite evidence, not a proof of the universal positivity claim.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb, factorial, prod
import random


def mul(a, b):
    out = [Q(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def add_scaled(dst, src, scale):
    for i, x in enumerate(src):
        dst[i] += scale * x


def rising(s, k):
    return prod(range(s + 1, s + k + 1))


def W(s):
    p = [Q(1)]
    for j in range(1, s + 1):
        p = mul(p, [Q(j), Q(1)])
    return [x / factorial(s) for x in p]


def groups(a, mask):
    m = len(a)
    ends = [0] + [i for i in range(1, m) if mask >> (i - 1) & 1] + [m]
    return tuple((j - i, sum(a[i:j])) for i, j in zip(ends, ends[1:]))


def v_single(k, s):
    return Q(factorial(k - 1), rising(s, k))


def local_label(a, D, B=None):
    """Compute (product of singleton v_G) Z_D by the first-block recurrence."""
    g = groups(a, D)

    def ratio(block):
        k = sum(u for u, _ in block)
        s = sum(t for _, t in block)
        p = []
        n = 0
        for u, _ in block[:-1]:
            n += u
            p.append(n)
        v = Q(factorial(k - 1), rising(s, k) * prod(p))
        if B is not None:
            for n in p:
                v *= Q(B + n, B)
        return v / prod(v_single(u, t) for u, t in block)

    from functools import lru_cache

    @lru_cache(None)
    def z(start):
        if start == len(g):
            return [Q(1)]
        out = [Q(0)] * (sum(t for _, t in g[start:]) + 1)
        for end in range(start + 1, len(g) + 1):
            block = g[start:end]
            term = mul(W(sum(t for _, t in block)), z(end))
            add_scaled(out, term, (-1) ** (end - start - 1) * ratio(block))
        return out

    fine = prod(v_single(k, s) for k, s in g)
    return [fine * x for x in z(0)]


def cut_factor(k, B=None):
    p = [Q(1)]
    for j in range(1, k):
        slope = Q(1, j) + (Q(1, B) if B is not None else Q(0))
        p = mul(p, [Q(1), -slope])
    return p


def aggregate_transform(a, B=None):
    """A_B(z,x) = sum_C z^|C| product_I phi_{k_I,s_I,B}(z,x)."""
    q = len(a) - 1
    out = []
    for C in range(1 << q):
        c = C.bit_count()
        current = [[Q(1)]]
        for k, s in groups(a, C):
            wx = [Q(factorial(k - 1), rising(s, k)) * x for x in W(s)]
            gz = cut_factor(k, B)
            nxt = [[Q(0)] for _ in range(len(current) + len(gz) - 1)]
            for i, px in enumerate(current):
                term = mul(px, wx)
                for j, coeff in enumerate(gz):
                    add_scaled(nxt[i + j], term, coeff)
            current = nxt
        if len(out) < c + len(current):
            out.extend([[Q(0)] * (sum(a) + 1) for _ in range(c + len(current) - len(out))])
        for j, px in enumerate(current):
            add_scaled(out[c + j], px, Q(1))
    return out


def poly_scale(c, a):
    return [c * x for x in a]


def bi_add(a, b):
    out = []
    for i in range(max(len(a), len(b))):
        x = a[i] if i < len(a) else []
        y = b[i] if i < len(b) else []
        z = [Q(0)] * max(len(x), len(y))
        add_scaled(z, x, Q(1))
        add_scaled(z, y, Q(1))
        out.append(z)
    return out


def bi_mul(a, b):
    out = [[Q(0)] for _ in range(len(a) + len(b) - 1)]
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            add_scaled(out[i + j], mul(x, y), Q(1))
    return out


def bi_shift(a, n):
    return [[Q(0)]] * n + a


def interval_bi(k, s, B=None):
    wx = [Q(factorial(k - 1), rising(s, k)) * x for x in W(s)]
    return [poly_scale(c, wx) for c in cut_factor(k, B)]


def aggregate_dp(a, B=None):
    """O(m^2) renewal recurrence for the same interval transform."""
    m = len(a)
    dp = [[[Q(1)]]]
    for end in range(1, m + 1):
        total = []
        for start in range(end):
            term = bi_mul(dp[start], interval_bi(end - start, sum(a[start:end]), B))
            if start:
                term = bi_shift(term, 1)
            total = bi_add(total, term)
        dp.append(total)
    return dp[m]


def check_profile(a, B=None, verify_labels=False):
    transformed = aggregate_dp(a, B)
    m = len(a)
    A = sum(a)
    expected_zero = [Q(factorial(m - 1), rising(A, m)) * x for x in W(A)]
    assert transformed[0] == expected_zero, (a, B, transformed[0], expected_zero)
    if B is None:
        total = [Q(0)] * (A + 1)
        for row in transformed:
            add_scaled(total, row, Q(1))
        expected_total = [Q(1)]
        for ai in a:
            expected_total = mul(expected_total, [x / (ai + 1) for x in W(ai)])
        assert total == expected_total, (a, total, expected_total)
    for r, got in enumerate(transformed):
        assert all(x >= 0 for x in got), (a, r, B, got)
        if verify_labels:
            direct = [Q(0)] * (sum(a) + 1)
            for D in range(1 << (len(a) - 1)):
                if D.bit_count() == r:
                    add_scaled(direct, local_label(a, D, B), Q(1))
            assert direct == got, (a, r, B, direct, got)


def bad_cluster_and_aggregate():
    a = (0, 1, 0, 0, 0, 0)
    # D=0b00111 gives groups (1,0),(1,1),(1,0),(3,0).
    weighted = local_label(a, 0b00111)
    assert weighted == [Q(-1, 840), Q(-1, 840)]
    # The final group has v_(3,0)=1/3, so its normalized Z is -W_1/140.
    expected = [Q(1, 42), Q(269, 2520), Q(967, 5040),
                Q(113, 840), Q(197, 5040), Q(1, 252)]
    got = aggregate_transform(a)
    for r, c in enumerate(expected):
        assert got[r] == [c, c], (r, got[r], c)
    # The same aggregate remains positive at finite B=17.
    finite = aggregate_transform(a, B=17)
    assert all(all(x > 0 for x in row) for row in finite)


def exhaustive_small():
    pairs = 0
    for m in range(2, 7):
        for a in product(range(3), repeat=m):
            check_profile(a)
            assert aggregate_transform(a) == aggregate_dp(a), a
            check_profile(a, B=m)
            assert aggregate_transform(a, B=m) == aggregate_dp(a, B=m), (a, m)
            check_profile(a, B=m - 1)
            assert aggregate_transform(a, B=m - 1) == aggregate_dp(a, B=m - 1), (a, m - 1)
            pairs += 3 * m
    for m in range(1, 21):
        got = aggregate_dp((0,) * m)
        expected = [Q(1)]
        for j in range(1, m):
            expected = mul(expected, [Q(j), Q(1)])
        expected = [x / factorial(m) for x in expected]
        assert got == [[x] for x in expected], (m, got, expected)
        if m > 1:
            for B in {m - 1, m, 2 * m, 17}:
                finite = aggregate_dp((0,) * m, B)
                expected_B = [Q(1)]
                for j in range(1, m):
                    expected_B = mul(expected_B, [Q(j), Q(1) - Q(j, B)])
                expected_B = [x / factorial(m) for x in expected_B]
                assert finite == [[x] for x in expected_B], (m, B, finite, expected_B)
    return pairs


def seeded_finite_B():
    rng = random.Random(7312027)
    pairs = 0
    for _ in range(40):
        m = rng.randint(8, 12)
        a = tuple(rng.randint(0, 4) for _ in range(m))
        B = rng.choice([None, m - 1, m, m + 5, 2 * m, 17])
        transformed = aggregate_dp(a, B)
        assert all(all(x >= 0 for x in row) for row in transformed), (a, B, transformed)
        pairs += m
    for _ in range(4):
        a = tuple(rng.randint(0, 8) for _ in range(7))
        check_profile(a, B=17, verify_labels=True)
        assert aggregate_transform(a, 17) == aggregate_dp(a, 17)
        pairs += len(a)
    return pairs

if __name__ == "__main__":
    bad_cluster_and_aggregate()
    print("PASS six-row negative local cluster and positive cross-label aggregate", flush=True)
    n = exhaustive_small()
    print(f"PASS exhaustive profiles: {n} profile/r pairs", flush=True)
    k = seeded_finite_B()
    print(f"PASS seeded finite-B profiles and independent label replay: {k} profile/r pairs", flush=True)
