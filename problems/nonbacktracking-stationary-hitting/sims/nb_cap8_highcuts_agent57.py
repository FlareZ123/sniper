"""Exact arithmetic for the Agent57 high-cut degree-eight cap theorem.

All comparisons are rational. This is a scalar certificate after the analytic
electrical/UST reductions in analytic_caps.md, not a graph enumerator.
"""
from fractions import Fraction as F
from functools import lru_cache

TAU = F(2, 9)
P = F(8, 9) ** 7
A = F(1674427, 8769900)
M = -F(4172173, 26309700)


def target3(n, k):
    return 3 * (n - 1) * A + 3 * (k // 2) * M


def electrical_bound(n, k, beta=F(1, 5), cut_correction=F(0)):
    N = n - 1
    m = 4 * N + k // 2
    U = F(m - 1, m + 48)
    forest_base = (beta + (F(1, 4) - beta) * P) * N + cut_correction
    if k == 2:
        lo, hi = F(5, 9), F(m + 47, m + 96)
        assert lo <= hi <= 1
        return max(
            (TAU + U) * (N - 2 * w) - TAU * U * (m - 2)
            + 2 * w * w + forest_base + 2 * (1 - beta) * (1 - w)
            for w in (lo, hi)
        )
    return general_root_bound(n, k, beta, cut_correction)


def general_root_bound(n, k, beta, cut_correction=F(0)):
    N = n - 1
    m = 4 * N + k // 2
    U = F(m - 1, m + 48)
    V = F(m - 1, m - 1 + (k - 1) ** 2)
    ell = F(k + 6, 8 * k - 1)
    lo, hi = k * ell, min(k * V, N - TAU * (m - k))
    assert TAU <= U <= 1 and ell <= V <= 1 and lo <= hi
    assert 0 <= F(2, k) - beta
    return max(
        (TAU + U) * (N - mu) - TAU * U * (m - k)
        + (ell + V) * mu - ell * V * k
        + (beta + (F(1, 4) - beta) * P) * N
        + (F(2, k) - beta) * ((k - mu) / (k - 1)) ** (k - 1)
        + cut_correction
        for mu in (lo, hi)
    )


def check_all_order_highcut10():
    slope = F(8, 15) + P / 20
    gap = 3 * A - slope
    assert slope == F(13278872, 23914845)
    assert gap == F(245107130243, 13982053277700) > 0
    # At most one of the two crossing root-neighbor pair cuts can be a tree
    # fundamental cut. Its extra score over the 1/5 baseline is 1/20.
    constants = {2: F(131, 540), 4: -F(4, 9), 6: -F(2, 3)}
    starts = {2: 42, 4: 30, 6: 45}
    assert constants[2] == F(10, 27) - F(8, 45) + F(1, 20)
    assert constants[2] > -F(2, 9) + F(1, 20)
    for k in (4, 6):
        ell = F(k + 6, 8 * k - 1)
        other = k * (F(1, 9) - F(11, 9) * ell + ell * ell)
        other += (F(2, k) - F(1, 5)) * F(7 * k, 8 * k - 1) ** (k - 1)
        expected = {4: F(22736, 446865), 6: F(247350236, 3440175105)}[k]
        assert constants[k] - other == expected > 0
    finite = []
    for k in (2, 4, 6):
        n0 = starts[k]
        tail_margin = target3(n0, k) - slope * (n0 - 1) - constants[k]
        assert tail_margin > 0
        # Every subsequent order increases this margin by the positive gap.
        rows = []
        for n in range(19, n0):
            if k == 6 and n <= 21:
                bound = electrical_bound(n, k, F(1, 6), F(n - 15, 30))
            else:
                bound = electrical_bound(n, k, cut_correction=F(1, 20) if k == 2 else F(0))
            margin = target3(n, k) - bound
            assert margin > 0, (n, k, margin)
            rows.append((margin, n))
        finite.extend(rows)
        print("highcut10", k, "finite profiles", len(rows),
              "minimum margin/order", min(rows), "tail starts", n0,
              "tail first margin", tail_margin)
    assert len(finite) == 60


def cut_lower(k, s, root):
    return s * (9 - s) - (8 - k) * root + 2 * root * max(0, s - 1 - k)


def laminar_count(n, k, K):
    """Relaxation of centroid-away selected subtrees; exact integer DP."""
    allowed = [(s, r) for s in range(2, n // 2 + 1) for r in (0, 1)
               if cut_lower(k, s, r) <= K and cut_lower(k, n - s, 1 - r) <= K]
    scored = []

    @lru_cache(None)
    def forest(s, r):
        return max([0] + [v + forest(s - size, r - root)
                          for v, size, root in scored
                          if size <= s and root <= r and size - root <= s - r])

    for s, r in allowed:
        # Removing the subtree's top vertex leaves s-1 resources. Every
        # eligible child has strictly smaller size. Newly added items cannot
        # fit any previously cached argument, whose size is smaller than s.
        choices = [0]
        if s - r:
            choices.append(forest(s - 1, r))
        if r:
            choices.append(forest(s - 1, r - 1))
        scored.append((1 + max(choices), s, r))
    return max(forest(n - 1, 0), forest(n - 1, 1))


def check_order19_highcut8():
    expected_counts = {2: (4, 4, 6), 4: (4, 5, 5), 6: (4, 4, 6)}
    expected_margins = {
        2: F(53398014298499, 438622189859700),
        4: F(120869576594, 906244193925),
        6: F(52812187562009, 1874112993036900),
    }
    for k in (2, 4, 6):
        q8, q10, q12 = tuple(laminar_count(19, k, K) for K in (8, 10, 12))
        assert (q8, q10, q12) == expected_counts[k]
        correction = F(q8, 20) + F(q10, 30) + F(q12, 42)
        # General-root formula matches the three frozen A97-type profiles.
        bound = general_root_bound(19, k, F(1, 7), correction)
        margin = target3(19, k) - bound
        assert margin == expected_margins[k] > 0
        print("order19 highcut8", k, "cut counts", (q8, q10, q12), "margin", margin)


if __name__ == "__main__":
    check_all_order_highcut10()
    check_order19_highcut8()
    print("PASS: all-order highcut10 and order19 highcut8 genuine degree-eight caps")
