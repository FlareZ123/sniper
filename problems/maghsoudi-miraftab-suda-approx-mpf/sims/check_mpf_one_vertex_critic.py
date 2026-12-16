"""Literal integer-matrix check of the no-single-vertex-padding reduction.

The analytic argument rules out overlapping attachment supports (two
diagonal errors) and disjoint supports with |U|*|W|>2 (two or more old
commutator pairs). This diagnostic checks every remaining nonempty pair
for selected A76 parameters; the empty-side case is proved analytically.
No numerical optimizer, Boolean product, or floating arithmetic is used.
"""

from itertools import combinations
import json


def factors(h, ell):
    r = 2 * ell
    n = 2 * r * h
    B = [[0] * n for _ in range(n)]
    C = [[0] * n for _ in range(n)]

    def at(i, s, t):
        return (2 * i + s) * r + t

    for i in range(h):
        for s in range(2):
            for a in range(r):
                for b in range(r):
                    if a != b and (a ^ 1) != b:
                        B[at(i, s, a)][at(i, s, b)] = 1
        B[at(i, 0, 0)][at(i, 1, 0)] = 1
        B[at(i, 1, 0)][at(i, 0, 0)] = 1
    for a in range(r):
        C[at(0, 1, a)][at(0, 1, a ^ 1)] = 1
    for i in range(h):
        for j in range(h):
            if i == j:
                continue
            for s in range(2):
                for t in range(2):
                    for a in range(r):
                        C[at(i, s, a)][at(j, t, a)] = 1
    return B, C


def product(B, C):
    n = len(B)
    return [[sum(B[i][k] * C[k][j] for k in range(n))
             for j in range(n)] for i in range(n)]


def target_distance(P):
    """Minimum ordered Hamming distance to a symmetric loopless 0/1 matrix."""
    n = len(P)
    ans = sum(P[i][i] != 0 for i in range(n))
    for i in range(n):
        for j in range(i):
            ans += min((P[i][j] != a) + (P[j][i] != a) for a in (0, 1))
    return ans


def extension_distance(B, C, BC, U, W):
    n = len(B)
    u = [int(i in U) for i in range(n)]
    v = [int(i in W) for i in range(n)]
    P = [[BC[i][j] + u[i] * v[j] for j in range(n)] for i in range(n)]
    for i in range(n):
        P[i].append(sum(B[i][j] * v[j] for j in range(n)))
    P.append([sum(u[j] * C[j][i] for j in range(n)) for i in range(n)]
             + [sum(u[i] * v[i] for i in range(n))])
    return target_distance(P)


def check(h, ell):
    B, C = factors(h, ell)
    n = len(B)
    BC = product(B, C)
    assert target_distance(BC) == 1
    assert extension_distance(B, C, BC, (), ()) == 1
    examined = 0
    minimum = n * n
    for u_size, v_size in ((1, 1), (1, 2), (2, 1)):
        for U in combinations(range(n), u_size):
            outside = [i for i in range(n) if i not in U]
            for W in combinations(outside, v_size):
                d = extension_distance(B, C, BC, U, W)
                examined += 1
                minimum = min(minimum, d)
                assert d >= 2, (h, ell, U, W, d)
    return dict(h=h, ell=ell, n=n, nonempty_cases=examined,
                minimum_distance_in_checked_cases=minimum)


def check_deletions(h, ell):
    B, C = factors(h, ell)
    n = len(B)
    r = 2 * ell
    x, y, witness = 0, r + 1, r
    distances = []
    for w in range(n):
        keep = [i for i in range(n) if i != w]
        restricted_B = [[B[i][j] for j in keep] for i in keep]
        restricted_C = [[C[i][j] for j in keep] for i in keep]
        d = target_distance(product(restricted_B, restricted_C))
        q = sum(B[w]) * sum(C[w])
        expected = q if w in (x, y) else q - 1 if w == witness else q + 1
        assert d == expected, (h, ell, w, d, expected)
        distances.append(d)
    minimum = 4 * (h - 1) * (ell - 1) + 1
    assert min(distances) == minimum
    assert distances.count(minimum) == (2 * h - 1) * (2 * ell - 1)
    return dict(h=h, ell=ell, n=n, deleted_vertices=n, minimum_distance=minimum,
                minimizing_vertices=distances.count(minimum))


if __name__ == "__main__":
    rows = [check(h, ell) for h, ell in ((2, 2), (2, 3), (3, 2))]
    deletions = [check_deletions(h, ell)
                 for h, ell in ((2, 2), (2, 3), (3, 2), (3, 3), (4, 2))]
    print(json.dumps({"status": "PASS", "cases": rows,
                      "total_nonempty_cases": sum(r["nonempty_cases"] for r in rows),
                      "deletions": deletions,
                      "total_deleted_vertices": sum(r["deleted_vertices"] for r in deletions)},
                     indent=2))
