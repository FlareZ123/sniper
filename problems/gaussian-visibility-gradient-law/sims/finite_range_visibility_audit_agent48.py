#!/usr/bin/env python3
"""Independent exact/numeric regression for Agent 5 finite-range visibility PR."""
from fractions import Fraction as F
from math import comb, exp, pi, asin, sqrt


def mul(a, b):
    out = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def integral(poly, lo, hi):
    return sum(c * (F(hi) ** (k + 1) - F(lo) ** (k + 1)) / (k + 1)
               for k, c in enumerate(poly))


def shift_one(poly):
    out = [F(0)] * len(poly)
    for k, c in enumerate(poly):
        for j in range(k + 1):
            out[j] += c * comb(k, j)
    return out


def main():
    phi = [F(1), F(0), F(-3), F(0), F(3), F(0), F(-1)]
    phi_prime = [F(0), F(-6), F(0), F(12), F(0), F(-6)]

    c0 = integral(mul(phi, phi), -1, 1)
    c1 = integral(mul(shift_one(phi), phi), -1, 0)
    energy = integral(mul(phi_prime, phi_prime), -1, 1)
    assert c0 == F(2048, 3003), c0
    assert c1 == F(673, 8580), c1
    assert energy == F(1024, 385), energy

    # C(2)=0: the translated supports touch only at one point.
    sigma11 = 2 * (c0 - c1) / energy
    sigma12 = c0 / energy
    sigma22 = 2 * c0 / energy
    assert sigma11 == F(12083, 26624), sigma11
    assert sigma12 == F(10, 39), sigma12
    assert sigma22 == F(20, 39), sigma22

    det = sigma11 * sigma22 - sigma12 * sigma12
    assert det == F(130045, 778752), det
    inv11, inv12, inv22 = sigma22 / det, -sigma12 / det, sigma11 / det

    # Improved m=1 rectangle (1,4/3) x (1/7,19/14), area 17/42.
    # The Mahalanobis norm is convex, so its maximum is at a corner.
    corners = [
        (F(1), F(1, 7)),
        (F(1), F(19, 14)),
        (F(4, 3), F(1, 7)),
        (F(4, 3), F(19, 14)),
    ]
    q_values = [inv11 * x*x + 2*inv12*x*y + inv22*y*y
                for x, y in corners]
    q_max = max(q_values)
    assert q_max == F(376977133, 76466460), q_max
    area = F(17, 42)
    p_lower = (float(area) / (2 * pi * sqrt(float(det)))
               * exp(-float(q_max) / 2))
    assert 0.01339 < p_lower < 0.01342
    q_upper = 1 - p_lower / sqrt(2)
    assert 0.99050 < q_upper < 0.99055

    # The PR's original Euclidean-radius bound is also correct.
    trace = sigma11 + sigma22
    disc = sqrt(float((sigma11 - sigma22) ** 2 + 4 * sigma12 ** 2))
    lambda_min = (float(trace) - disc) / 2
    p_old = (1 / (10 * pi * sqrt(float(det)))
             * exp(-169 / (200 * lambda_min)))
    assert 0.00182 < p_old < 0.00184

    # m=0 exact sign-probability illustration.
    rho_sq = F(10240, 36249)
    rho = sqrt(float(rho_sq))
    p_zero = 0.25 - asin(rho) / (2 * pi)
    q_zero = 1 - p_zero / sqrt(2)
    assert 0.1608 < p_zero < 0.1609
    assert 0.8862 < q_zero < 0.8864

    print("PASS: exact phi3 integrals, normalized increment covariance, determinant,")
    print("      improved m=1 Mahalanobis-rectangle bound, and m=0 sign formula")
    print(f"m=1 p lower bound: {p_lower:.12g}; limsup E[Q] upper bound: {q_upper:.12g}")


if __name__ == "__main__":
    main()
