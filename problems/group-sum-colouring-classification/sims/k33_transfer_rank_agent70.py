#!/usr/bin/env python3
"""Exact rank-growth certificate for the K_{3,3}-e two-port transfer.

Uses only the Python standard library. It derives the b=d=0 principal
submatrix by inclusion-exclusion over the six nonzero edge labels and eight
forbidden adjacent-weight equalities, checks the finite linear-algebra
classification exactly over Q, and independently enumerates the six free
labels for p=5,7,11,13.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product

# In the b=d=0 slice, AY=x, AZ=-x, BX=z, CX=-z. The remaining four
# internal labels are BY=u, BZ=v, CY=s, CZ=t. Let r=c/a after scaling a=1.
# The six variables are (x,z,u,v,s,t). A forbidden form is zero exactly
# when an edge label vanishes or one of the eight adjacent vertex weights
# becomes equal.
FORMS = [
    ((1, 0, 0, 0, 0, 0), 0, 0, "x"),
    ((0, 1, 0, 0, 0, 0), 0, 0, "z"),
    ((0, 0, 1, 0, 0, 0), 0, 0, "u"),
    ((0, 0, 0, 1, 0, 0), 0, 0, "v"),
    ((0, 0, 0, 0, 1, 0), 0, 0, "s"),
    ((0, 0, 0, 0, 0, 1), 0, 0, "t"),
    ((-1, 0, -1, 0, -1, 0), 1, 0, "A-Y"),
    ((1, 0, 0, -1, 0, -1), 1, 0, "A-Z"),
    ((0, -1, -1, -1, 0, 0), 0, 1, "X-B"),
    ((0, 1, 0, 0, -1, -1), 0, 1, "X-C"),
    ((-1, 1, 0, 1, -1, 0), 0, 0, "B-Y"),
    ((1, 1, 1, 0, 0, -1), 0, 0, "B-Z"),
    ((-1, -1, -1, 0, 0, 1), 0, 0, "C-Y"),
    ((1, -1, 0, -1, 1, 0), 0, 0, "C-Z"),
]


def rref_constraints(indices):
    """Return rank(A) and residual affine constraints alpha+beta*r=0."""
    matrix = [[Q(v) for v in FORMS[i][0]] + [Q(FORMS[i][1]), Q(FORMS[i][2])]
              for i in indices]
    rank = 0
    for col in range(6):
        pivot = next((i for i in range(rank, len(matrix))
                      if matrix[i][col]), None)
        if pivot is None:
            continue
        matrix[rank], matrix[pivot] = matrix[pivot], matrix[rank]
        q = matrix[rank][col]
        matrix[rank] = [v / q for v in matrix[rank]]
        for i in range(len(matrix)):
            if i != rank and matrix[i][col]:
                q = matrix[i][col]
                matrix[i] = [v - q * w for v, w in zip(matrix[i], matrix[rank])]
        rank += 1
    residual = [(row[6], row[7]) for row in matrix
                if not any(row[:6]) and (row[6] or row[7])]
    return rank, residual


def determinant_bareiss(matrix):
    """Exact determinant of a small integer square matrix."""
    n = len(matrix)
    if n == 0:
        return 1
    a = [list(map(int, row)) for row in matrix]
    sign, previous = 1, 1
    for k in range(n - 1):
        if a[k][k] == 0:
            pivot = next((i for i in range(k + 1, n) if a[i][k]), None)
            if pivot is None:
                return 0
            a[k], a[pivot] = a[pivot], a[k]
            sign = -sign
        value = a[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                numerator = a[i][j] * value - a[i][k] * a[k][j]
                assert numerator % previous == 0
                a[i][j] = numerator // previous
        for i in range(k + 1, n):
            a[i][k] = 0
        previous = value
    return sign * a[n - 1][n - 1]


def symbolic_polynomials():
    """Compute exact inclusion-exclusion polynomials by consistency class."""
    coefficients = defaultdict(lambda: [0] * 7)  # coefficient of p^0,...,p^6
    classes = Counter()
    root_values = set()
    max_root_num = max_root_den = max_difference_num = max_constant = 0
    for size in range(len(FORMS) + 1):
        for subset in combinations(range(len(FORMS)), size):
            rank, residual = rref_constraints(subset)
            sign, exponent = (-1) ** size, 6 - rank
            if not residual:
                kind = "generic"
            else:
                roots, impossible = set(), False
                for alpha, beta in residual:
                    if beta == 0:
                        if alpha:
                            impossible = True
                            max_constant = max(max_constant, abs(alpha.numerator))
                    else:
                        root = -alpha / beta
                        roots.add(root)
                        root_values.add(root)
                        max_root_num = max(max_root_num, abs(root.numerator))
                        max_root_den = max(max_root_den, root.denominator)
                for x, y in combinations(roots, 2):
                    max_difference_num = max(max_difference_num, abs((x - y).numerator))
                if impossible or len(roots) > 1:
                    kind = "inconsistent"
                else:
                    kind = str(next(iter(roots)))
            classes[kind] += 1
            if kind in ("generic", "0", "1", "-1", "2", "1/2"):
                coefficients[kind][exponent] += sign

    assert sum(classes.values()) == 2 ** len(FORMS) == 16384
    assert classes == Counter({
        "generic": 5996, "1": 5108, "inconsistent": 4100,
        "0": 1152, "-1": 12, "2": 8, "1/2": 8,
    })
    assert root_values == {Q(0), Q(1), Q(-1), Q(2), Q(1, 2)}
    assert (max_root_num, max_root_den, max_difference_num, max_constant) == (2, 2, 2, 2)

    generic = coefficients["generic"]

    def add(a, b):
        return [x + y for x, y in zip(a, b)]

    polys = {
        "G": generic,
        "D": add(generic, coefficients["1"]),
        "E": add(generic, coefficients["-1"]),
        "F2": add(generic, coefficients["2"]),
        "Fhalf": add(generic, coefficients["1/2"]),
    }
    expected = {
        "G": [339, -550, 438, -214, 66, -12, 1],
        "D": [183, -358, 330, -182, 62, -12, 1],
        "E": [335, -550, 438, -214, 66, -12, 1],
        "F2": [333, -548, 438, -214, 66, -12, 1],
        "Fhalf": [333, -548, 438, -214, 66, -12, 1],
    }
    assert polys == expected

    # Every square minor of the 14 x 6 coefficient matrix is 0, +/-1 or +/-2.
    # Thus all row ranks and residual consistency tests are unchanged over F_p
    # for every finite field of odd characteristic (with direct prime-field cross-checks).
    coefficient_matrix = [list(row[0]) for row in FORMS]
    minor_counts = Counter()
    for k in range(1, 7):
        for rows in combinations(range(14), k):
            for cols in combinations(range(6), k):
                minor = determinant_bareiss([[coefficient_matrix[i][j] for j in cols]
                                             for i in rows])
                minor_counts[(k, abs(minor))] += 1
                assert abs(minor) in (0, 1, 2)
    return polys, classes, minor_counts


def evaluate(poly, p):
    return sum(c * p ** i for i, c in enumerate(poly))


def direct_slice(p):
    """Independent exact enumeration of S_(1,c) for every c != 0."""
    base, excluded = 0, [0] * p
    for x, z, u, v, s, t in product(range(1, p), repeat=6):
        B = (z + u + v) % p
        C = (-z + s + t) % p
        Y = (x + u + s) % p
        Z = (-x + v + t) % p
        if 1 in (Y, Z) or B in (Y, Z) or C in (Y, Z):
            continue
        base += 1
        if B:
            excluded[B] += 1
        if C and C != B:
            excluded[C] += 1
    return [base - excluded[r] for r in range(1, p)]


def main():
    polys, classes, minor_counts = symbolic_polynomials()
    G, D, E, F = (polys[k] for k in ("G", "D", "E", "F2"))
    print("subset classes:", dict(classes))
    print("minor counts (size, absolute determinant):",
          {k: {d: minor_counts[(k, d)] for d in (0, 1, 2)} for k in range(1, 7)})
    for name in ("G", "D", "E", "F2"):
        print(name + "(p) =", " + ".join(
            f"{c}*p^{i}" for i, c in reversed(list(enumerate(polys[name]))) if c))
    assert direct_slice(3) == [0, 8]
    print("direct C_3 slice: PASS (exceptional ratio collision gives [0,8])")
    for p in (5, 7, 11, 13):
        actual = direct_slice(p)
        inv2 = pow(2, -1, p)
        expected = []
        for r in range(1, p):
            if r == 1:
                expected.append(evaluate(D, p))
            elif r == p - 1:
                expected.append(evaluate(E, p))
            elif r in (2, inv2):
                expected.append(evaluate(F, p))
            else:
                expected.append(evaluate(G, p))
        assert actual == expected, (p, actual, expected)
        print(f"direct C_{p} slice: PASS ({p-1} entries)")
    print("PASS: exact all-odd-characteristic symbolic transfer slice and direct cross-checks")


if __name__ == "__main__":
    main()
