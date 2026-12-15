#!/usr/bin/env python3
"""Caution: modular reduction can lower rational rank; native F_p proofs are different."""

from fractions import Fraction


def rank_q(matrix):
    a = [[Fraction(x) for x in row] for row in matrix]
    if not a:
        return 0
    m, n = len(a), len(a[0])
    r = 0
    for c in range(n):
        pivot = next((i for i in range(r, m) if a[i][c]), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        q = a[r][c]
        a[r] = [x / q for x in a[r]]
        for i in range(m):
            if i != r and a[i][c]:
                q = a[i][c]
                a[i] = [x - q * y for x, y in zip(a[i], a[r])]
        r += 1
        if r == m:
            break
    return r


def rank_mod(matrix, p):
    a = [[int(x) % p for x in row] for row in matrix]
    if not a:
        return 0
    m, n = len(a), len(a[0])
    r = 0
    for c in range(n):
        pivot = next((i for i in range(r, m) if a[i][c] % p), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        inv = pow(a[r][c], -1, p)
        a[r] = [(x * inv) % p for x in a[r]]
        for i in range(m):
            if i != r:
                q = a[i][c]
                a[i] = [(x - q * y) % p for x, y in zip(a[i], a[r])]
        r += 1
        if r == m:
            break
    return r


def main():
    p = 1009
    examples = [
        ([[p]], 1, 0),
        ([[p, 0], [0, 1]], 2, 1),
        ([[1, p], [0, p]], 2, 1),
    ]
    for matrix, expected_q, expected_mod in examples:
        rq = rank_q(matrix)
        rp = rank_mod(matrix, p)
        assert rq == expected_q, (matrix, rq, expected_q)
        assert rp == expected_mod, (matrix, rp, expected_mod)
        assert rp < rq, (matrix, rp, rq)
    print("PASS: reduction mod 1009 lowers rational rank in all three exact examples.")
    print("Scope: this warns against using a reduced rational matrix as an upper bound.")
    print("It does not challenge a proof formulated natively over F_1009 and its extensions.")


if __name__ == "__main__":
    main()
