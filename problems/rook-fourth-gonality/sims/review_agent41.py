#!/usr/bin/env python3
"""Independent finite check of Agent 8's rank-four transfer witnesses.

For each m, enumerate every degree-four demand on at most four distinct
K_n-layers (one nonzero demand vector per occupied layer). For n >= 4,
check the exact complete-base transfer criterion using only the Type-A
class of P = (m-1,1,...,1) and at most one singleton/whole-layer transfer.
For K_3 square K_3, check the actual fired divisors (selected coordinates
need not receive four chips from the K_3 factor alone).

This is a finite falsification/corroboration tool, not a proof for all m.
"""
from itertools import combinations_with_replacement
from functools import lru_cache


def patterns(m, layers):
    """All multisets of four chips on m*layers cells, every layer occupied."""
    for chips in combinations_with_replacement(range(m * layers), 4):
        demand = [[0] * m for _ in range(layers)]
        for cell in chips:
            demand[cell // m][cell % m] += 1
        if all(any(row) for row in demand):
            yield tuple(tuple(row) for row in demand)


def type_a_class(m):
    """P0, P_v (all v), and A_x, with x=0."""
    excess = [0] * m
    excess[0] = m - 2
    p0 = [1 + e for e in excess]
    reps = [tuple(p0)]
    for v in range(m):
        p = excess.copy()
        p[v] += m
        reps.append(tuple(p))
    ax = [2] * m
    ax[0] = 0
    reps.append(tuple(ax))
    return reps


def verify_type_a_equivalences(m, reps):
    """Check P_v and A_x are exactly P0-Lf for explicit firing vectors."""
    p0 = reps[0]

    def laplacian(f):
        total = sum(f)
        return tuple(m * f[v] - total for v in range(m))

    for v in range(m):
        f = tuple(int(w != v) for w in range(m))
        got = tuple(p0[w] - laplacian(f)[w] for w in range(m))
        assert got == reps[1 + v], ("P_v firing mismatch", m, v, got, reps[1 + v])
    f = tuple(int(v == 0) for v in range(m))
    got = tuple(p0[w] - laplacian(f)[w] for w in range(m))
    assert got == reps[-1], ("A_x firing mismatch", m, got, reps[-1])


def transfer_sets(m):
    return [()] + [(v,) for v in range(m)] + [tuple(range(m))]


def tc_witness(P, demand):
    """Return a no-transfer or one-transfer TC witness, if one exists."""
    m, layers = len(P), len(demand)
    if all(P[v] >= demand[j][v] for j in range(layers) for v in range(m)):
        return ("none",)
    for target_layer in range(layers):
        for S in transfer_sets(m)[1:]:
            T = [int(v in S) for v in range(m)]
            if any(T[v] > P[v] for v in range(m)):
                continue
            size = len(S)
            Sset = set(S)
            good = True
            for j in range(layers):
                for v in range(m):
                    if j == target_layer and v in Sset:
                        continue
                    removed = T[v] + (size if j == target_layer else 0)
                    if P[v] - removed < demand[j][v]:
                        good = False
                        break
                if not good:
                    break
            if good:
                return ("transfer", target_layer, S)
    return None


def fired_divisor(P, demand, target_layer, S, n):
    """Compute D'_j = n 1_S + P-T + L_Km 1_S in target layer."""
    m, layers = len(P), len(demand)
    T = [int(v in S) for v in range(m)]
    out = []
    for j in range(layers):
        Sj = set(S) if j == target_layer else set()
        size = len(Sj)
        row = []
        for v in range(m):
            if v in Sj:
                lap = m - size
                val = n + P[v] - T[v] + lap
            else:
                lap = -size
                val = P[v] - T[v] + lap
            row.append(val)
        out.append(tuple(row))
    return tuple(out)


def k3_square_witness(reps, demand):
    """Check exact degree-four coverage for K_3 x K_3 (n=m=3)."""
    m, n, layers = 3, 3, len(demand)
    for ri, P in enumerate(reps):
        if all(P[v] >= demand[j][v] for j in range(layers) for v in range(m)):
            return (ri, "none")
        for target_layer in range(layers):
            for S in transfer_sets(m)[1:]:
                if any(int(v in S) > P[v] for v in range(m)):
                    continue
                result = fired_divisor(P, demand, target_layer, S, n)
                if all(result[j][v] >= demand[j][v]
                       for j in range(layers) for v in range(m)):
                    return (ri, "transfer", target_layer, S)
    return None


def check_type_a(m):
    reps = type_a_class(m)
    verify_type_a_equivalences(m, reps)
    count = 0
    for layers in range(1, 5):
        for demand in patterns(m, layers):
            count += 1
            if not any(tc_witness(P, demand) is not None for P in reps):
                raise AssertionError(("TC counterexample", m, demand))
    return count


def check_k3_square():
    reps = type_a_class(3)
    count = 0
    for layers in range(1, 4):
        for demand in patterns(3, layers):
            count += 1
            if k3_square_witness(reps, demand) is None:
                raise AssertionError(("K3xK3 counterexample", demand))
    p0 = reps[0]
    for v in range(3):
        result = fired_divisor(
            p0, (tuple(4 if w == v else 0 for w in range(3)),), 0, (v,), 3)
        assert result[0][v] >= 5
    return count


def max_row_positive_part(n, m, b, T):
    """Exact DP maximum of F(T) over all sorted integer rows satisfying (1)."""
    coefficient = n + m - 1
    upper = (2 * n * b + coefficient * (n - 1)) // (2 * n)
    lower = b - (n - 1) * upper

    @lru_cache(None)
    def dp(i, previous, suffix_sum):
        if i == 0:
            return 0 if suffix_sum == b else -10**9
        s = n - i + 1
        best = -10**9
        for value in range(lower, previous + 1):
            new_sum = suffix_sum + value
            if 2 * n * new_sum > 2 * s * b + coefficient * s * (n - s):
                continue
            remaining = b - new_sum
            if i == 1:
                if remaining != 0:
                    continue
            elif remaining < (i - 1) * lower or remaining > (i - 1) * value:
                continue
            sub = dp(i - 1, value, new_sum)
            if sub > -10**8:
                best = max(best, sub + max(0, value - (i - 1) + T))
        return best

    return dp(n, upper, 0)


def check_single_row_bounds(nmax=12):
    checked = 0
    max_f1 = max_f2 = 0
    for n in range(3, nmax + 1):
        for m in range(3, n + 1):
            c = n - m + 1
            for b in range(n):
                f1 = max_row_positive_part(n, m, b, 1)
                f2 = max_row_positive_part(n, m, b, 2)
                bound1 = 1 + int(b == n - 1)
                bound2 = (3 + int(b >= n - 2) + int(b == n - 1)
                          if c >= 2 else (5 if b == n - 1 else 4))
                assert f1 <= bound1, ("F(1) bound", n, m, b, f1, bound1)
                assert f2 <= bound2, ("F(2) bound", n, m, b, f2, bound2)
                checked += 1
                max_f1, max_f2 = max(max_f1, f1), max(max_f2, f2)
    row = (-3, -2, -2, -2, -2, -2, -2, -2, -2, 9, 9, 10)
    n = m = 12
    b = sum(row)
    assert b == 9
    assert all(row[i] <= row[i + 1] for i in range(n - 1))
    assert all(2 * n * sum(row[n-s:]) <= 2*s*b + (n+m-1)*s*(n-s)
               for s in range(1, n + 1))
    assert sum(max(0, row[i] - i + 2) for i in range(n)) == 4
    return checked, max_f1, max_f2


def check_cyclic_majorization(nmax=10):
    """Exhaust all stable sorted rows and verify the prefix majorization."""
    counts = {}
    for n in range(3, nmax + 1):
        count = 0
        for row in combinations_with_replacement(range(n + 1), n):
            degree = sum(row)
            u = [row[i] - i for i in range(n)]
            u_sorted = sorted(u, reverse=True)
            q, b = divmod(degree, n)
            for k in range(1, n + 1):
                balanced_prefix = k * q + max(0, k - (n - b))
                assert sum(u_sorted[:k]) <= balanced_prefix - k * (k - 1) // 2, (
                    "cyclic majorization", n, row, k)
            count += 1
        counts[n] = count
    return counts


def main():
    counts = {}
    for m in range(3, 11):
        counts[f"Type-A TC, m={m}"] = check_type_a(m)
    counts["K3xK3 exact fired divisors"] = check_k3_square()
    row_count, max_f1, max_f2 = check_single_row_bounds()
    majorization_counts = check_cyclic_majorization()
    print("PASS: all enumerated degree-four demand patterns have witnesses")
    for key, value in counts.items():
        print(f"{key}: {value} patterns")
    print(f"Single-row tail-bound DP: {row_count} (n,m,b) cases; max F(1)={max_f1}, max F(2)={max_f2}")
    print("Cyclic majorization stable-row counts:", majorization_counts)
    print("Witness restriction: no transfer, or one singleton/whole-layer transfer;")
    print("base representatives: P0, all P_v, A_x (all chip-firing equivalent)")


if __name__ == "__main__":
    main()
