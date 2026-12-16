#!/usr/bin/env python3
"""Independent exact covariance-certificate replay, Agent49, 2026-12-14.

This verifier uses unordered covariance pairs and fractions.Fraction, unlike
the frozen author's ordered BigInt matrix loop. It computes the affine
polynomial in every unspecified covariance and verifies its cancellation.

The analytic all-chain positivity, global covariance-to-PSD bridge, and
infinite sharp-ray statements are not inferred from these finite checks.
No floating-point arithmetic, optimization library, or third-party package.
"""
from fractions import Fraction as F
from itertools import combinations
import json

INDICES = (2, 3, 12, 18, 72, 108, 432, 648, 2592, 3888, 15552, 23328)
SMALL_A = (-1, 2, 1, -4, 1, 5, -3, -4, 4, 2, -3, 0)
SMALL_B = (-1, -2, 4, 1, -5, 1, 4, -3, -2, 4, 0, -2)
FROZEN_COMPLEX = (
    (2839714, 0), (-3758445, -2004504), (3163972, 4716480),
    (-572220, -5650528), (-1615629, 3941280), (2186850, -1811536),
)
THREE_A = (1, 0, -1, -1, 0, 2, 1, -1)
THREE_B = (0, 1, 1, -1, -2, 0, 1, 1)

def cs_mul(x, y):
    return (x[0] * y[0] - x[1] * y[1],
            x[0] * y[1] + x[1] * y[0])

def cs_power(z, n):
    ans = (F(1), F(0))
    while n:
        if n & 1:
            ans = cs_mul(ans, z)
        z = cs_mul(z, z)
        n //= 2
    return ans

def check_frozen_coefficients():
    # Independently recover the printed Gaussian-integer coefficients via
    # exact rational exponentiation, rather than the author's integer loop.
    zeta_negative = (F(-15, 17), F(-8, 17))
    recovered = []
    for t, h in enumerate((2, 3, 4, 4, 3, 2)):
        re, im = cs_power(zeta_negative, t)
        re, im = re * h * 17**5, im * h * 17**5
        assert re.denominator == im.denominator == 1
        recovered.append((re.numerator, im.numerator))
    assert tuple(recovered) == FROZEN_COMPLEX
    return recovered

def affine_variance(indices, coeff, support):
    """Return known constant and coefficients of all free covariances.

    A diagonal covariance is 1. Each unordered off-diagonal covariance occurs
    with coefficient 2*x_i*x_j, so no orientation is counted twice.
    """
    assert len(indices) == len(coeff) and len(set(indices)) == len(indices)
    assert all(n > 0 for n in indices)
    constant = sum(F(x*x) for x in coeff)
    unknown = {}
    prescribed_pairs = []
    for i, j in combinations(range(len(indices)), 2):
        lo, hi = sorted((indices[i], indices[j]))
        quotient = F(hi, lo)
        factor = 2 * coeff[i] * coeff[j]
        if quotient.denominator == 1:
            value = F(support.get(quotient.numerator, 0))
            constant += factor * value
            prescribed_pairs.append((lo, hi, quotient.numerator, str(value)))
        else:
            unknown[(lo, hi)] = F(factor)
    return constant, unknown, prescribed_pairs

def audit(name, indices, a, b, support, expected_twice):
    va, ua, pa = affine_variance(indices, a, support)
    vb, ub, pb = affine_variance(indices, b, support)
    assert pa == pb and ua.keys() == ub.keys()
    assert all(ua[key] + ub[key] == 0 for key in ua)
    assert (2*va, 2*vb) == tuple(map(F, expected_twice))
    assert va + vb < 0
    gram = [[a[i]*a[j] + b[i]*b[j] for j in range(len(indices))]
            for i in range(len(indices))]
    # A,A^T + B,B^T is PSD symbolically: its value on an arbitrary vector
    # is the sum of the squares of its inner products with a and b.
    for i, j in combinations(range(len(indices)), 2):
        if (min(indices[i], indices[j]), max(indices[i], indices[j])) in ua:
            assert gram[i][j] == 0
    return {
        "name": name, "indices": indices, "forms": [a, b],
        "known_variances": [str(va), str(vb)],
        "variance_sum": str(va + vb),
        "twice_variance_sum": str(2*(va + vb)),
        "unspecified_pairs": [
            {"pair": key, "individual_coefficients": [str(ua[key]), str(ub[key])]}
            for key in ua
        ],
        "number_prescribed_off_diagonal_pairs": len(pa),
        "max_coefficient": max(map(abs, a + b)),
        "verdict": "exact separating certificate",
    }

def check_five_level_completion():
    """A positive definite completion for the fixed 10-index nested ladder.

    D=2C. This proves sharpness in the number of full levels of THIS ladder,
    not minimality among arbitrary integer-index sets.
    """
    xs = INDICES[:10]
    free = (F(1,2), F(3,4), F(1), F(3,4), F(1,2))
    n = len(xs)
    D = [[F(0) for _ in xs] for _ in xs]
    for i in range(n):
        D[i][i] = F(2)
    for i, j in combinations(range(n), 2):
        lo, hi = sorted((xs[i], xs[j]))
        q = F(hi, lo)
        if q.denominator == 1:
            v = F(1 if q.numerator in (4, 6) else 0)
        else:
            assert i//2 == j//2
            v = free[i//2]
        D[i][j] = D[j][i] = v

    L = [[F(int(i == j)) for j in range(n)] for i in range(n)]
    d = []
    for j in range(n):
        pivot = D[j][j] - sum(L[j][k]**2 * d[k] for k in range(j))
        assert pivot > 0
        d.append(pivot)
        for i in range(j+1, n):
            L[i][j] = (D[i][j] -
                       sum(L[i][k]*L[j][k]*d[k] for k in range(j))) / pivot

    # Reconstruct every matrix entry, independently of the elimination's
    # positivity assertions.
    assert all(
        D[i][j] == sum(L[i][k]*d[k]*L[j][k] for k in range(n))
        for i in range(n) for j in range(n)
    )
    expected = tuple(map(F, ("2", "15/8", "6/5", "131/96", "314/393",
                             "307/314", "180/307", "2237/2880",
                             "162/2237", "451/648")))
    assert tuple(d) == expected
    leading = []
    det = F(1)
    for x in d:
        det *= x
        leading.append(det)
    assert det == F(451, 4096)
    return {
        "indices": xs, "doubled_free_covariances": list(map(str, free)),
        "unit_lower_factor": [[str(v) for v in row] for row in L],
        "diagonal_factor": list(map(str, d)),
        "leading_principal_determinants": list(map(str, leading)),
        "verdict": "exact positive definite completion",
        "scope": "five full levels of this fixed nested ladder only",
    }

def main():
    check_frozen_coefficients()
    a = tuple(x for re, im in FROZEN_COMPLEX for x in (re, -im))
    b = tuple(x for re, im in FROZEN_COMPLEX for x in (im, re))
    two = {4: F(1,2), 6: F(1,2)}
    three = {4: F(-1,2), 6: F(1,2), 9: F(1,2)}
    reports = [
        audit("frozen-eight-index", INDICES[:8], THREE_A, THREE_B,
              three, (-2, -2)),
        audit("frozen-twelve-index", INDICES, a, b, two,
              (31444032407516, -32392735419492)),
        audit("agent49-small-twelve-index", INDICES, SMALL_A, SMALL_B,
              two, (-40, 36)),
    ]
    assert reports[-1]["max_coefficient"] == 5
    output = {"certificates": reports,
              "five_level_completion": check_five_level_completion(),
              "status": "ALL EXACT CHECKS PASS"}
    print(json.dumps(output, indent=2, sort_keys=True))

if __name__ == "__main__":
    main()
