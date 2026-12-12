#!/usr/bin/env python3
"""Exact Bernstein sign certificate for the k=5 prism-slice h*-polynomials.

The script uses only the Python standard library and integer arithmetic. For
10 <= n <= 255 it checks, at rational negative sample points, all 45 Bernstein
coefficients (three capacity-simplex vertices times bidegree (4,2)) that imply
(-1)^ell h*(-u_ell^5) > 0 for every positive capacity profile.

The sample points are chosen numerically, but every resulting inequality and
all sample ordering are checked exactly with integers. No floating-point
arithmetic enters the certificate verification after a sample numerator is
chosen.
"""
from math import comb, sin, pi
import argparse

DEGX, DEGY = 4, 2
BERNSTEIN_SCALE = 24


def poly_add(P, Q):
    return [[P[i][j] + Q[i][j] for j in range(DEGY + 1)]
            for i in range(DEGX + 1)]


def poly_scale(P, c):
    return [[v * c for v in row] for row in P]


def poly_mul(P, Q):
    R = [[0] * (DEGY + 1) for _ in range(DEGX + 1)]
    for i in range(DEGX + 1):
        for j in range(DEGY + 1):
            if not P[i][j]:
                continue
            for k in range(DEGX + 1 - i):
                for ell in range(DEGY + 1 - j):
                    if Q[k][ell]:
                        R[i + k][j + ell] += P[i][j] * Q[k][ell]
    return R


def falling_binom_scaled(P, r):
    """Return 24*binom(P,r) as an integer-coefficient bivariate polynomial."""
    R = [[0] * (DEGY + 1) for _ in range(DEGX + 1)]
    R[0][0] = 1
    for s in range(r):
        Q = [[P[i][j] for j in range(DEGY + 1)]
             for i in range(DEGX + 1)]
        Q[0][0] -= s
        R = poly_mul(R, Q)
    return poly_scale(R, 24 // __import__('math').factorial(r))


def section_coeffs(a, j, n):
    """Coefficients of T_{a,j,n}(t) = sum_m [z^(am-j)](1+...+z^(a-1))^n t^m."""
    p = [1]
    for _ in range(n):
        q = [0] * (len(p) + a - 1)
        for i, value in enumerate(p):
            for k in range(a):
                q[i + k] += value
        p = q
    return ([0] * j + p)[::a]


def homogeneous_eval(coeffs, p, q, degree):
    """Return q^(5*degree)*P(-(p/q)^5), exactly as an integer."""
    P, Q = p ** 5, q ** 5
    value = coeffs[degree] if degree < len(coeffs) else 0
    power = Q
    for i in range(degree - 1, -1, -1):
        ci = coeffs[i] if i < len(coeffs) else 0
        value = value * (-P) + ci * power
        power *= Q
    return value


def bernstein_numerator(P, k, ell):
    """24 times the (k,ell) Bernstein coefficient of bidegree (4,2) P."""
    value = 0
    for i in range(k + 1):
        for j in range(ell + 1):
            a = P[i][j]
            if a:
                denominator = comb(4, i) * comb(2, j)
                value += a * (BERNSTEIN_SCALE // denominator) * comb(k, i) * comb(ell, j)
    return value


def sample_numerator(n, ell):
    """Choose u_ell = p/10^6 near the base-polynomial phase sample."""
    phi = ell * pi / n
    p = round(10**6 * sin(phi) / sin(phi + pi / 5))
    return p, 10**6


def check_dimension(n):
    pairs = [(5, 0), (4, 1), (3, 1), (2, 1), (1, 1),
             (3, 2), (2, 2), (1, 2), (2, 3), (1, 3), (1, 4)]
    sections = [section_coeffs(a, j, n) for a, j in pairs]
    degree = 4 * n // 5
    assert max(len(c) - 1 for c in sections) <= degree
    if n % 5 == 0:
        assert max(len(c) - 1 for c in sections[1:]) < degree

    # A=n*x, B=n*(1-x)*y, and N=n-A-B=n*(1-x)*(1-y).
    A = [[0] * 3 for _ in range(5)]
    A[1][0] = n
    B = [[0] * 3 for _ in range(5)]
    B[0][1], B[1][1] = n, -n
    N = [[0] * 3 for _ in range(5)]
    N[0][0], N[1][0], N[0][1], N[1][1] = n, -n, -n, n

    A2 = falling_binom_scaled(A, 2)
    A3 = falling_binom_scaled(A, 3)
    A4 = falling_binom_scaled(A, 4)
    B2 = falling_binom_scaled(B, 2)
    AB = poly_mul(A, B)
    A2B = poly_mul(A2, B)

    total_checks = 0
    minimum = None
    minimum_at = None
    maximum_bits = 0
    previous_p = 0
    samples = 0

    for ell in range(1, degree + 1):
        if 5 * ell == 4 * n:
            continue
        p, q = sample_numerator(n, ell)
        assert p > 0 and p > previous_p, (n, ell, previous_p, p)
        previous_p = p
        samples += 1
        T = [homogeneous_eval(c, p, q, degree) for c in sections]

        # 24 times H_0(A,B), where H is the exact capacity-count formula.
        H0 = [[0] * 3 for _ in range(5)]
        H0[0][0] = 24 * T[0]
        for P, coefficient in (
            (A, -24 * T[1]),
            (B, -24 * T[2]),
            (A2, T[5]),
            (AB, 24 * T[6]),
            (B2, T[7]),
            (A3, -T[8]),
            (A2B, -T[9]),
            (A4, T[10]),
        ):
            H0 = poly_add(H0, poly_scale(P, coefficient))

        H3 = poly_add(H0, poly_mul(N, poly_scale(A, 24 * T[7])))
        H3 = poly_add(H3, poly_scale(N, -24 * T[3]))
        H4 = poly_add(H0, poly_scale(N, -24 * T[4]))

        sign = -1 if ell % 2 else 1
        for vertex, polynomial in enumerate((H0, H3, H4)):
            polynomial = poly_scale(polynomial, sign)
            for k in range(5):
                for j in range(3):
                    value = bernstein_numerator(polynomial, k, j)
                    total_checks += 1
                    assert value > 0, (n, ell, vertex, k, j, value)
                    if minimum is None or value < minimum:
                        minimum, minimum_at = value, (n, ell, vertex, k, j)
                    maximum_bits = max(maximum_bits, value.bit_length())

    return samples, total_checks, minimum, minimum_at, maximum_bits


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--start', type=int, default=10)
    parser.add_argument('--end', type=int, default=255)
    args = parser.parse_args()
    assert 10 <= args.start <= args.end <= 255

    total_samples = total_checks = 0
    minimum = None
    minimum_at = None
    maximum_bits = 0
    for n in range(args.start, args.end + 1):
        samples, checks, local_min, local_at, bits = check_dimension(n)
        total_samples += samples
        total_checks += checks
        if minimum is None or local_min < minimum:
            minimum, minimum_at = local_min, local_at
        maximum_bits = max(maximum_bits, bits)
    print(f'PASS: n={args.start}..{args.end}; samples={total_samples}; '
          f'exact Bernstein inequalities={total_checks}; '
          f'minimum-positive-numerator-bits={minimum.bit_length()} at {minimum_at}; '
          f'maximum-numerator-bits={maximum_bits}')


if __name__ == '__main__':
    main()
