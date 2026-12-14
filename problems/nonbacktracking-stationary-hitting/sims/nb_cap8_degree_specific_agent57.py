"""Exact scalar supplement: at most 24 essential 8-cuts for root degree2,
and at most18 for root degree4, after the proved high-cut orders19..22.

Standalone Python3 standard library. The graph and electrical reductions are
in cut8_degree_specific.md and the frozen seventeen-cut manuscript. This file
checks only the new finite arithmetic, supplied count table, and tail constants.
"""
from fractions import Fraction as F
from functools import lru_cache

TAU = F(2, 9)
NONTRUE = F(9, 40)
DELTA = NONTRUE - TAU
PSTAR = F(559, 630) ** 7
PCUT = F(13, 15) ** 7
A = F(1674427, 8769900)
M = -F(4172173, 26309700)
ESSENTIAL_LIMITS = {2: 24, 4: 18}


def target3(n, k):
    return 3 * (n - 1) * A + 3 * (k // 2) * M


def cut_lower(k, s, root):
    return s * (9 - s) - (8 - k) * root + 2 * root * max(0, s - 1 - k)


@lru_cache(None)
def laminar_count(n, k, K):
    allowed = [(s, r) for s in range(2, n // 2 + 1) for r in (0, 1)
               if cut_lower(k, s, r) <= K and cut_lower(k, n - s, 1 - r) <= K]
    scored = []

    @lru_cache(None)
    def forest(s, r):
        return max([0] + [v + forest(s - size, r - root)
                          for v, size, root in scored
                          if size <= s and root <= r and size - root <= s - r])

    for s, r in allowed:
        # Cached subproblems have smaller mass than the newly added item.
        choices = [0]
        if s - r:
            choices.append(forest(s - 1, r))
        if r:
            choices.append(forest(s - 1, r - 1))
        scored.append((1 + max(choices), s, r))
    return max(forest(n - 1, 0), forest(n - 1, 1))


def electrical_bound(n, k, beta, correction):
    N = n - 1
    m = 4 * N + k // 2
    U = F(m - 1, m + 48)
    tmax = 3 * N // 2 + int(k == 6)
    forest_base = (beta + (F(1, 4) - beta) * PSTAR) * N + correction
    assert NONTRUE <= U <= 1 and 0 < beta <= F(1, 4)

    def reserve(mu):
        return DELTA * ((m - k) * U - N + mu - tmax * (U - TAU))

    if k == 2:
        lo, hi = F(5, 9), F(m + 47, m + 96)
        assert lo <= hi <= 1
        return max(
            (TAU + U) * (N - 2 * w) - TAU * U * (m - 2)
            + 2 * w * w + forest_base + 2 * (1 - beta) * (1 - w)
            - reserve(2 * w)
            for w in (lo, hi)
        )
    ell = F(k + 6, 8 * k - 1)
    V = F(m - 1, m - 1 + (k - 1) ** 2)
    lo, hi = k * ell, min(k * V, N - TAU * (m - k))
    assert ell <= V <= 1 and lo <= hi and F(2, k) >= beta
    return max(
        (TAU + U) * (N - mu) - TAU * U * (m - k)
        + (ell + V) * mu - ell * V * k + forest_base
        + (F(2, k) - beta) * ((k - mu) / (k - 1)) ** (k - 1)
        - reserve(mu)
        for mu in (lo, hi)
    )


def profile_bound(n, k):
    automatic = F(1 if k == 2 else 0)
    expected8 = min(F(laminar_count(n, k, 8)), automatic + ESSENTIAL_LIMITS[k] * PCUT)
    assert isinstance(expected8, F)  # An expected bound is not rounded down.
    candidates = []
    for B in (10, 12, 14):
        correction = sum(
            (F(2, K) - F(2, K + 2))
            * (expected8 if K == 8 else laminar_count(n, k, K))
            for K in range(8, B, 2)
        )
        candidates.append((electrical_bound(n, k, F(2, B), correction), B))
    return min(candidates)


def tail_root_constant(k):
    if k == 2:
        return max(F(2, 9) - F(22, 9) * w + 2 * w * w
                   + F(8, 5) * (1 - w) - DELTA * (2 * w - 1) + F(1, 20)
                   for w in (F(5, 9), F(1)))
    ell = F(k + 6, 8 * k - 1)
    eta = int(k == 6)
    return max(F(k, 9) - k * ell + (ell - TAU) * mu
               + (F(2, k) - F(1, 5)) * ((k - mu) / (k - 1)) ** (k - 1)
               - DELTA * (mu - F(k, 2) - F(7 * eta, 9))
               for mu in (k * ell, F(k)))


def main():
    assert ESSENTIAL_LIMITS == {2: 24, 4: 18}
    assert DELTA == F(1, 360)
    assert PSTAR == F(17056214739963978319, 39389806391670000000)
    assert PCUT == F(62748517, 170859375)
    slope = F(8, 15) + PSTAR / 20 - F(11, 2160)
    gap = 3 * A - slope
    denominator = 23029644204953782200000000
    slope_numerator = 527270430083104357300673
    assert slope == F(433202224859366478319, 787796127833400000000)
    assert gap == F(slope_numerator, denominator) > 0
    starts = {2: 52, 4: 38}
    base_constants = {2: F(157, 648), 4: -F(9, 20)}
    intercepts = {
        2: 26685016390184260942999872,
        4: 19160728074490095703499904,
    }
    expected_minima = {
        2: (F(2849768189324830276709057, 64930802411189135925000000), 25, 14),
        4: (F(8459993768299642983118147, 4460074427692715819400000000), 30, 14),
    }
    expected_tail = {
        2: F(68591848018020426444817, 7676548068317927400000000),
        4: F(348277838584765516624997, 23029644204953782200000000),
    }
    total = 0
    for k in (2, 4):
        assert tail_root_constant(k) == base_constants[k]
        constant = base_constants[k] + F(ESSENTIAL_LIMITS[k], 20) * PCUT
        assert denominator * (constant - 3 * (k // 2) * M) == intercepts[k]
        n0 = starts[k]
        # Positive slope and this base case prove every N >= n0-1.
        assert slope_numerator * (n0 - 1) > intercepts[k]
        tail_margin = target3(n0, k) - slope * (n0 - 1) - constant
        assert tail_margin == expected_tail[k] > 0
        rows = []
        for n in range(23, n0):
            actual = tuple(laminar_count(n, k, K) for K in (8, 10, 12))
            supplied = (n - 15, n - 15 + int(k == 4),
                        n - 15 + (1 if k == 4 else 2))
            assert actual == supplied, (n, k, actual, supplied)
            upper, B = profile_bound(n, k)
            margin = target3(n, k) - upper
            assert margin > 0, (n, k, B, margin)
            rows.append((margin, n, B))
        assert min(rows) == expected_minima[k]
        total += len(rows)
        print('root degree', k, 'essential cut limit', ESSENTIAL_LIMITS[k],
              'finite profiles', len(rows), 'minimum margin/order/cutoff', min(rows),
              'tail starts', n0, 'first tail margin', tail_margin)
    assert total == 44
    print('PASS: 44 new finite profiles and both universal tails; limits24 and18')


if __name__ == '__main__':
    main()
