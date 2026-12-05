#!/usr/bin/env python3
"""Exact finite checks for the supercritical lower-exponent wedge.

The uniform proof is in im-results/first-supercritical-liminf-agent57.md.
This checker uses integer arithmetic only and verifies, for finite radices:
  * the coefficient recurrence for every admissible (ell,d,r);
  * the T_0 state transition and its group-constant compression;
  * the exact characteristic-polynomial identities of the compressed matrix;
  * the sparse witness b(ell^m+r) = P_q(ell^(m-1));
  * the finite upper-envelope inequalities.

Finite checks are diagnostics, not a substitute for the all-parameter proof.
"""
from itertools import permutations


def poly_mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def poly_add(a, b):
    out = [0] * max(len(a), len(b))
    for i, x in enumerate(a):
        out[i] += x
    for i, y in enumerate(b):
        out[i] += y
    while len(out) > 1 and out[-1] == 0:
        out.pop()
    return out


def permutation_sign(p):
    inversions = sum(p[i] > p[j]
                     for i in range(len(p)) for j in range(i + 1, len(p)))
    return -1 if inversions & 1 else 1


def charpoly_coefficients(matrix):
    """Coefficients, low degree first, of det(x I - matrix)."""
    n = len(matrix)
    total = [0]
    for perm in permutations(range(n)):
        term = [permutation_sign(perm)]
        for i, j in enumerate(perm):
            factor = [-matrix[i][j], 1] if i == j else [-matrix[i][j]]
            term = poly_mul(term, factor)
        total = poly_add(total, term)
    return total


def compressed_zero_matrix(ell, d, r):
    """Restriction of T_0 to its image's group-constant subspace."""
    if r <= ell - d - 2:
        return [
            [1, ell - r, r, d],
            [0, ell - r, r, d],
            [0, ell - r, r, d + 1],
            [0, ell - r - 1, r, d + 1],
        ]
    return [
        [1, ell - r, r, d, 0],
        [0, ell - r, r, d, 0],
        [0, ell - r, r, d + 1, 0],
        [0, ell - r - 1, r, d + 1, 0],
        [0, ell - r - 1, r, d + 1, 1],
    ]


def expected_compressed_charpoly(ell, d, r):
    q = ell + d
    out = [1]
    multiplicity_one = 3 if r == ell - d - 1 else 2
    for _ in range(multiplicity_one):
        out = poly_mul(out, [-1, 1])  # x - 1
    return poly_mul(out, [-r, -q, 1])  # x^2 - q*x - r


def zero_transition_matrix(ell, q, r):
    """T_0 on v_m=(b(m),...,b(m-q-2))."""
    dim = q + 3
    matrix = [[0] * dim for _ in range(dim)]
    for i in range(dim):
        quotient, digit = divmod(-i, ell)
        for j in range(q):
            matrix[i][j - quotient] += 1
        if digit < r:
            matrix[i][q - quotient] += 1
    return matrix


def group_labels(ell, d, r):
    if r <= ell - d - 2:
        return ([0] + [1] * (ell - r) + [2] * r
                + [3] * (d + 2))
    return ([0] + [1] * (ell - r) + [2] * r
            + [3] * (d + 1) + [4])


def coefficients(ell, q, r, limit):
    """b(n) for k=q*ell+r-1, using exact prefix sums."""
    k = q * ell + r - 1
    b = [0] * (limit + 1)
    prefix = [0] * (limit + 1)
    b[0] = prefix[0] = 1
    for n in range(1, limit + 1):
        m, digit = divmod(n, ell)
        tmax = (k - digit) // ell
        lo = max(0, m - tmax)
        b[n] = prefix[m] - (prefix[lo - 1] if lo else 0)
        prefix[n] = prefix[n - 1] + b[n]
    return b, prefix


def window_sums(prefix, q, n):
    p_lo = max(0, n - q + 1)
    r_lo = max(0, n - q)
    p = prefix[n] - (prefix[p_lo - 1] if p_lo else 0)
    r = prefix[n] - (prefix[r_lo - 1] if r_lo else 0)
    return p, r


def check_case(ell, d, r, digits=6):
    q = ell + d
    compressed = compressed_zero_matrix(ell, d, r)
    assert charpoly_coefficients(compressed) == \
        expected_compressed_charpoly(ell, d, r)

    full = zero_transition_matrix(ell, q, r)
    labels = group_labels(ell, d, r)
    for i in range(q + 3):
        for j in range(i):
            if labels[i] == labels[j]:
                assert full[i] == full[j]

    group_values = list(range(2, 2 + max(labels) + 1))
    vector = [group_values[g] for g in labels]
    image = [sum(full[i][j] * vector[j] for j in range(q + 3))
             for i in range(q + 3)]
    image_groups = [None] * (max(labels) + 1)
    for i, g in enumerate(labels):
        if image_groups[g] is None:
            image_groups[g] = image[i]
        else:
            assert image_groups[g] == image[i]
    compressed_image = [
        sum(compressed[i][j] * group_values[j]
            for j in range(len(group_values)))
        for i in range(len(group_values))
    ]
    assert image_groups == compressed_image

    limit = ell ** digits - 1
    b, prefix = coefficients(ell, q, r, limit)

    # Exact transfer identity v_(ell*t)=T_0 v_t.
    for t in range(1, min(100, limit // ell) + 1):
        state = [b[t - i] if t - i >= 0 else 0 for i in range(q + 3)]
        predicted = [sum(full[i][j] * state[j] for j in range(q + 3))
                     for i in range(q + 3)]
        actual = [b[ell * t - i] if ell * t - i >= 0 else 0
                  for i in range(q + 3)]
        assert predicted == actual

    # Exact coefficient recurrence.
    for n in range(1, limit + 1):
        m, digit = divmod(n, ell)
        p, high = window_sums(prefix, q, m)
        assert b[n] == (high if digit < r else p)

    # Exact sparse witness: residue r is low.
    for m in range(1, digits):
        n = ell ** m + r
        if n <= limit:
            p, _ = window_sums(prefix, q, ell ** (m - 1))
            assert b[n] == p

    # Finite check of the upper-envelope matrix.
    maxima = []
    for m in range(1, digits + 1):
        end = ell ** m
        pmax = max(window_sums(prefix, q, n)[0] for n in range(end))
        rmax = max(window_sums(prefix, q, n)[1] for n in range(end))
        maxima.append((pmax, rmax))
    A = [[ell - r, r + d], [ell - r, r + d + 1]]
    for m in range(1, len(maxima)):
        p0, r0 = maxima[m - 1]
        assert maxima[m][0] <= A[0][0] * p0 + A[0][1] * r0
        assert maxima[m][1] <= A[1][0] * p0 + A[1][1] * r0


def main():
    cases = 0
    for ell in range(2, 9):
        for d in range(ell - 1):
            for r in range(1, ell - d):
                check_case(ell, d, r)
                cases += 1
    print(f"PASS: {cases} admissible (ell,d,r) cases; exact recurrence, "
          "matrix compression, witness identities and upper envelopes.")


if __name__ == "__main__":
    main()
