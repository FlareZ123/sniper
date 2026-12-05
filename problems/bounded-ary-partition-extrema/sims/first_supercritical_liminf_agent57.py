#!/usr/bin/env python3
"""Exact finite checks for the first-supercritical bounded-ell-ary theorem.

The proof is analytic and appears in
im-results/first-supercritical-liminf-agent57.md.  This program checks:
  * the coefficient recurrence for small radices and all first-band residues;
  * the low-digit transfer-matrix compression and its exact characteristic
    polynomial (integer arithmetic only);
  * the witness identity b(ell^m+r) = P(ell^(m-1));
  * the finite upper-envelope inequalities.

No finite computation is used as a substitute for the all-radix proof.
"""
from itertools import permutations


def poly_mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def poly_add(a, b, scale=1):
    out = [0] * max(len(a), len(b))
    for i, x in enumerate(a):
        out[i] += x
    for i, y in enumerate(b):
        out[i] += scale * y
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


def compressed_zero_matrix(ell, r):
    """Restriction of T_0 to its image's group-constant subspace."""
    if r <= ell - 2:
        return [
            [1, ell - r, r, 0],
            [0, ell - r, r, 0],
            [0, ell - r, r, 1],
            [0, ell - r - 1, r, 1],
        ]
    return [
        [1, 1, ell - 1, 0, 0],
        [0, 1, ell - 1, 0, 0],
        [0, 1, ell - 1, 1, 0],
        [0, 0, ell - 1, 1, 0],
        [0, 0, ell - 1, 1, 1],
    ]


def expected_compressed_charpoly(ell, r):
    out = [1]
    multiplicity_one = 3 if r == ell - 1 else 2
    for _ in range(multiplicity_one):
        out = poly_mul(out, [-1, 1])  # x - 1
    return poly_mul(out, [-r, -ell, 1])  # x^2 - ell*x - r


def zero_transition_matrix(ell, r):
    """T_0 on v_m=(b(m),...,b(m-ell-2))."""
    dim = ell + 3
    matrix = [[0] * dim for _ in range(dim)]
    for i in range(dim):
        q, d = divmod(-i, ell)
        for j in range(ell):
            matrix[i][j - q] += 1
        if d < r:
            matrix[i][ell - q] += 1
    return matrix


def group_labels(ell, r):
    if r <= ell - 2:
        return [0] + [1] * (ell - r) + [2] * r + [3, 3]
    return [0, 1] + [2] * (ell - 1) + [3, 4]


def coefficients(ell, r, limit):
    """b(n) for k=ell^2+r-1, using exact prefix sums."""
    k = ell * ell + r - 1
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


def window_sums(prefix, ell, n):
    p_lo = max(0, n - ell + 1)
    r_lo = max(0, n - ell)
    p = prefix[n] - (prefix[p_lo - 1] if p_lo else 0)
    r = prefix[n] - (prefix[r_lo - 1] if r_lo else 0)
    return p, r


def check_case(ell, r, digits=6):
    # The compressed characteristic-polynomial identity is exact.
    matrix = compressed_zero_matrix(ell, r)
    assert charpoly_coefficients(matrix) == expected_compressed_charpoly(ell, r)

    # Check that T_0 really has the stated row groups and compressed action.
    full = zero_transition_matrix(ell, r)
    labels = group_labels(ell, r)
    for i in range(ell + 3):
        for j in range(i):
            if labels[i] == labels[j]:
                assert full[i] == full[j]
    group_values = list(range(2, 2 + max(labels) + 1))
    vector = [group_values[g] for g in labels]
    image = [sum(full[i][j] * vector[j] for j in range(ell + 3))
             for i in range(ell + 3)]
    image_groups = [None] * (max(labels) + 1)
    for i, g in enumerate(labels):
        if image_groups[g] is None:
            image_groups[g] = image[i]
        else:
            assert image_groups[g] == image[i]
    compressed_image = [
        sum(matrix[i][j] * group_values[j]
            for j in range(len(group_values)))
        for i in range(len(group_values))
    ]
    assert image_groups == compressed_image

    limit = ell ** digits - 1
    b, prefix = coefficients(ell, r, limit)

    # Exact transfer identity v_(ell*t)=T_0 v_t.
    for t in range(1, min(100, limit // ell) + 1):
        state = [b[t - i] if t - i >= 0 else 0 for i in range(ell + 3)]
        predicted = [sum(full[i][j] * state[j] for j in range(ell + 3))
                     for i in range(ell + 3)]
        actual = [b[ell * t - i] if ell * t - i >= 0 else 0
                  for i in range(ell + 3)]
        assert predicted == actual

    # Exact coefficient recurrence: high residues are precisely 0,...,r-1.
    for n in range(1, limit + 1):
        m, digit = divmod(n, ell)
        p, q = window_sums(prefix, ell, m)
        assert b[n] == (q if digit < r else p)

    # Exact sparse witness: the residue r is low.
    for m in range(1, digits):
        n = ell ** m + r
        if n <= limit:
            p, _ = window_sums(prefix, ell, ell ** (m - 1))
            assert b[n] == p

    # Finite check of the upper envelope matrix.
    maxima = []
    for m in range(1, digits + 1):
        end = ell ** m
        pmax = max(window_sums(prefix, ell, n)[0] for n in range(end))
        qmax = max(window_sums(prefix, ell, n)[1] for n in range(end))
        maxima.append((pmax, qmax))
    A = [[ell - r, r], [ell - r, r + 1]]
    for m in range(1, len(maxima)):
        p0, q0 = maxima[m - 1]
        assert maxima[m][0] <= A[0][0] * p0 + A[0][1] * q0
        assert maxima[m][1] <= A[1][0] * p0 + A[1][1] * q0


def main():
    cases = 0
    for ell in range(2, 9):
        for r in range(1, ell):
            check_case(ell, r)
            cases += 1
    print(f"PASS: {cases} (ell,r) cases; exact recurrence, matrix compression, "
          "witness identities and upper envelopes.")


if __name__ == "__main__":
    main()
