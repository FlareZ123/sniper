#!/usr/bin/env python3
"""Independent exact verifier for the frozen Agent25 four-row certificate.

The author module supplies only the finite witness (pivot labels and Newton
coefficients).  This verifier does not call its matrix, polynomial arithmetic,
identity checker, or boundary checker.  It expands the witness in a separate
three-variable rational polynomial ring and proves the full cleared identities
coefficient by coefficient.  Finite combinatorial checks are diagnostics; the
all-n proof is the polynomial identities plus the analytic argument in the
review.  No external packages are required.
"""
from __future__ import annotations

import argparse
import contextlib
from fractions import Fraction
from functools import lru_cache
import hashlib
import importlib.util
import io
import json
from math import comb, factorial
from pathlib import Path
from time import perf_counter

HERE = Path(__file__).resolve().parent
AUTHOR_BLOB = "7ac005f25372ba3e2eeb949eed4edf2f0795940d"
MANUSCRIPT_BLOB = "6d6db040e2036786e50327e27a0c026befdbfb65"
ZERO = (0, 0, 0)  # exponents of n, k, l


def blob(path):
    raw = Path(path).read_bytes()
    return hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\0" + raw).hexdigest()


def scalar(value):
    return {} if not value else {ZERO: Fraction(value)}


def linear(constant=0, n=0, k=0, l=0):
    return {e: Fraction(v) for e, v in
            [(ZERO, constant), ((1, 0, 0), n), ((0, 1, 0), k), ((0, 0, 1), l)] if v}


def plus(*polynomials):
    answer = {}
    for polynomial in polynomials:
        for exponent, coefficient in polynomial.items():
            answer[exponent] = answer.get(exponent, 0) + coefficient
    return {e: c for e, c in answer.items() if c}


def times(*polynomials):
    answer = scalar(1)
    for polynomial in polynomials:
        product = {}
        for a, ca in answer.items():
            for b, cb in polynomial.items():
                e = tuple(x + y for x, y in zip(a, b))
                product[e] = product.get(e, 0) + ca * cb
        answer = {e: c for e, c in product.items() if c}
    return answer


def negative(polynomial):
    return {e: -c for e, c in polynomial.items()}


def shift(polynomial, axis, distance):
    answer = {}
    for exponent, coefficient in polynomial.items():
        power = exponent[axis]
        for new_power in range(power + 1):
            new_exponent = list(exponent)
            new_exponent[axis] = new_power
            new_exponent = tuple(new_exponent)
            value = coefficient * comb(power, new_power) * distance ** (power - new_power)
            answer[new_exponent] = answer.get(new_exponent, 0) + value
    return {e: c for e, c in answer.items() if c}


def exchange(polynomial):
    return {(a, c, b): value for (a, b, c), value in polynomial.items()}


def specialize(polynomial, point):
    answer = {}
    for (a, b, c), value in polynomial.items():
        if point == "upper":
            key = (a + b + c, 0, 0)
        elif point == "lower":
            if c:
                continue
            key = (a, 0, 0)
        else:
            raise ValueError(point)
        answer[key] = answer.get(key, 0) + value
    return {e: c for e, c in answer.items() if c}


def degrees(polynomial):
    return {"n": max((e[0] for e in polynomial), default=-1),
            "k_l_total": max((e[1] + e[2] for e in polynomial), default=-1),
            "monomials": len(polynomial)}


def integer_value(polynomial, n, k=0, l=0):
    return sum(c * n ** a * k ** b * l ** d for (a, b, d), c in polynomial.items())


def claim_polynomials():
    N = lambda offset=0, coefficient=1: linear(offset, n=coefficient)
    p0_base = times(scalar(-64), N(-1, 2), N(1, 2), N(-1, 4), N(1, 4),
                    N(3, 4), N(5, 4), plus(times(scalar(7), N(), N()), N(6, 14)))
    P0 = times(p0_base, N(-1, 2))
    quintic = {(5, 0, 0): Fraction(364), (4, 0, 0): Fraction(84),
               (3, 0, 0): Fraction(-1025), (2, 0, 0): Fraction(-534),
               (1, 0, 0): Fraction(157), ZERO: Fraction(54)}
    p1_base = times(scalar(-8), N(1), N(3, 4), N(5, 4), quintic)
    P1 = times(p1_base, N(1, 2))
    P2 = times(scalar(3), N(1), N(3, 2), N(4, 3), N(5, 3),
               plus(times(scalar(7), N(), N()), scalar(-1)), N(2), N(2), N(2))
    normalized = [times(p0_base, N(), N(1), N(1), N(2), N(3, 2)),
                  times(p1_base, N(1), N(2), N(3, 2)), P2]
    L = {}
    for i, prefactor in enumerate(normalized):
        factors = [prefactor, linear(k=1, l=-1), linear(k=1, l=-1)]
        for j in range(2 * i):
            factors += [linear(j, n=2, k=1, l=1), linear(j, n=2, k=-1, l=-1)]
        for axis in ("k", "l"):
            for j in range(2 - i):
                factors.append(linear(-j, n=1, **{axis: -1}))
            for j in range(4):
                if j not in (i, i + 1):
                    factors.append(linear(j - 1, n=1, **{axis: 1}))
        L = plus(L, times(*factors))
    A = times(linear(n=2, k=1, l=1), linear(n=1, k=-1),
              linear(-1, n=1, k=1), linear(k=1, l=1))
    B = times(linear(k=1), linear(n=2, k=-1, l=-1),
              linear(2, n=1, k=1), linear(k=1, l=1))
    C = times(linear(n=1, k=-1), linear(l=1),
              linear(-1, n=1, k=1), linear(2, n=1, l=1))
    D = times(linear(k=1), linear(n=1, l=-1),
              linear(2, n=1, k=1), linear(-1, n=1, l=1))
    denominator = times(N(), N(-1), N(1), N(1), N(2), N(2), *[N(3)] * 8)
    return (P0, P1, P2), L, (A, B, C, D), denominator


def witness():
    author_path = HERE / "telescope.py"
    assert blob(author_path) == AUTHOR_BLOB, "Author certificate pin changed"
    manuscript = HERE.parent / "README.md"
    if blob(manuscript) != MANUSCRIPT_BLOB:
        manuscript = HERE.parent / "reviewed-original-readme.md"
    assert blob(manuscript) == MANUSCRIPT_BLOB, "Frozen manuscript pin changed"
    spec = importlib.util.spec_from_file_location("frozen_witness_factory", author_path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    log = io.StringIO()
    with contextlib.redirect_stdout(log):
        rows, columns, coefficients = module.build()
    # Treat output as an untrusted finite witness; all identities are checked below.
    basis = [(a, total - a) for total in range(12) for a in range(total + 1)]
    numerator_u, numerator_v = {}, {}
    newton = scalar(1)
    for degree, vector in enumerate(coefficients):
        if degree:
            newton = times(newton, linear(-(degree + 1), n=1), scalar(Fraction(1, degree)))
        for column, coefficient in zip(columns, vector):
            a, b = basis[column % len(basis)]
            term = {(i, j + a, k + b): value * coefficient for (i, j, k), value in newton.items()
                    if value * coefficient}
            if column < len(basis):
                numerator_u = plus(numerator_u, term)
            else:
                numerator_v = plus(numerator_v, term)
    return numerator_u, numerator_v, {
        "author_build_log": log.getvalue().splitlines(), "pivot_rows": rows,
        "pivot_columns": columns, "newton_coefficients":
        [[[c.numerator, c.denominator] for c in row] for row in coefficients]}


def verify_polynomials(U, V):
    (P0, P1, P2), L, (A, B, C, D), denominator = claim_polynomials()
    unsymmetric = plus(times(A, shift(U, 1, 1)), negative(times(B, U)),
                       times(C, shift(shift(V, 1, 1), 2, -1)), negative(times(D, V)))
    cleared_L = times(denominator, L)
    difference = plus(unsymmetric, exchange(unsymmetric), negative(cleared_L))
    assert not difference, ("Full coefficient identity failed", next(iter(difference.items())))
    assert not specialize(U, "upper"), "Upper boundary polynomial failed"
    N = lambda offset=0, coefficient=1: linear(offset, n=coefficient)
    Q = times(N(1), N(1), N(2), N(2))
    flux_numerator = times(N(-1, 2), N(-1, 2), N(3), N(0, 2))
    flux_denominator = times(N(), N(2), N(1), N(1), N(3, 2),
                             *[N(j) for j in range(4)], *[N(j) for j in range(-1, 3)])
    catalan_numerator = plus(times(P0, Q),
                             times(scalar(4), P1, N(-1, 2), N(-1, 2), N(2), N(2)),
                             times(scalar(16), P2, N(-1, 2), N(-1, 2), N(1, 2), N(1, 2)))
    lower_left = times(specialize(U, "lower"), flux_numerator, Q)
    lower_right = times(denominator, flux_denominator, catalan_numerator)
    assert not plus(lower_left, negative(lower_right)), "Lower boundary polynomial failed"
    Rn = times(scalar(-8), N(), N(1, 2), N(-1, 4), N(1, 4))
    Rd = times(scalar(3), N(-1), N(1), N(1, 3), N(2, 3))
    Rn1, Rd1 = shift(Rn, 0, 1), shift(Rd, 0, 1)
    Tn = times(scalar(-3), N(-1), N(-1, 2), N(-1, 2), N(1, 3), N(2, 3),
               plus(times(scalar(7), N(), N()), N(6, 14)))
    Td = times(N(1), N(2), N(2), N(3, 2), N(3, 2),
               plus(times(scalar(7), N(), N()), scalar(-1)))
    assert not plus(times(P0, Rd, Rd1), times(P1, Rn, Rd1), times(P2, Rn, Rn1))
    assert not plus(times(P2, Rn, Rn1, Tn), negative(times(P0, Rd, Rd1, Td)))
    return {"full_coefficient_identity": "PASS", "upper_boundary_identity": "PASS",
            "lower_boundary_identity": "PASS", "formula_rational_identities": "PASS",
            "numerator_U": degrees(U), "numerator_V": degrees(V),
            "L": degrees(L), "d_times_L": degrees(cleared_L),
            "lower_cross_products": {"left": degrees(lower_left), "right": degrees(lower_right)},
            "residual_monomials": len(difference)}


def catalan(n):
    return comb(2 * n, n) // (n + 1)


def W(n, k, l):
    if k == l or min(k, l) < 0 or max(k, l) > n - 2:
        return Fraction(0)
    s = k + l
    value = Fraction(factorial(2 * n - 1 + s) * factorial(2 * n - 1 - s) * (k - l) ** 2,
                     factorial(n) * factorial(n - 1) * (2 * n - 1) * s)
    for x in (k, l):
        value /= factorial(x) * factorial(n - 2 - x) * (n + x - 1) * (n + x)
    return value


def poset_count(n):
    @lru_cache(None)
    def extensions(state):
        if all(x == n for x in state):
            return 1
        total = 0
        for row, used in enumerate(state):
            if used == n:
                continue
            new_length = used + 1
            if row and state[row - 1] < min(n, new_length + 1):
                continue
            successor = list(state)
            successor[row] += 1
            total += extensions(tuple(successor))
        return total
    return extensions((0, 0, 0, 0))


def rising(x, length):
    value = Fraction(1)
    for i in range(length):
        value *= x + i
    return value


def formula(n):
    h = Fraction((-64) ** n * (n - 1), 4 * factorial(3 * n))
    h *= rising(Fraction(-1, 2), 2 * n) * rising(Fraction(1, 2), n)
    S = Fraction(-1)
    for k in range(2, n):
        t = Fraction(3 * (-4) ** k * (7 * k * k - 1),
                     (k - 1) * k * (k + 1) ** 2 * (2 * k - 1) ** 2 * (2 * k + 1) ** 3)
        t *= comb(3 * k, 2 * k) * rising(Fraction(3, 2), k) / factorial(k)
        S += t
    return h * S


def diagnostic_checks():
    values = {}
    for n in range(2, 21):
        double_sum = Fraction(catalan(n - 1) ** 2)
        double_sum += sum(W(n, k, l) for k in range(n - 1) for l in range(k))
        independent_poset = poset_count(n)
        closed_form = formula(n)
        assert double_sum == independent_poset == closed_form, (n, double_sum, independent_poset, closed_form)
        values[n] = independent_poset
    P, L, (A, B, C, D), _ = claim_polynomials()
    for n in range(2, 19):
        assert sum(integer_value(p, n) * values[n + i] for i, p in enumerate(P)) == 0
    # Pointwise normalization, including zero support at k=n-1,n or l=n-1,n.
    normalized_points = 0
    shift_pairs = 0
    def g(n, k, l):
        s = k + l
        denominator = factorial(k) * factorial(l) * factorial(n-k) * factorial(n-l) * s
        for x in (k, l):
            for j in range(4):
                denominator *= n + x - 1 + j
        return Fraction(factorial(2*n-1+s) * factorial(2*n-1-s), denominator)
    for n in range(2, 11):
        H = factorial(n+2) * factorial(n+1) * (2*n+3)
        for k in range(n+1):
            for l in range(n+1):
                if not 1 <= k+l <= 2*n-1:
                    continue
                left = g(n,k,l) * integer_value(L,n,k,l)
                right = H * sum(integer_value(p,n) * W(n+i,k,l) for i,p in enumerate(P))
                assert left == right, ("normalization",n,k,l)
                normalized_points += 1
                if k+1 <= n and k+l+1 <= 2*n-1:
                    assert g(n,k,l)*integer_value(A,n,k,l) == g(n,k+1,l)*integer_value(B,n,k+1,l)
                    shift_pairs += 1
                if k+1 <= n and l >= 1:
                    assert g(n,k,l)*integer_value(C,n,k,l) == g(n,k+1,l-1)*integer_value(D,n,k+1,l-1)
                    shift_pairs += 1
    return {"finite_checks_role": "Diagnostic only; no all-n conclusion from sequence fitting",
            "three_way_count_comparison_n": [2,20], "recurrence_diagnostic_n": [2,18],
            "values": values, "factorial_normalization_points": normalized_points,
            "interior_flux_shift_pairs": shift_pairs}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, default=HERE.parent / "im-results/independent-b-agent79.json")
    parser.add_argument("--witness-output", type=Path,
                        default=HERE.parent / "im-results/telescope-witness-agent79.json")
    args = parser.parse_args()
    started = perf_counter()
    U, V, finite_witness = witness()
    print("Finite witness reconstructed; expanding independent exact identities", flush=True)
    results = verify_polynomials(U, V)
    print("Full polynomial and boundary identities proved; checking counting diagnostics", flush=True)
    diagnostics = diagnostic_checks()
    report = {"verdict": "PASS", "identity": "Agent79 (same persistent identity as B review)",
              "manuscript_blob": MANUSCRIPT_BLOB, "author_certificate_blob": AUTHOR_BLOB,
              "verifier_git_blob": blob(__file__), "exact_checks": results,
              "diagnostics": diagnostics, "elapsed_seconds": round(perf_counter()-started,3)}
    for path, data in [(args.output, report), (args.witness_output, finite_witness)]:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(json.dumps(data, indent=2, sort_keys=True)+"\n")
    print(json.dumps(report, indent=2, sort_keys=True), flush=True)


if __name__ == "__main__":
    main()
