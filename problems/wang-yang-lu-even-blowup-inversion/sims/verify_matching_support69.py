#!/usr/bin/env python3
"""Exhaustive small-order check of the pair-sum matching rank obstruction.

For symmetric B over F_2, if e_i+e_j and e_i+e_k both lie in im(B),
the script constructs the three-coordinate diagonal correction and the
corresponding deletion set, then verifies that deletion cost plus perturbed
rank is at most rank(B)-1. This is finite corroboration of the general
bilinear-form argument, not a proof for arbitrary order.
"""
from itertools import combinations


def rank(rows):
    a = list(rows)
    n = len(a)
    r = 0
    for c in range(n):
        p = next((i for i in range(r, n) if (a[i] >> c) & 1), None)
        if p is None:
            continue
        a[r], a[p] = a[p], a[r]
        for i in range(n):
            if i != r and ((a[i] >> c) & 1):
                a[i] ^= a[r]
        r += 1
    return r


def symmetric_matrix(n, bits):
    rows = [0] * n
    t = 0
    for i in range(n):
        for j in range(i, n):
            if (bits >> t) & 1:
                rows[i] |= 1 << j
                rows[j] |= 1 << i
            t += 1
    return rows


def image(rows):
    n = len(rows)
    out = {0}
    for x in range(1 << n):
        y = 0
        for i in range(n):
            if (x >> i) & 1:
                y ^= rows[i]
        out.add(y)
    return out


def inverse_pairing(rows, w, z):
    """Return x.z for any solution Bx=w; well-defined for z in im(B)."""
    n = len(rows)
    for x in range(1 << n):
        y = 0
        for i in range(n):
            if (x >> i) & 1:
                y ^= rows[i]
        if y == w:
            return (x & z).bit_count() & 1
    raise AssertionError("requested vector is not in im(B)")


def verify_witness(rows, i, j, k):
    n = len(rows)
    r = rank(rows)
    image_b = image(rows)
    w1 = (1 << i) | (1 << j)
    w2 = (1 << i) | (1 << k)
    if w1 not in image_b or w2 not in image_b:
        return False

    # Gram entries of the inverse form on W=<w1,w2>.
    a = inverse_pairing(rows, w1, w1)
    b = inverse_pairing(rows, w2, w2)
    c = inverse_pairing(rows, w1, w2)

    # Diagonal coefficients on i,j,k: (c, a+c, b+c).
    diagonal = (c << i) | ((a ^ c) << j) | ((b ^ c) << k)
    triple = (1 << i) | (1 << j) | (1 << k)
    deleted = triple & ~diagonal
    kept = [v for v in range(n) if not ((deleted >> v) & 1)]
    position = {v: t for t, v in enumerate(kept)}

    perturbed = []
    for v in kept:
        row = 0
        for w in kept:
            bit = (rows[v] >> w) & 1
            if v == w and ((diagonal >> v) & 1):
                bit ^= 1
            row |= bit << position[w]
        perturbed.append(row)

    cost = deleted.bit_count() + rank(perturbed)
    assert cost <= r - 1, {
        "order": n,
        "rows": rows,
        "triple": (i, j, k),
        "rank": r,
        "cost": cost,
        "inverse_gram": (a, b, c),
        "diagonal": diagonal,
    }
    return True


def main():
    matrices = 0
    witnesses = 0
    for n in range(3, 6):
        for bits in range(1 << (n * (n + 1) // 2)):
            rows = symmetric_matrix(n, bits)
            matrices += 1
            for i, j, k in combinations(range(n), 3):
                witnesses += int(verify_witness(rows, i, j, k))
    print(
        f"PASS: {matrices} symmetric matrices of orders 3..5; "
        f"{witnesses} overlapping pair-sum witnesses; "
        "every witness lowers deletion cost by at least one"
    )


if __name__ == "__main__":
    main()
