#!/usr/bin/env python3
"""Independent exact audit of a locally admissible p=17 triple profile.

This checker uses only the literal support and a fixed 14-row certificate.
It does not run or depend on the simulated-annealing search that discovered X.
"""
from itertools import combinations

P = 17
X = [
    (3, 11), (11, 11), (2, 5), (6, 1), (7, 7), (9, 13), (2, 7),
    (16, 3), (6, 9), (4, 5), (16, 1), (14, 5), (15, 13), (12, 1),
    (0, 9), (9, 3), (7, 9), (15, 3), (3, 5), (8, 7), (4, 11),
]
assert len(X) == 21 and len(set(X)) == 21
assert all(0 <= x < P and 0 <= y < P and (x, y) != (0, 0) for x, y in X)

# Each row is (weight in F_17, six distinct support indices).
CARRY_CERTIFICATE = [
    (1,  (0, 2, 3, 4, 10, 14)),
    (15, (0, 2, 3, 5, 10, 17)),
    (15, (0, 2, 3, 10, 18, 20)),
    (7,  (0, 2, 3, 11, 14, 15)),
    (12, (0, 2, 4, 7, 11, 15)),
    (2,  (0, 2, 5, 10, 13, 15)),
    (1,  (0, 2, 6, 15, 17, 18)),
    (5,  (0, 2, 7, 10, 11, 14)),
    (4,  (0, 2, 9, 10, 14, 15)),
    (2,  (0, 2, 10, 11, 13, 20)),
    (4,  (0, 2, 10, 11, 15, 16)),
    (13, (0, 3, 6, 9, 13, 16)),
    (3,  (0, 4, 6, 10, 11, 15)),
    (1,  (0, 4, 11, 15, 17, 18)),
]

def directions():
    for d in range(P):
        yield d, lambda x, y, d=d: (x - d * y) % P
    yield P, lambda x, y: y

profile_rows = []
for direction, projection in directions():
    bins = [sum(projection(*point) == t for point in X) for t in range(P)]
    gains = []
    for t, count in enumerate(bins):
        for _ in range(3):
            value = count if t == 0 else count - 1
            while value > 0:
                gains.append(value)
                value -= 2
    energy = sum(
        (count + (t == 0)) * (count + (t == 0) - 1) // 2
        for t, count in enumerate(bins)
    )
    profile_rows.append((direction, max(bins), bins[0],
                         sum(sorted(gains, reverse=True)[:6]), energy))
profile_maxima = tuple(max(row[j] for row in profile_rows) for j in range(1, 5))
assert profile_maxima == (4, 2, 15, 22)
assert profile_maxima[0] <= 4 and profile_maxima[1] <= 3
assert profile_maxima[2] <= 16 and profile_maxima[3] <= 23

def restricted_sumset(size):
    return {
        (sum(X[i][0] for i in ids) % P, sum(X[i][1] for i in ids) % P)
        for ids in combinations(range(len(X)), size)
    }
S5 = restricted_sumset(5)
S6 = restricted_sumset(6)
assert len(S5) == 288 and (0, 0) not in S5
assert len(S6) == 289 and (0, 0) in S6

patterns = []
witness_count = [0] * len(X)
for ids in combinations(range(len(X)), 6):
    sx = sum(X[i][0] for i in ids)
    sy = sum(X[i][1] for i in ids)
    if sx % P == 0 and sy % P == 0:
        row = tuple(int(i in ids) for i in range(len(X)))
        rhs_x = (-sx // P) % P
        rhs_y = (-sy // P) % P
        patterns.append((row, rhs_x, rhs_y, ids, sx, sy))
        for i in ids:
            witness_count[i] += 1
assert len(patterns) == 174
assert min(witness_count) == 24 and max(witness_count) == 93

pattern_by_ids = {row[3]: row for row in patterns}
coefficients = [0] * len(X)
exact_coefficients = [0] * len(X)
rhs_x = rhs_y = 0
exact_rhs_x = exact_rhs_y = 0
for weight, ids in CARRY_CERTIFICATE:
    assert len(ids) == 6 and len(set(ids)) == 6
    row = pattern_by_ids[ids]
    for i, coefficient in enumerate(row[0]):
        coefficients[i] = (coefficients[i] + weight * coefficient) % P
        exact_coefficients[i] += weight * coefficient
    rhs_x = (rhs_x + weight * row[1]) % P
    rhs_y = (rhs_y + weight * row[2]) % P
    exact_rhs_x += weight * row[1]
    exact_rhs_y += weight * row[2]
assert coefficients == [0] * len(X)
assert exact_coefficients == [85, 0, 68, 51, 17, 17, 17, 17, 0, 17, 51, 34, 0, 17, 17, 34, 17, 17, 17, 0, 17]
assert (exact_rhs_x, exact_rhs_y) == (1231, 1275)
assert all(value % P == 0 for value in exact_coefficients)
assert (rhs_x, rhs_y) == (7, 0) == (exact_rhs_x % P, exact_rhs_y % P)

def rank_mod_p(matrix, ncols):
    a = [[value % P for value in row] for row in matrix]
    pivot = 0
    for col in range(ncols):
        chosen = next((r for r in range(pivot, len(a)) if a[r][col]), None)
        if chosen is None:
            continue
        a[pivot], a[chosen] = a[chosen], a[pivot]
        inverse = pow(a[pivot][col], -1, P)
        a[pivot] = [(v * inverse) % P for v in a[pivot]]
        for r in range(len(a)):
            if r != pivot and a[r][col]:
                q = a[r][col]
                a[r] = [(u - q * v) % P for u, v in zip(a[r], a[pivot])]
        pivot += 1
    return pivot
A = [row[0] for row in patterns]
rank_A = rank_mod_p(A, 21)
rank_Ax = rank_mod_p([list(row[0]) + [row[1]] for row in patterns], 22)
rank_Ay = rank_mod_p([list(row[0]) + [row[2]] for row in patterns], 22)
assert (rank_A, rank_Ax, rank_Ay) == (19, 20, 19)

base = set(X)
stabilizer = []
for a in range(P):
    for b in range(P):
        for c in range(P):
            for d in range(P):
                if (a * d - b * c) % P == 0:
                    continue
                image = {((a*x + b*y) % P, (c*x + d*y) % P) for x, y in X}
                if image == base:
                    stabilizer.append((a, b, c, d))
assert stabilizer == [(1, 0, 0, 1)]
GL2_ORDER = (P * P - 1) * (P * P - P)
assert GL2_ORDER == 78336

print({
    "support_types": len(X),
    "profile_maxima_line_origin_top6_energy": profile_maxima,
    "restricted_sumset_sizes_5_6": (len(S5), len(S6)),
    "six_distinct_type_zero_sum_patterns": len(patterns),
    "rigidity_witness_count_min_max": (min(witness_count), max(witness_count)),
    "carry_matrix_ranks_A_Ax_Ay": (rank_A, rank_Ax, rank_Ay),
    "sparse_certificate_rows": len(CARRY_CERTIFICATE),
    "sparse_certificate_residual_x_y": (rhs_x, rhs_y),
    "GL2_17_stabilizer_order": len(stabilizer),
    "GL2_17_orbit_size": GL2_ORDER,
})
