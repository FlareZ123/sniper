#!/usr/bin/env python3
"""Exact admissible incidence cancellations for the two fractional placements."""
from fractions import Fraction
from profile_lp_certificates_agent4 import hit, profile_gap

CASES = [
    {
        "common": (5, 8), "singleton": 4, "five": 12,
        "profiles": [(4, 6, 7, 10, 13), (4, 6, 10, 11, 13),
                     (4, 6, 10, 12, 13), (4, 9, 10, 11, 13)],
        "coefficients": (1, 1, -2, 1), "rank": 3,
    },
    {
        "common": (5, 12), "singleton": 4, "five": 8,
        "profiles": [(4, 6, 7, 8, 9), (4, 6, 7, 9, 11),
                     (4, 6, 7, 9, 13), (4, 6, 8, 9, 11),
                     (4, 6, 9, 10, 11), (4, 8, 9, 10, 11)],
        "coefficients": (-1, 1, 1, -2, 1, 1), "rank": 5,
    },
]


def rref_rank(matrix):
    a = [[Fraction(x) for x in row] for row in matrix]
    if not a:
        return 0
    rows, cols = len(a), len(a[0])
    r = 0
    for c in range(cols):
        pivot = next((i for i in range(r, rows) if a[i][c]), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        q = a[r][c]
        a[r] = [x/q for x in a[r]]
        for i in range(rows):
            if i != r and a[i][c]:
                q = a[i][c]
                a[i] = [x-q*y for x, y in zip(a[i], a[r])]
        r += 1
        if r == rows:
            break
    return r


def bad_words(case):
    C = case["common"]
    S, F = case["singleton"], case["five"]
    return [w for w in range(1, 16)
            if any(hit(w, g) for g in C)
            or (hit(w, S) and hit(w, F))]


def verify(case):
    C, Ps, coeffs = case["common"], case["profiles"], case["coefficients"]
    bad = bad_words(case)
    assert sum(coeffs) == 1
    assert all(min(profile_gap(C, P, w) for w in range(16)) >= 0 for P in Ps)
    B = [[int(profile_gap(C, P, w) == 0) for P in Ps] for w in bad]
    assert all(sum(B[r][j] * coeffs[j] for j in range(len(Ps))) == 0
               for r in range(len(B)))
    incidence = [sum(int(profile_gap(C, P, w) == 0) * coeffs[j]
                     for j, P in enumerate(Ps)) for w in range(16)]
    assert incidence == [1, 0, 2] + [0]*13
    rank = rref_rank(B)
    assert rank == case["rank"] == len(Ps)-1
    return bad, B


def product_normalizer(case, alphas):
    """Solve B diag(alpha) a=0, sum(a)=1 for this one-dimensional kernel."""
    coeffs = [Fraction(x) for x in case["coefficients"]]
    alphas = [Fraction(x) for x in alphas]
    if len(alphas) != len(coeffs) or any(x == 0 for x in alphas):
        raise ValueError("one nonzero product factor per profile is required")
    q = sum(c/a for c, a in zip(coeffs, alphas))
    if q == 0:
        return None
    a = [c/(x*q) for c, x in zip(coeffs, alphas)]
    assert sum(a) == 1
    _bad, B = verify(case)
    assert all(sum(Fraction(row[j])*alphas[j]*a[j]
                   for j in range(len(alphas))) == 0 for row in B)
    return a


def main():
    for i, case in enumerate(CASES, 1):
        bad, _B = verify(case)
        n = len(case["profiles"])
        equal = product_normalizer(case, [1]*n)
        varied = product_normalizer(case, [Fraction(j+2, j+1) for j in range(n)])
        assert equal is not None and varied is not None
        exceptional = [Fraction(1)]*n
        exceptional[case["coefficients"].index(-2)] = Fraction(2, 3)
        assert product_normalizer(case, exceptional) is None
        print(f"case {i}: {n} admissible profiles, {len(bad)} forbidden words, "
              f"incidence rank {case['rank']}, kernel dimension 1")
        print(f"  signed kernel vector {case['coefficients']} sums to 1; incidence vector e_0+2e_2")
        print("  product normalizer: equal/varied factors pass; "
              "exceptional reciprocal-sum zero is detected")
    print("PASS: exact admissible incidence cancellations and conditional "
          "product-valued normalizer")


if __name__ == "__main__":
    main()
