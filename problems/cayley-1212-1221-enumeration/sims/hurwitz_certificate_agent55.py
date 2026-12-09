#!/usr/bin/env python3
"""Exact Routh-Hurwitz certificates for the computed endpoint polynomials."""

COEFFS = {
    3: [6, 2],
    4: [72, 62, 18],
    5: [1320, 2016, 1300, 336, 12],
    6: [32760, 75384, 79288, 43292, 11364, 956, 36],
    7: [1028160, 3252192, 4886232, 4206688, 2130246, 597108, 80188, 6120, 144],
    8: [39070080, 160182000, 318827088, 382623920, 293882586,
        144647824, 44091864, 7946876, 900624, 49704, 720],
}

def det_bareiss(matrix):
    a = [list(map(int, row)) for row in matrix]
    n = len(a)
    if n == 0:
        return 1
    sign, previous = 1, 1
    for k in range(n - 1):
        if a[k][k] == 0:
            pivot_row = next((r for r in range(k + 1, n) if a[r][k]), None)
            if pivot_row is None:
                return 0
            a[k], a[pivot_row] = a[pivot_row], a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                numerator = a[i][j] * pivot - a[i][k] * a[k][j]
                assert numerator % previous == 0
                a[i][j] = numerator // previous
        for i in range(k + 1, n):
            a[i][k] = 0
        previous = pivot
    return sign * a[n - 1][n - 1]

def hurwitz_matrix(ascending):
    descending = list(reversed(ascending))
    degree = len(descending) - 1
    return [
        [
            descending[2 * j + 1 - i]
            if 0 <= 2 * j + 1 - i <= degree else 0
            for j in range(degree)
        ]
        for i in range(degree)
    ]

def certificate(ascending):
    h = hurwitz_matrix(ascending)
    minors = [
        det_bareiss([row[:r] for row in h[:r]])
        for r in range(1, len(h) + 1)
    ]
    return minors

if __name__ == "__main__":
    for k, coefficients in COEFFS.items():
        minors = certificate(coefficients)
        assert all(value > 0 for value in minors), (k, minors)
        print(f"k={k}: degree={len(coefficients)-1}; all {len(minors)} Hurwitz determinants positive")
        print("  " + ", ".join(str(x) for x in minors))
