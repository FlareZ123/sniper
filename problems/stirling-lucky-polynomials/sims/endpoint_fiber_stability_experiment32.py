#!/usr/bin/env python3
"""Historical falsification tests for the disproved all-length conjecture.

The default r=3 test is expected to raise AssertionError on a genuine
counterexample already at parent order 1. See three_step_kernel32.py
for the corrected theorem and exact successful witness reproduction.

For r=3, every bivariate Rayleigh difference is a quadratic in the remaining
real variable, so nonnegativity on R is checked exactly. For r=4, Rayleigh
differences are sampled on a finite grid only; this is not a proof of
real-stability. The script deliberately labels these evidence levels.
"""
from collections import defaultdict


def transitions(state):
    m = len(state)
    q = 2 * m + 1
    h = state[0] if state else q
    for gap in range(q):
        target = tuple(sorted(
            [p + 2 * (p > gap) for p in state] + [gap + 1, gap + 2]
        )[1:])
        yield target, (not state or gap < h)


def states_by_order(max_order):
    levels = [{()}]
    for _ in range(max_order):
        levels.append({
            target for state in levels[-1]
            for target, _ in transitions(state)
        })
    return levels


def endpoint_fibers(source, length):
    dp = {(source, 0): 1}
    for _ in range(length):
        nxt = defaultdict(int)
        for (state, mask), count in dp.items():
            for target, lucky in transitions(state):
                nxt[(target, (mask << 1) | int(lucky))] += count
        dp = nxt
    size = 1 << length
    fibers = defaultdict(lambda: [0] * size)
    for (endpoint, mask), count in dp.items():
        fibers[endpoint][mask] = count
    return fibers


def quadratic_nonnegative_on_R(a, b, c):
    if a < 0 or c < 0:
        return False
    if a == 0 or c == 0:
        return b == 0
    return b * b <= 4 * a * c


def rayleigh_coefficients_r3(counts, i, j):
    k = 3 - i - j
    a = counts[0]
    b = counts[1 << i]
    c = counts[1 << j]
    d = counts[1 << k]
    e = counts[(1 << i) | (1 << j)]
    f = counts[(1 << i) | (1 << k)]
    g = counts[(1 << j) | (1 << k)]
    h = counts[7]
    # Delta_ij(z) = (b+f*z)(c+g*z) - (a+d*z)(e+h*z).
    return (
        b * c - a * e,
        b * g + c * f - a * h - d * e,
        f * g - d * h,
    )


def rayleigh_value_r4(counts, i, j, z, w):
    rem = [k for k in range(4) if k not in (i, j)]

    def coefficient(bi, bj, other_mask):
        mask = (bi << i) | (bj << j)
        for bit, position in enumerate(rem):
            if other_mask & (1 << bit):
                mask |= 1 << position
        return counts[mask]

    def value(bi, bj):
        return (
            coefficient(bi, bj, 0)
            + coefficient(bi, bj, 1) * z
            + coefficient(bi, bj, 2) * w
            + coefficient(bi, bj, 3) * z * w
        )

    f00 = value(0, 0)
    f10 = value(1, 0)
    f01 = value(0, 1)
    f11 = value(1, 1)
    return f10 * f01 - f00 * f11


def check_r3(levels, max_parent_order=6):
    checked = 0
    for order in range(1, max_parent_order + 1):
        for source in levels[order]:
            for endpoint, counts in endpoint_fibers(source, 3).items():
                for i, j in ((0, 1), (0, 2), (1, 2)):
                    a, b, c = rayleigh_coefficients_r3(counts, i, j)
                    if not quadratic_nonnegative_on_R(a, b, c):
                        raise AssertionError(
                            ("r=3 nonstable fiber", order, source, endpoint,
                             (i, j), (a, b, c), counts)
                        )
                checked += 1
        print(f"r=3 parent_order={order} exact_stable_fibers={checked}", flush=True)
    return checked


def check_r4(levels, max_parent_order=5):
    grid = (-3, -1, 0, 1, 3)
    checked = 0
    for order in range(1, max_parent_order + 1):
        for source in levels[order]:
            for endpoint, counts in endpoint_fibers(source, 4).items():
                for i in range(4):
                    for j in range(i + 1, 4):
                        for z in grid:
                            for w in grid:
                                delta = rayleigh_value_r4(counts, i, j, z, w)
                                if delta < 0:
                                    raise AssertionError(
                                        ("r=4 sampled Rayleigh witness", order,
                                         source, endpoint, (i, j), z, w,
                                         delta, counts)
                                    )
                checked += 1
        print(
            f"r=4 parent_order={order} fibers_without_grid_witness={checked} "
            f"grid={grid}",
            flush=True,
        )
    return checked


def check_r5_pairwise_covariance(levels, max_parent_order=4):
    checked = 0
    for order in range(1, max_parent_order + 1):
        for source in levels[order]:
            for endpoint, counts in endpoint_fibers(source, 5).items():
                total = sum(counts)
                marginals = [
                    sum(counts[mask] for mask in range(32) if mask & (1 << i))
                    for i in range(5)
                ]
                for i in range(5):
                    for j in range(i + 1, 5):
                        joint = sum(
                            counts[mask] for mask in range(32)
                            if mask & (1 << i) and mask & (1 << j)
                        )
                        if joint * total > marginals[i] * marginals[j]:
                            raise AssertionError(
                                ("r=5 positive conditional covariance", order,
                                 source, endpoint, (i, j),
                                 joint * total - marginals[i] * marginals[j],
                                 counts)
                            )
                checked += 1
        print(
            f"r=5 parent_order={order} pairwise_nonpositive_covariance_fibers={checked}",
            flush=True,
        )
    return checked


if __name__ == "__main__":
    levels = states_by_order(6)
    exact = check_r3(levels, 6)
    sampled = check_r4(levels, 5)
    pairwise = check_r5_pairwise_covariance(levels, 4)
    print(
        f"completed: r3_exact={exact}; r4_sampled={sampled}; "
        f"r5_pairwise={pairwise}; r4/r5 results are exploratory, not stability proofs",
        flush=True,
    )
