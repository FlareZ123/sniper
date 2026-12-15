#!/usr/bin/env python3
"""Independent exact/numeric replay of Agent 130's self-inversive root-ratio map."""
from math import comb
import sympy as sp
import mpmath as mp

r = sp.symbols("r")

def build_ratio_map(m, a=sp.Rational(1, 2)):
    if m < 3 or not 0 < a < 1:
        raise ValueError("require m >= 3 and 0 < a < 1")
    d = r ** (m - 1) - r
    A = sp.cancel((r - r**m) / d)
    B = sp.cancel((r - 1) / d)
    C = sp.cancel((r**m - r**(m - 1)) / d)
    E = sp.cancel((1 - r**(m - 1)) / d)
    assert sp.cancel(A - r * E) == 0
    assert sp.cancel(C - r ** (m - 1) * B) == 0
    assert sp.cancel(B * E / (A * C) - r ** (-m)) == 0

    # The two W-roots have sum p and product q. Newton sums of their
    # reciprocals evaluate the symmetric trace without selecting a root.
    p = sp.cancel((a**2 - A * E - B * C) / (A * C))
    q = r ** (-m)
    inverse_power_sums = [sp.Integer(2), sp.cancel(p / q)]
    for j in range(2, m):
        inverse_power_sums.append(
            sp.cancel((p / q) * inverse_power_sums[-1] - inverse_power_sums[-2] / q)
        )
    trace = A**m * p + 2 * m * A ** (m - 1) * B
    for j in range(1, m):
        trace += (
            comb(m, m - 1 - j)
            * A ** (m - 1 - j)
            * B ** (j + 1)
            * inverse_power_sums[j]
        )
    return sp.cancel(trace / a**m)


def exact_checks(m):
    R = build_ratio_map(m)
    numerator, denominator = sp.fraction(R)
    expected_denominator = r ** (m - 1) * sum(r**j for j in range(m - 1)) ** (m - 1)
    scale = sp.cancel(denominator / expected_denominator)
    assert scale.is_Rational and scale != 0
    degree = m * (m - 1)
    assert sp.degree(numerator, r) == degree
    assert sp.degree(numerator, r) - sp.degree(denominator, r) == m - 1
    assert sp.cancel(R - R.subs(r, 1 / r)) == 0

    derivative_numerator = sp.together(sp.diff(R, r)).as_numer_denom()[0]
    candidates = (sp.Rational(j, degree + 1) - 1 for j in range(1, 2 * degree + 1))
    c = next(
        candidate for candidate in candidates
        if sp.gcd(
            sp.Poly(derivative_numerator, r),
            sp.Poly(numerator - candidate * denominator, r),
        ).degree() == 0
    )
    u, v = c - sp.Rational(1, 2), c + sp.Rational(1, 2)
    h_numerator = sp.expand((numerator - u * denominator) ** 2)
    h_denominator = sp.expand(
        h_numerator + (numerator - v * denominator) ** 2
    )
    assert sp.gcd(sp.Poly(h_numerator, r), sp.Poly(h_denominator, r)).degree() == 0
    assert max(sp.degree(h_numerator, r), sp.degree(h_denominator, r)) == 2 * degree
    print(f"m={m}: exact denominator, degree, inversion, regular c={c}, composition PASS")
    return R


def numeric_checks(m, R):
    mp.mp.dps = 75
    evaluate = sp.lambdify(r, R, "mpmath")
    count = 0
    for phi in (".071", ".319", ".533", ".821", "1.271"):
        s = mp.e ** (1j * mp.mpf(phi))
        coefficients = [mp.mpc(0)] * (m + 1)
        coefficients[0] = coefficients[-1] = 1
        coefficients[1] = s / 2
        coefficients[-2] = 1 / (2 * s)
        roots = mp.polyroots(coefficients, maxsteps=300, error=False)
        assert max(abs(abs(z) - 1) for z in roots) < mp.mpf("1e-60")
        target = s**m + s**(-m)
        for i in range(m):
            for j in range(m):
                if i == j:
                    continue
                assert abs(evaluate(roots[i] / roots[j]) - target) < mp.mpf("1e-40")
                count += 1
    print(f"m={m}: {count} 75-digit ordered root-ratio identities PASS")


def main():
    total = 0
    for m in range(3, 8):
        R = exact_checks(m)
        numeric_checks(m, R)
        total += m * (m - 1) * 5
    assert total == 550
    print("ALL INDEPENDENT ROOT-RATIO CHECKS PASS")


if __name__ == "__main__":
    main()
