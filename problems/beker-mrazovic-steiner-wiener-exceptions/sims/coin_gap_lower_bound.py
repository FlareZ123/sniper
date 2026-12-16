#!/usr/bin/env python3
"""Finite coin-semigroup certificates for the k=4 Steiner-Wiener lower bound.

For an n-vertex tree,
    SW_4(T) = G_n + sum_e F_n(a_e),
where G_n=(n-1) C(n-1,3),
F_n(a)=C(n-1,4)-C(a,4)-C(n-a,4), and 1 <= a_e <= n-1.

Every attainable increment is therefore in the additive semigroup generated
by the positive F_n(a). The unbounded-coin DP below computes this larger
semigroup exactly up to the exclusive-order window's upper endpoint. Any
omitted increment is impossible for a tree. Allowing unlimited multiplicity
only enlarges the candidate set, so every reported gap is rigorous.
"""
from math import comb


def C(n: int, k: int) -> int:
    return comb(n, k) if 0 <= k <= n else 0


def G(n: int) -> int:
    return (n - 1) * C(n - 1, 3)


def H(n: int) -> int:
    return 3 * C(n + 1, 5)


def F(n: int, a: int) -> int:
    return C(n - 1, 4) - C(a, 4) - C(n - a, 4)


def exclusive_window(n: int) -> tuple[int, int]:
    """Integers for which order n is the only possible tree order."""
    return max(G(n), H(n - 1) + 1), min(H(n), G(n + 1) - 1)


def coin_gaps(n: int) -> tuple[list[int], list[int], tuple[int, int]]:
    lo, hi = exclusive_window(n)
    cap = hi - G(n)
    weights = sorted({F(n, a) for a in range(1, n) if F(n, a) > 0})
    assert all(F(n, a) >= 0 for a in range(1, n))
    reachable = bytearray(cap + 1)
    reachable[0] = 1
    for s in range(1, cap + 1):
        reachable[s] = any(s >= w and reachable[s - w] for w in weights)
    missing = [N for N in range(lo, hi + 1) if not reachable[N - G(n)]]
    return weights, missing, (lo, hi)


# Consecutive-order gaps contain no tree index of any order.
global_gaps = [(H(n) + 1, G(n + 1) - 1) for n in range(4, 9)]
gap_sizes = [max(0, hi - lo + 1) for lo, hi in global_gaps]
assert global_gaps == [(4, 15), (19, 49), (64, 119), (169, 244), (379, 447)]
assert gap_sizes == [12, 31, 56, 76, 69]

rows = {}
for n in range(6, 13):
    weights, missing, window = coin_gaps(n)
    rows[n] = (weights, missing, window)

expected_windows = {
    6: (50, 63),
    7: (120, 168),
    8: (245, 378),
    9: (448, 755),
    10: (757, 1199),
    11: (1387, 1814),
    12: (2377, 2639),
}
expected_counts = {6: 6, 7: 36, 8: 101, 9: 233, 10: 355, 11: 377, 12: 217}
for n, (_, missing, window) in rows.items():
    assert window == expected_windows[n]
    assert len(missing) == expected_counts[n]

# The selected exclusive-order windows are pairwise disjoint and avoid the
# global gaps, so all counted missing values are distinct.
windows = [rows[n][2] for n in range(6, 13)]
assert all(windows[i][1] < windows[i + 1][0] for i in range(len(windows) - 1))
assert all(hi < lo2 or hi2 < lo for lo, hi in windows for lo2, hi2 in global_gaps)

coin_missing_total = sum(len(rows[n][1]) for n in rows)
small_missing = 2  # 1 and 2 are below G_4 = H_4 = 3.
missing_lower_bound = small_missing + sum(gap_sizes) + coin_missing_total
assert coin_missing_total == 1325
assert missing_lower_bound == 1571
assert 2639 in rows[12][1]

print("n | exclusive window | positive F_n weights | semigroup gaps")
for n, (weights, missing, window) in rows.items():
    print(f"{n} | {window[0]}..{window[1]} | {weights} | {len(missing)}")
print(f"global gaps: {global_gaps} -> {sum(gap_sizes)}")
print(f"small positive misses: {small_missing}")
print(f"coin-semigroup gaps: {coin_missing_total}")
print(f"certified lower bound e(4) >= {missing_lower_bound}")
print("2639 is a missing value; hence N0(4) >= 2639")
