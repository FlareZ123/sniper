#!/usr/bin/env python3
"""Exact determinant and splitting regression for the MAX cubic family."""
from four_run_quartic_agent149 import coeffs, direct_matrix, determinant_coeffs, integer_roots

def symmetric(roots):
    t = sum(roots)
    u = sum(roots[i] * roots[j] for i in range(4) for j in range(i + 1, 4))
    v = sum(roots[i] * roots[j] * roots[k]
            for i in range(4) for j in range(i + 1, 4) for k in range(j + 1, 4))
    w = roots[0] * roots[1] * roots[2] * roots[3]
    return t, u, v, w

def main():
    cases = 0
    for s in range(1, 21):
        expected = tuple(sorted((-2 * (s*s + 1), 0,
                                 2 * (s*s - 1),
                                 2 * s * (s*s + s + 1))))
        reference = None
        for d in range(1, 9):
            actual = coeffs(s**3, s*s + 1, s*s + s, d, "MAX")
            assert actual == symmetric(expected), (s, d, actual, symmetric(expected))
            assert integer_roots(*actual) == expected, (s, d, actual, expected)
            assert actual == determinant_coeffs(
                direct_matrix(s**3, s*s + 1, s*s + s, d, "MAX"))
            if reference is None:
                reference = actual
            else:
                assert actual == reference
            cases += 1
    print("PASS: MAX cubic family; exact quotient instances =", cases)

if __name__ == "__main__":
    main()
