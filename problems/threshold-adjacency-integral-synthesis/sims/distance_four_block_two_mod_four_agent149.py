#!/usr/bin/env python3
"""Exact regression for Agent 149's four-block distance 2-adic obstruction.

This checks the quotient characteristic-polynomial formula by an independent
24-permutation determinant expansion, then checks the coefficient congruences
used in the all-integer Vieta obstruction.  It is a regression, not the proof
of the universal theorem (the accompanying Lean file checks the Vieta core).
"""
from itertools import permutations, product


def add(p, q):
    out = [0] * max(len(p), len(q))
    for i, x in enumerate(p):
        out[i] += x
    for i, x in enumerate(q):
        out[i] += x
    return out


def mul(p, q):
    out = [0] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i + j] += x * y
    return out


def sign_of_permutation(p):
    inversions = sum(p[i] > p[j] for i in range(4) for j in range(i + 1, 4))
    return -1 if inversions % 2 else 1


def determinant_polynomial(a, b, c, d):
    m = [
        [2 * a - 1, b, 2 * c, d],
        [a, b, 2 * c, d],
        [2 * a, 2 * b, 2 * c - 1, d],
        [a, b, c, d],
    ]
    total = [0]
    for p in permutations(range(4)):
        term = [sign_of_permutation(p)]
        for i in range(4):
            entry = [-m[i][p[i]], 1] if i == p[i] else [-m[i][p[i]]]
            term = mul(term, entry)
        total = add(total, term)
    return total


def closed_coefficients(a, b, c, d):
    return [
        b * c * d * (1 - a),
        2 * a * b * c + a * b + a * d + b * c * d
        - 2 * b * c - b + c * d - d,
        1 + a * b + a * d + c * d
        - 2 * a - 2 * b - 2 * c - 2 * d - 2 * b * c,
        2 - 2 * a - b - 2 * c - d,
        1,
    ]


def main():
    determinant_checks = 0
    for a, b, c, d in product(range(1, 9), repeat=4):
        got = determinant_polynomial(a, b, c, d)
        expected = closed_coefficients(a, b, c, d)
        if got != expected:
            raise AssertionError((a, b, c, d, got, expected))
        determinant_checks += 1

    congruence_checks = 0
    for a_half in range(-3, 5):
        for b_half, c_half, d_half in product((-5, -3, -1, 1, 3, 5), repeat=3):
            e2 = (
                1 + 4 * a_half * b_half + 4 * a_half * d_half
                + 4 * c_half * d_half - 4 * a_half - 4 * b_half
                - 4 * c_half - 4 * d_half - 8 * b_half * c_half
            )
            e3neg = (
                16 * a_half * b_half * c_half + 4 * a_half * b_half
                + 4 * a_half * d_half + 8 * b_half * c_half * d_half
                - 8 * b_half * c_half - 2 * b_half
                + 4 * c_half * d_half - 2 * d_half
            )
            e4 = 8 * b_half * c_half * d_half * (1 - 2 * a_half)
            assert e2 % 4 == 1
            assert e3neg % 4 == 0
            assert e4 % 8 == 0 and (e4 // 8) % 2 == 1
            congruence_checks += 1

    parity_checks = 0
    for u, v in product(range(-8, 9), repeat=2):
        if (u + v) % 2 == 0:
            assert (u * v) % 4 != 2
        parity_checks += 1


    # Exhaustive residue-class check modulo 16.  Any integer root tuple must
    # reduce to two even and two odd roots modulo 16.  Exactly the classes
    # B,C,D odd are incompatible with every such root tuple.
    modulus = 16

    def quotient_coefficients_mod16(A, B, C, D):
        a, b, c, d = 2 * A, 2 * B, 2 * C, 2 * D
        return (
            (2 - 2*a - b - 2*c - d) % modulus,
            (1 + a*b + a*d + c*d - 2*a - 2*b - 2*c - 2*d - 2*b*c) % modulus,
            (2*a*b*c + a*b + a*d + b*c*d - 2*b*c - b + c*d - d) % modulus,
            (b*c*d*(1-a)) % modulus,
        )

    def vieta_coefficients_mod16(roots):
        e1 = sum(roots)
        e2 = sum(roots[i] * roots[j] for i in range(4) for j in range(i+1, 4))
        e3 = sum(roots[i] * roots[j] * roots[k]
                 for i in range(4) for j in range(i+1, 4) for k in range(j+1, 4))
        e4 = roots[0] * roots[1] * roots[2] * roots[3]
        return (-e1 % modulus, e2 % modulus, -e3 % modulus, e4 % modulus)

    root_vectors = {
        vieta_coefficients_mod16((u, v, s, t))
        for u, v in product(range(0, 16, 2), repeat=2)
        for s, t in product(range(1, 16, 2), repeat=2)
    }
    excluded = []
    residue_classes = 0
    for A, B, C, D in product(range(8), repeat=4):
        residue_classes += 1
        if quotient_coefficients_mod16(A, B, C, D) not in root_vectors:
            excluded.append((A, B, C, D))
    assert residue_classes == 4096
    assert len(excluded) == 512
    assert all(B % 2 == C % 2 == D % 2 == 1 for _, B, C, D in excluded)
    assert len({A for A, _, _, _ in excluded}) == 8
    assert len({(B, C, D) for _, B, C, D in excluded}) == 64

    print(
        "PASS: determinant coefficients",
        determinant_checks,
        "| Vieta congruences",
        congruence_checks,
        "| same-parity product cases",
        parity_checks,
        "| mod-16 parameter classes",
        residue_classes,
        "| mod-16 excluded classes",
        len(excluded),
    )


if __name__ == "__main__":
    main()
