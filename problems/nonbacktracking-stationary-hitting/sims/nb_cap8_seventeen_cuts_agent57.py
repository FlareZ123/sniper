"""Exact scalar certificate for caps with at most seventeen essential 8-cuts.

Standalone Python 3 standard library. See cut8_extension.md for the graph,
electrical, true-twin, transfer-current, and infinite-tail reductions.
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
ESSENTIAL_LIMIT = 17


def target3(n, k):
    return 3 * (n - 1) * A + 3 * (k // 2) * M


def solve(matrix, rhs):
    a = [[F(x) for x in row] + [F(y)] for row, y in zip(matrix, rhs)]
    n = len(a)
    for i in range(n):
        pivot = next(j for j in range(i, n) if a[j][i])
        a[i], a[pivot] = a[pivot], a[i]
        z = a[i][i]
        a[i] = [x / z for x in a[i]]
        for j in range(n):
            if j != i:
                z = a[j][i]
                a[j] = [x - z * y for x, y in zip(a[j], a[i])]
    return [row[-1] for row in a]


def nontrue_network(e):
    # Ground v; other vertices u,z,z',W have indices0,1,2,3.
    L = [[0] * 4 for _ in range(4)]
    edges = [(0, -1, 1), (0, 1, 1), (-1, 2, 1), (0, 3, 6),
             (-1, 3, 6), (1, 3, 7 - e), (2, 3, 7 - e), (1, 2, e)]
    for u, v, w in edges:
        if u >= 0:
            L[u][u] += w
        if v >= 0:
            L[v][v] += w
        if u >= 0 and v >= 0:
            L[u][v] -= w
            L[v][u] -= w
    return solve(L, [1, 0, 0, 0])[0]


def cut_edge_floor(d, e):
    return F(175 - 14 * (d + e) - (d - e) ** 2,
             504 - 8 * (d * d + e * e) + 2 * d * e)


def partitions(total, cap):
    if total == 0:
        yield ()
    else:
        for first in range(min(total, cap), 0, -1):
            for rest in partitions(total - first, first):
                yield (first,) + rest


def check_local_scalars():
    assert DELTA == F(1, 360)
    assert nontrue_network(0) == F(16, 71) > NONTRUE
    assert nontrue_network(1) == NONTRUE
    for d in range(1, 5):
        for e in range(1, 5):
            L = [[8, -(8 - d), -(d - 1)],
                 [-(8 - d), 16 - 2 * d, -(9 - d - e)],
                 [-(d - 1), -(9 - d - e), 16 - 2 * e]]
            w = solve(L, [1, 0, 0])[0]
            assert w == cut_edge_floor(d, e)
            assert w >= F(13, 54) + F(6 - d - e, 100)
    assert 8 * cut_edge_floor(4, 2) == F(29, 15)
    assert F(2627, 1350) - F(29, 15) == F(17, 1350) > 0
    # Necessary support-size conditions alone certify the degree-square bound;
    # actual graphicality is not assumed for these relaxed degree pairs.
    parts = list(partitions(8, 4))
    for left in parts:
        for right in parts:
            if max(left) > len(right) or max(right) > len(left):
                continue
            square_sum = sum(x * x for x in left + right)
            if square_sum == 48:
                assert {left, right} == {(4, 4), (2, 2, 2, 2)}
            else:
                assert square_sum <= 46
    assert ((8 - F(29, 15)) / 7) ** 7 == PCUT
    assert ((8 - 4 * TAU - 4 * NONTRUE) / 7) ** 7 == PSTAR
    for k in (2, 4, 6):
        assert F(k + 6, 8 * k - 1) >= NONTRUE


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
    expected8 = min(F(laminar_count(n, k, 8)), automatic + ESSENTIAL_LIMIT * PCUT)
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
    assert ESSENTIAL_LIMIT == 17
    check_local_scalars()
    slope = F(8, 15) + PSTAR / 20 - F(11, 2160)
    gap = 3 * A - slope
    assert slope == F(433202224859366478319, 787796127833400000000)
    assert gap == F(527270430083104357300673, 23029644204953782200000000) > 0
    starts = {2: 46, 4: 37, 6: 48}
    base_constants = {2: F(157, 648), 4: -F(9, 20), 6: -F(109, 162)}
    expected_minima = {
        2: (F(1213326259315230340012787, 9723627553202708040000000), 22, 14),
        4: (F(90358647572734327755256003, 4460074427692715819400000000), 30, 14),
        6: (F(24488962252973393684716439, 4449839030268291916200000000), 22, 14),
    }
    expected_tail = {
        2: F(260585526646814679301, 2558849356105975800000000),
        4: F(6774778435301644094657, 639712339026493950000000),
        6: F(43941769943247286743011, 4605928840990756440000000),
    }
    total = 0
    for k in (2, 4, 6):
        assert tail_root_constant(k) == base_constants[k]
        constant = base_constants[k] + F(17, 20) * PCUT
        n0 = starts[k]
        tail_margin = target3(n0, k) - slope * (n0 - 1) - constant
        assert tail_margin == expected_tail[k] > 0
        rows = []
        for n in range(19, n0):
            upper, B = profile_bound(n, k)
            margin = target3(n, k) - upper
            assert margin > 0, (n, k, B, margin)
            rows.append((margin, n, B))
        assert min(rows) == expected_minima[k]
        total += len(rows)
        print("root degree", k, "finite profiles", len(rows),
              "minimum margin/order/cutoff", min(rows),
              "tail starts", n0, "first tail margin", tail_margin)
    assert total == 74
    print("PASS: local scalars, 74 finite profiles, and all-order tails; at most 17 essential 8-cuts")


if __name__ == "__main__":
    main()
