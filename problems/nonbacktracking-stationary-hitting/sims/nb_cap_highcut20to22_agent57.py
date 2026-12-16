"""Exact degree-eight highcut8 certificate at orders 20, 21 and 22.

Run with Python 3; only standard-library modules are imported. Graph-to-scalar
reductions and completeness of the six exceptional templates are proved in
cap_highcut20to22_agent57.md. This is not a full graph formalization.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, combinations_with_replacement

TAU = F(2, 9)
NONTRUE_FLOOR = F(9, 40)
LEAF_OLD = F(8, 9) ** 7
LEAF_NEW = F(559, 630) ** 7
A = F(1674427, 8769900)
M = -F(4172173, 26309700)


def target3(n, k):
    return 3 * (n - 1) * A + 3 * (k // 2) * M


def cut_lower(k, s, root):
    return s * (9 - s) - (8 - k) * root + 2 * root * max(0, s - 1 - k)


def laminar_count(n, k, K):
    """Complete centroid-away packing relaxation; no graph enumeration.

    A selected subtree uses one top vertex plus a forest of strictly smaller
    selected subtrees. Root flags are resources and cannot be duplicated.
    """
    allowed = [(s, r) for s in range(2, n // 2 + 1) for r in (0, 1)
               if cut_lower(k, s, r) <= K
               and cut_lower(k, n - s, 1 - r) <= K]
    scored = []

    @lru_cache(None)
    def forest(s, r):
        return max([0] + [v + forest(s - size, r - root)
                          for v, size, root in scored
                          if size <= s and root <= r and size - root <= s - r])

    for s, r in allowed:
        choices = [0]
        if s - r:
            choices.append(forest(s - 1, r))
        if r:
            choices.append(forest(s - 1, r - 1))
        scored.append((1 + max(choices), s, r))
    return max(forest(n - 1, 0), forest(n - 1, 1))


def scalar_bound(n, k, correction, improved_leaf=False, improved_chord=False):
    N = n - 1
    m = 4 * N + k // 2
    U = F(m - 1, m + 48)
    V = F(m - 1, m - 1 + (k - 1) ** 2)
    ell = F(k + 6, 8 * k - 1)
    lo, hi = k * ell, min(k * V, N - TAU * (m - k))
    assert TAU <= U <= 1 and ell <= V <= 1 and lo <= hi
    beta = F(1, 7)
    p = LEAF_NEW if improved_leaf else LEAF_OLD
    tmax = 10 * (N // 5) + (N % 5) * (N % 5 - 1) // 2
    endpoint_bounds = []
    for mu in (lo, hi):
        value = ((TAU + U) * (N - mu) - TAU * U * (m - k)
                 + (ell + V) * mu - ell * V * k
                 + (beta + (F(1, 4) - beta) * p) * N
                 + (F(2, k) - beta) * ((k - mu) / (k - 1)) ** (k - 1)
                 + correction)
        if improved_chord:
            reserve = (NONTRUE_FLOOR - TAU) * (
                (m - k) * U - N + mu - tmax * (U - TAU))
            assert reserve > 0
            value -= reserve
        endpoint_bounds.append(value)
    return max(endpoint_bounds)


def inverse(matrix):
    n = len(matrix)
    augmented = [[F(x) for x in row] + [F(i == j) for j in range(n)]
                 for i, row in enumerate(matrix)]
    for i in range(n):
        pivot = next(j for j in range(i, n) if augmented[j][i])
        augmented[i], augmented[pivot] = augmented[pivot], augmented[i]
        scale = augmented[i][i]
        augmented[i] = [x / scale for x in augmented[i]]
        for j in range(n):
            if j != i:
                scale = augmented[j][i]
                augmented[j] = [x - scale * y
                                for x, y in zip(augmented[j], augmented[i])]
    assert all(augmented[i][j] == (i == j) for i in range(n) for j in range(n))
    result = [row[n:] for row in augmented]
    assert all(sum(matrix[i][h] * result[h][j] for h in range(n)) == (i == j)
               for i in range(n) for j in range(n))
    return result


def exceptional_graph(profile):
    """Root 21; K8 shores 0..7 and 8..15; central K6 at 16..21."""
    assert tuple(sorted(profile)) == profile
    assert len(profile) == 5 and all(0 <= a <= 3 for a in profile)
    assert sum(profile) == 8
    edges = list(combinations(range(8), 2))
    edges += list(combinations(range(8, 16), 2))
    edges += list(combinations(range(16, 22), 2))
    next_a, next_b = 0, 8
    for i, a in enumerate(profile):
        for _ in range(a):
            edges.append((next_a, 16 + i))
            next_a += 1
        for _ in range(3 - a):
            edges.append((next_b, 16 + i))
            next_b += 1
    edges.append((15, 21))
    assert next_a == 8 and next_b == 15
    assert len(edges) == len(set(edges)) == 87
    degrees = [0] * 22
    for u, v in edges:
        degrees[u] += 1
        degrees[v] += 1
    assert degrees == [8] * 21 + [6]
    return sorted(edges)


def exact_j0(edges):
    n = 22
    grounded = [[0] * (n - 1) for _ in range(n - 1)]
    for u, v in edges:
        if u != n - 1:
            grounded[u][u] += 1
        if v != n - 1:
            grounded[v][v] += 1
        if u != n - 1 and v != n - 1:
            grounded[u][v] -= 1
            grounded[v][u] -= 1
    P = [row + [F(0)] for row in inverse(grounded)] + [[F(0)] * n]
    return sum((P[u][u] - P[v][u]) ** 2 + (P[v][v] - P[u][v]) ** 2
               for u, v in edges)


def main():
    assert NONTRUE_FLOOR - TAU == F(1, 360)
    assert tuple(F(2) / (9 - F(1, 8 + e)) for e in (0, 1)) == (
        F(16, 71), NONTRUE_FLOOR)
    assert F(16, 71) > NONTRUE_FLOOR > TAU
    assert 4 * TAU + 4 * NONTRUE_FLOOR == F(161, 90)
    assert ((8 - F(161, 90)) / 7) ** 7 == LEAF_NEW < LEAF_OLD
    raw_counts = {
        20: {2: (5, 5, 7), 4: (5, 6, 6), 6: (5, 5, 7)},
        21: {2: (6, 6, 8), 4: (6, 7, 7), 6: (6, 6, 8)},
        22: {2: (7, 7, 9), 4: (7, 8, 8), 6: (7, 7, 9)},
    }
    expected_margins = {
        (20, 2): F(75686704238029, 815619774532500),
        (20, 4): F(56366971504679, 701433006097950),
        (20, 6): F(181276347047509858, 4935519160639790625),
        (21, 2): F(1704377202447578362928939, 23106409685636961474000000),
        (21, 4): F(19937025695535908680673, 537358364782254918000000),
        (21, 6): F(14246104316325107855289797, 2702375216489959982622000000),
        (22, 2): F(843786893044715838412787, 9723627553202708040000000),
        (22, 4): F(46854957048641685971319277, 1611563324475543558840000000),
        (22, 6): F(7520029469779518762352747, 889967806053658383240000000),
    }
    for n in (20, 21, 22):
        for k in (2, 4, 6):
            raw = tuple(laminar_count(n, k, K) for K in (8, 10, 12))
            assert raw == raw_counts[n][k]
            q8, q10, q12 = raw
            if k == 6:
                # Structural theorem; at n22 this excludes the six templates
                # checked separately below. It is not inferred by this DP.
                q8 -= 1
            correction = F(q8, 20) + F(q10, 30) + F(q12, 42)
            bound = scalar_bound(n, k, correction,
                                 improved_leaf=n >= 21, improved_chord=n == 22)
            margin = target3(n, k) - bound
            assert margin == expected_margins[n, k] > 0
            print("highcut8", n, k, "counts", (q8, q10, q12),
                  "threefold margin", margin)
    expected_j0 = [F(570058421, 193635468), F(8746170013, 2981464200),
                   F(19725817223, 6745993956), F(14847221, 5092308),
                   F(306851681, 105241032), F(24593537027, 8457009444)]
    profiles = [p for p in combinations_with_replacement(range(4), 5)
                if sum(p) == 8]
    assert len(profiles) == 6
    for profile, expected in zip(profiles, expected_j0):
        value = exact_j0(exceptional_graph(profile))
        assert value == expected
        margin = target3(22, 6) / 3 - value
        assert margin > 0
        print("exceptional profile", profile, "J0", value, "margin", margin)
    print("PASS: highcut8 genuine degree-eight caps at orders 20, 21 and 22")


if __name__ == "__main__":
    main()
