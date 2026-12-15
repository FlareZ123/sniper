#!/usr/bin/env python3
"""Exact regression for the MAX four-run Pell family."""
from four_run_quartic_agent149 import coeffs, direct_matrix, determinant_coeffs, integer_roots


def symmetric(roots):
    t = sum(roots)
    u = sum(roots[i] * roots[j] for i in range(4) for j in range(i + 1, 4))
    v = sum(
        roots[i] * roots[j] * roots[k]
        for i in range(4)
        for j in range(i + 1, 4)
        for k in range(j + 1, 4)
    )
    w = roots[0] * roots[1] * roots[2] * roots[3]
    return t, u, v, w


def pell_pairs(count):
    y, s = 3, 1
    for _ in range(count):
        yield y, s
        y, s = 3 * y + 8 * s, y + 3 * s


def main():
    cases = 0
    previous_s = 0
    for y, s in pell_pairs(8):
        assert y * y - 8 * s * s == 1
        assert s > previous_s
        previous_s = s
        expected = tuple(sorted((-2 * (s + 1), 0, 4 * s - 1 - y, 4 * s - 1 + y)))
        reference = None
        for d in range(1, 9):
            actual = coeffs(s, s + 1, 2 * s, d, "MAX")
            assert actual == symmetric(expected), (s, y, d, actual, symmetric(expected))
            assert integer_roots(*actual) == expected, (s, y, d, actual, expected)
            assert actual == determinant_coeffs(direct_matrix(s, s + 1, 2 * s, d, "MAX"))
            if reference is None:
                reference = actual
            else:
                assert actual == reference  # MAX quotient is independent of final block d
            cases += 1
    print("PASS: MAX Pell family; exact quotient instances =", cases)


if __name__ == "__main__":
    main()
