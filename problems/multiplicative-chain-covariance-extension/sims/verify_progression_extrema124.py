#!/usr/bin/env python3
"""Exact supporting checks for the longer-progression covariance manuscript.

These checks do not replace the analytic all-order proofs or constitute
independent review, novelty verification, or end-to-end formalization.
"""

from __future__ import annotations

import json

import sympy as sp


def zero(value, label):
    reduced = sp.simplify(sp.expand_complex(value))
    if reduced != 0:
        raise AssertionError(f"{label}: {reduced}")


def require(value, label):
    if not bool(value):
        raise AssertionError(label)


def squared_modulus_polynomial(coefficients, x):
    autocorrelation = [
        sum(coefficients[j] * coefficients[j + h] for j in range(len(coefficients) - h))
        for h in range(len(coefficients))
    ]
    return sp.expand(autocorrelation[0] + 2 * sum(
        autocorrelation[h] * sp.chebyshevt(h, x) for h in range(1, len(coefficients))
    ))


def root_average(exponent, n):
    # Average of (-exp(2*pi*i*j/n))^exponent over j=0,...,n-1.
    if exponent % n:
        return 0
    return 1 if exponent % 2 == 0 else -1


def main():
    x, t, s = sp.symbols("x t s", real=True)
    rt2, rt3 = sp.sqrt(2), sp.sqrt(3)
    cubic = [(2 + rt2) / 8, (2 + 3 * rt2) / 8, (2 - 3 * rt2) / 8, (2 - rt2) / 8]
    gauge = (1 + rt2) / 2
    zero(1 - squared_modulus_polynomial(cubic, x) - (1 - x) * x**2 / 4, "cubic modulus identity")
    zero(cubic[0] + cubic[1] - gauge, "cubic coefficient objective")

    atoms = [(sp.Integer(1), sp.Rational(1, 2)), (sp.I, (1 - sp.I) / 4), (-sp.I, (1 + sp.I) / 4)]
    zero(sum(sp.Abs(weight) for _, weight in atoms) - gauge, "three-atom total variation")
    shifted_moment_checks = 0
    for r in range(3):
        degree = r + 3
        for ell in range(degree + 1):
            moment = sum(weight * z ** (ell - r) for z, weight in atoms)
            target = 1 if ell in (r, r + 1) else 0
            zero(moment - target, "shifted representing moment")
            shifted_moment_checks += 1
        # Multiplication by z^r shifts the two desired cubic coefficients.
        coefficients = [sp.Integer(0)] * r + cubic
        zero(coefficients[r] + coefficients[r + 1] - gauge, "shifted objective")
        zero(squared_modulus_polynomial(coefficients, x) - squared_modulus_polynomial(cubic, x), "monomial norm invariance")

    # Small-order Hermite extremizers from the analytic construction.
    f2 = x
    f3 = rt3 * x - 4 * x**3 / (3 * rt3)
    f4 = (1 + rt2) * x + (rt2 - 4) * x**3 + (4 - 2 * rt2) * x**5
    zero(1 - f3 - (2 * x - rt3) ** 2 * (x + rt3) / (3 * rt3), "F3 upper-bound factorization")
    zero(1 - f4 - (4 - 2 * rt2) * (1 - x) * (x - 1 / rt2) ** 2 *
         (x**2 + (1 + rt2) * x + 1 + 1 / rt2), "F4 upper-bound factorization")
    zero(f2.subs(x, 1) - 1, "F2 contact")
    zero(f3.subs(x, rt3 / 2) - 1, "F3 contact")
    zero(sp.diff(f3, x).subs(x, rt3 / 2), "F3 tangent contact")
    zero(f4.subs(x, 1 / rt2) - 1, "F4 interior contact")
    zero(sp.diff(f4, x).subs(x, 1 / rt2), "F4 tangent contact")
    zero(f4.subs(x, 1) - 1, "F4 endpoint contact")

    # The coefficient of T1(x) in the odd Chebyshev expansion equals the
    # targeted middle-coefficient functional after palindromic conversion.
    first_coefficients = []
    for n, f, expected in [(2, f2, 1), (3, f3, 2 / rt3), (4, f4, gauge)]:
        degree = 2 * n - 3
        odd_degrees = list(range(1, degree + 1, 2))
        variables = sp.symbols(f"a0:{len(odd_degrees)}")
        expression = sp.Poly(f - sum(a * sp.chebyshevt(k, x) for a, k in zip(variables, odd_degrees)), x)
        solution = sp.solve(expression.all_coeffs(), variables, dict=True)
        require(len(solution) == 1, "unique Chebyshev expansion")
        first = sp.simplify(solution[0][variables[0]])
        zero(first - expected, "exact middle coefficient norm")
        first_coefficients.append({"n": n, "norm": str(first)})

    root_moment_checks = 0
    for n in range(2, 33):
        r, degree = n - 2, 2 * n - 3
        for ell in range(degree + 1):
            moment = root_average(ell - r, n) + root_average(ell - r - 1, n)
            require(moment == (1 if ell in (r, r + 1) else 0), "central root-of-unity moment")
            root_moment_checks += 1

    tv_checks = []
    for n in range(2, 7):
        sine_sum = sum(sp.sin(sp.pi * j / n) for j in range(1, n))
        zero(sine_sum - sp.cot(sp.pi / (2 * n)), "finite exact variation sum")
        norm = sp.simplify(sp.Rational(2, n) * sine_sum)
        tv_checks.append({"n": n, "norm": str(norm), "threshold": str(sp.simplify(1 / (2 * norm)))})

    # Verify polynomiality and degree of the integral interpolant's integrand
    # for several n, entirely in polynomial rings over the rational field.
    integrand_checks = 0
    ratio_grid_checks = 0
    for n in range(2, 13):
        cheb = sp.chebyshevt(n, x) if n % 2 else sp.chebyshevu(n - 1, x)
        even_polynomial = sp.Poly(sp.cancel(cheb / x), x)
        require(all(power[0] % 2 == 0 for power, _ in even_polynomial.terms()), "even Chebyshev quotient")
        w = sum(coefficient * t ** (power[0] // 2) for power, coefficient in even_polynomial.terms())
        omega = sp.expand(w * w * (1 if n % 2 else t - 1))
        require(sp.degree(omega, t) == n - 1, "Omega degree")
        omega_negative = omega.subs(t, -s)
        quotient, remainder = sp.div(omega_negative - omega, t + s, t)
        zero(remainder, "integrand numerator divisibility")
        require(sp.degree(quotient, t) <= n - 2, "integrand polynomial degree")
        integrand_checks += 1
        for tv in [sp.Rational(j, 8) for j in range(9)]:
            for sv in [sp.Rational(1, 8), sp.Rational(1, 2), sp.Integer(1), sp.Integer(3)]:
                ratio = sp.cancel(omega.subs(t, tv) / omega.subs(t, -sv))
                require(0 <= ratio <= 1, "finite rational Omega-ratio check")
                ratio_grid_checks += 1

    print(json.dumps({
        "status": "PASS",
        "sympy_version": sp.__version__,
        "scope": "Exact supporting algebra and finite samples; the all-order and limiting claims are analytic manuscript proofs.",
        "cubic_modulus_identity": "exact",
        "three_atom_variation": str(gauge),
        "shifted_moment_checks": shifted_moment_checks,
        "small_hermite_norms": first_coefficients,
        "central_root_moment_checks": root_moment_checks,
        "small_exact_variation_sums": tv_checks,
        "integrand_polynomial_checks": integrand_checks,
        "finite_rational_ratio_checks": ratio_grid_checks,
    }, indent=2))


if __name__ == "__main__":
    main()
