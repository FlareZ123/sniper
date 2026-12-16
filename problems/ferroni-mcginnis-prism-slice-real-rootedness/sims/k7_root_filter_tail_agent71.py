#!/usr/bin/env python3
"""Exact rational certificate for the k=7 root-filter tail bound.

This checks only rational arithmetic. The analytic derivation is recorded in
im-results/k7-root-filter-tail-agent71.md. No floating-point number is used
in a proof assertion; decimal output is only for readability.
"""
from fractions import Fraction as Q
from math import comb, factorial

N_TAIL = 320
BERNSTEIN_SCALE = 10**6
ROOT_SCALE = 10**8

# Intervals [L,U] for v=min(u,1/u), and rational lambda_{U,a} such that
# R_a(v) <= 1-lambda_{U,a}*v on 0 <= v <= U.
U_LIST = [Q(1,40), Q(1,20), Q(1,10), Q(1,5), Q(3,10), Q(1,2), Q(1,1)]
L_LIST = [Q(0), *U_LIST[:-1]]
LAMBDA = {
    Q(1,40): [Q(897,1000), Q(897,1000), Q(893,1000), Q(427,500), Q(143,200), Q(217,500)],
    Q(1,20): [Q(179,200), Q(179,200), Q(443,500), Q(823,1000), Q(659,1000), Q(381,1000)],
    Q(1,10): [Q(889,1000), Q(889,1000), Q(217,250), Q(387,500), Q(147,250), Q(323,1000)],
    Q(1,5): [Q(219,250), Q(219,250), Q(207,250), Q(349,500), Q(503,1000), Q(33,125)],
    Q(3,10): [Q(861,1000), Q(861,1000), Q(197,250), Q(16,25), Q(56,125), Q(23,100)],
    Q(1,2): [Q(33,40), Q(821,1000), Q(709,1000), Q(551,1000), Q(187,500), Q(187,1000)],
    Q(1): [Q(97,125), Q(683,1000), Q(69,125), Q(207,500), Q(137,500), Q(33,250)],
}

# Upper bounds for cos(pi/a), a=1,...,6. The a=1,2,3 values are exact.
COS_A_UPPER = {
    1: Q(-1),
    2: Q(0),
    3: Q(1,2),
    4: Q(708,1000),
    5: Q(81,100),
    6: Q(867,1000),
}
COS_7_LOWER = Q(9,10)


def poly_mul(p, q):
    out = [Q(0)] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i + j] += x * y
    return out


def poly_sub(p, q):
    out = list(p) + [Q(0)] * max(0, len(q) - len(p))
    for i, x in enumerate(q):
        out[i] -= x
    while len(out) > 1 and out[-1] == 0:
        out.pop()
    return out


def bernstein_coefficients(power_coefficients, interval_right=Q(1)):
    """Degree-N Bernstein coefficients after x=interval_right*y."""
    degree = len(power_coefficients) - 1
    scaled = [power_coefficients[k] * interval_right**k for k in range(degree + 1)]
    return [
        sum((scaled[k] * Q(comb(i, k), comb(degree, k)) for k in range(i + 1)), Q(0))
        for i in range(degree + 1)
    ]


def ceil_root_upper(x, exponent, scale=ROOT_SCALE):
    """Least m/scale >= x**(1/exponent), using integer comparisons only."""
    if x <= 0:
        return Q(0)
    lo, hi = 0, scale
    while Q(hi, scale) ** exponent < x:
        hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if Q(mid, scale) ** exponent >= x:
            hi = mid
        else:
            lo = mid + 1
    return Q(lo, scale)


def ceil_root_right(U, a, scale=BERNSTEIN_SCALE):
    """Least q=m/scale with q**a >= U."""
    lo, hi = 0, scale
    while lo < hi:
        mid = (lo + hi) // 2
        if mid**a * U.denominator >= U.numerator * scale**a:
            hi = mid
        else:
            lo = mid + 1
    return Q(lo, scale)


def ratio_polynomial(a, lam):
    """D_a(w)>=0 is equivalent to R_a(v)<=1-lam*v, w=v**(1/a)."""
    first = [Q(0)] * 15
    first[0] = Q(1)
    first[7] = -2 * COS_A_UPPER[a]
    first[14] = Q(1)
    second = [Q(0)] * (2 * a + 1)
    second[0] = Q(1)
    second[a] = -2 * lam
    second[2 * a] = lam * lam
    numerator = [Q(0)] * (2 * a + 1)
    numerator[0] = Q(1)
    numerator[a] = -2 * COS_7_LOWER
    numerator[2 * a] = Q(1)
    return poly_sub(poly_mul(first, second), numerator)


def verify_trigonometric_rational_bounds():
    # Standard 3.14 < pi < 22/7. Alternating Taylor bounds at x=22/49.
    x = Q(22, 49)
    cos7_lower = Q(1) - x**2 / 2 + x**4 / 24 - x**6 / 720
    sin7_upper = x - x**3 / 6 + x**5 / 120 - x**7 / 5040 + x**9 / 362880
    assert cos7_lower > Q(9, 10)
    assert sin7_upper < Q(435, 1000)

    # cos(3*pi/7) <= 1-y^2/2+y^4/24 for y=3*3.14/7.
    y = Q(471, 350)
    cos3_upper = Q(1) - y**2 / 2 + y**4 / 24
    assert cos3_upper < Q(232, 1000)

    # Elementary radical checks for the remaining cosine bounds.
    assert 2 * Q(708, 1000) ** 2 > 1  # cos(pi/4) = sqrt(2)/2
    assert Q(56, 25) ** 2 > 5       # sqrt(5) < 56/25, hence cos(pi/5) < 81/100
    assert 4 * Q(867, 1000) ** 2 > 3  # cos(pi/6) = sqrt(3)/2

    # For n >= 320, n*sin(pi/n)/sin(pi/7+pi/n) > 7.
    pi_lower = Q(314, 100)
    pi_upper = Q(22, 7)
    numerator_lower = pi_lower - pi_upper**3 / (6 * N_TAIL**2)
    denominator_upper = Q(435, 1000) + pi_upper / N_TAIL
    assert numerator_lower / denominator_upper > 7


def verify_root_ratio_bound():
    # rho_3(v)^2 <= (1-2*(9/10)*v+v^2)/(1-2*(232/1000)*v+v^2).
    # These Bernstein coefficients certify rho_3(v) <= 1-3v/5.
    c3_upper = Q(232, 1000)
    c7_lower = Q(9, 10)
    mu = Q(3, 5)
    denominator = [Q(1), -2 * c3_upper, Q(1)]
    factor = [Q(1), -2 * mu, mu**2]
    numerator = [Q(1), -2 * c7_lower, Q(1)]
    cert = poly_sub(poly_mul(denominator, factor), numerator)
    bern = bernstein_coefficients(cert)
    assert bern == [Q(0), Q(17,500), Q(138,625), Q(2733,12500), Q(143,3125)]
    assert all(x >= 0 for x in bern)


def verify_all_Ra_bounds():
    q_table = {}
    for U in U_LIST:
        q_table[U] = []
        for a in range(1, 7):
            q = ceil_root_right(U, a)
            q_table[U].append(q)
            D = ratio_polynomial(a, LAMBDA[U][a - 1])
            bern = bernstein_coefficients(D, q)
            assert all(x >= 0 for x in bern), (U, a, min(bern))
    return q_table


def composition_weight(s, j):
    # Sum 1/prod(m_r!) over sum m_r=j and sum r*m_r=s:
    # ordered compositions of s into j positive parts are counted by C(s-1,j-1).
    return Q(comb(s - 1, j - 1), factorial(j))


def correction_interval_bound(N, L, U):
    z0 = max(Q(N) * L, Q(7))
    total = Q(0)
    for s in range(1, 7):
        a = 7 - s
        lam = LAMBDA[U][a - 1]
        for j in range(1, s + 1):
            p = Q(7 * j, a)
            weight = composition_weight(s, j)
            # Maximum of z^p*(1+lambda*z/256)^(-256) on z >= z0.
            z_critical = Q(256) * p / (lam * (Q(256) - p))
            z_star = max(z0, z_critical)
            # This is the exact a-th power of the grouped term bound.
            power = (
                weight**a
                * Q(N)**(a * j - 7 * j)
                * z_star**(7 * j)
                / (Q(1) + lam * z_star / 256)**(256 * a)
            )
            total += ceil_root_upper(power, a)
    return z0, total


def main():
    verify_trigonometric_rational_bounds()
    verify_root_ratio_bound()
    q_table = verify_all_Ra_bounds()

    base_error = Q(5, 7) / (Q(1) + Q(21, 5 * 256))**256
    assert base_error < Q(3, 250)

    interval_rows = []
    for L, U in zip(L_LIST, U_LIST):
        z0, correction = correction_interval_bound(N_TAIL, L, U)
        assert correction < Q(23, 100), (L, U, correction)
        interval_rows.append((L, U, z0, correction))

    max_correction = max(row[3] for row in interval_rows)
    assert max_correction < Q(23, 100)
    assert max_correction + base_error < Q(2, 7)

    print("Exact k=7 root-filter tail certificate: PASS")
    print("n-tail:", N_TAIL)
    print("base error upper bound:", float(base_error))
    print("max correction upper bound:", float(max_correction))
    print("combined error upper bound:", float(max_correction + base_error))
    print("dominant sign margin:", float(Q(2, 7)))
    print("interval bounds (L,U,z0,correction):")
    for L, U, z0, correction in interval_rows:
        print(" ", L, U, z0, float(correction))
    print("lambda table:")
    for U in U_LIST:
        print(" ", U, [str(x) for x in LAMBDA[U]])
    print("Bernstein q upper bounds:")
    for U in U_LIST:
        print(" ", U, [str(x) for x in q_table[U]])
    print("all 42 ratio-polynomial Bernstein certificates: nonnegative")


if __name__ == "__main__":
    main()
