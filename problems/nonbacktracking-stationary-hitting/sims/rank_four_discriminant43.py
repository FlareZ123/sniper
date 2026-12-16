#!/usr/bin/env python3
"""Exhaustively check the binary-form isotropy criterion over F_23.

This is a finite arithmetic cross-check for the discriminant argument in
../im-results/q1-cone-cubic-rank-four-discriminant-agent43.md.  The proof
itself is the standard quadratic-discriminant argument; this script checks
every nondegenerate symmetric 2x2 matrix over F_23.
"""

Q = 23
SQUARES = {x * x % Q for x in range(Q)}


def main() -> None:
    checked = 0
    for a in range(Q):
        for b in range(Q):
            for c in range(Q):
                det = (a * c - b * b) % Q
                if det == 0:
                    continue
                isotropic = any(
                    (a * x * x + 2 * b * x * y + c * y * y) % Q == 0
                    for x in range(Q)
                    for y in range(Q)
                    if x or y
                )
                predicted = (-det) % Q in SQUARES
                assert isotropic == predicted, (a, b, c, det, isotropic, predicted)
                checked += 1

    minus_one_over_eight = (-pow(8, -1, Q)) % Q
    assert minus_one_over_eight == 20
    assert minus_one_over_eight not in SQUARES
    print(f"PASS: {checked} nondegenerate symmetric binary forms over F_{Q}")
    print(f"nonzero squares: {sorted(SQUARES - {0})}")
    print(f"-1/8 = {minus_one_over_eight} is nonsquare")


if __name__ == "__main__":
    main()
