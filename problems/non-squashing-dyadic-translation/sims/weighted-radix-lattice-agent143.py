#!/usr/bin/env python3
"""Exact diagnostics for weighted radix block modules.

Uses integer arithmetic throughout. Hermite normal form computes the
lattice index without enumerating minors. For the uniform-g examples,
a separate recursive Bezout certificate explicitly reconstructs every
proposed basis vector from the literal block rows.
"""
from functools import reduce
from math import gcd, prod
import json

from sympy import Matrix, diag
from sympy.matrices.normalforms import hermite_normal_form


def lowest_digit(n, b):
    level = 0
    while n % b == 0:
        n //= b
        level += 1
    return level, n % b


def radix_weight(b, rule):
    return lambda n: rule(*lowest_digit(n, b))


def poly_add_scaled_shift(left, right, scale, shift=1):
    out = list(left) + [0] * max(0, len(right) + shift - len(left))
    for j, value in enumerate(right):
        out[j + shift] += scale * value
    while len(out) > 1 and out[-1] == 0:
        out.pop()
    return out


def literal_polynomials(b, weight, stop):
    rows = [[1]]
    for n in range(1, stop + 1):
        wn = weight(n)
        assert isinstance(wn, int) and wn > 0
        rows.append(poly_add_scaled_shift(rows[-1], rows[n // b], wn))
    return rows


def block_coordinates(b, weight, a, m):
    if m == 0:
        return [[1]]
    previous = block_coordinates(b, weight, a, m - 1)
    base = a * b**m
    out = [[1] + [0] * m]
    for r in range(1, b**m):
        delta = [0] + [weight(base + r) * x for x in previous[r // b]]
        out.append([x + y for x, y in zip(out[-1], delta)])
    return out


def coordinates_from_polynomial(polynomial, kernels):
    residual = list(polynomial)
    answer = []
    for degree, kernel in enumerate(kernels):
        coefficient = residual[degree] if degree < len(residual) else 0
        answer.append(coefficient)
        residual = poly_add_scaled_shift(residual, kernel, -coefficient, shift=0)
    assert all(x == 0 for x in residual)
    return answer


def extended_gcd(a, b):
    old_r, r = a, b
    old_s, s = 1, 0
    old_t, t = 0, 1
    while r:
        quotient = old_r // r
        old_r, r = r, old_r - quotient*r
        old_s, s = s, old_s - quotient*s
        old_t, t = t, old_t - quotient*t
    return old_r, old_s, old_t


def bezout(values):
    current = 0
    coefficients = []
    for value in values:
        new_gcd, left, right = extended_gcd(current, value)
        coefficients = [left*c for c in coefficients] + [right]
        current = new_gcd
    assert sum(c*w for c, w in zip(coefficients, values)) == current
    return current, coefficients


def basis_certificate(b, weight, a, m, g):
    if m == 0:
        return [[1]]
    previous = basis_certificate(b, weight, a, m - 1, g)
    width = b**m
    base = a * width
    root = [0] * width
    root[0] = 1
    output = [root]
    for old_basis_row in previous:
        new_basis_row = [0] * width
        for q, coefficient in enumerate(old_basis_row):
            if coefficient == 0:
                continue
            weights = [weight(base + b*q+d) for d in range(1, b)]
            group_gcd, multipliers = bezout(weights)
            assert group_gcd == g
            for d, multiplier in zip(range(1, b), multipliers):
                r = b*q+d
                new_basis_row[r] += coefficient * multiplier
                new_basis_row[r-1] -= coefficient * multiplier
        output.append(new_basis_row)
    return output


def grouped_gcds(b, weight, a, m):
    if m == 0:
        return []
    base = a*b**m
    out = []
    for q in range(b**(m-1)):
        offsets = range(1, b) if q == 0 else range(b)
        out.append(reduce(gcd, (weight(base+b*q+d) for d in offsets)))
    return out


def audit(name, b, weight, a, m, uniform_g=True, prefix_invariant=True):
    size = b**m
    base = a*size
    polynomials = literal_polynomials(b, weight, base+size-1)
    kernels = [[0]*i + polynomials[a*b**(m-i)] for i in range(m+1)]
    direct = [coordinates_from_polynomial(polynomials[base+r], kernels)
              for r in range(size)]
    recursive = block_coordinates(b, weight, a, m)
    assert direct == recursive

    generator_rows = Matrix(direct)
    hnf = hermite_normal_form(generator_rows.T)
    assert hnf.shape == (m+1, m+1)
    full_index = abs(int(hnf.det()))

    # Project onto the first m+1 ordinary polynomial coefficients.
    coefficient_rows = [[(polynomials[base+r][j]
                          if j < len(polynomials[base+r]) else 0)
                         for j in range(m+1)] for r in range(size)]
    coefficient_hnf = hermite_normal_form(Matrix(coefficient_rows).T)
    assert abs(int(coefficient_hnf.det())) == full_index

    sample_offsets = [0] + [b**t for t in range(m)]
    sample_det = abs(int(Matrix([direct[r] for r in sample_offsets]).det()))
    g = reduce(gcd, (weight(d) for d in range(1, b)))
    output = {
        "name": name, "b": b, "a": a, "m": m, "g": g,
        "rows": size, "rank": m+1,
        "grouped_gcds": grouped_gcds(b, weight, a, m),
        "coordinate_hnf": [[int(x) for x in row] for row in hnf.tolist()],
        "full_index": full_index,
        "sample_offsets": sample_offsets,
        "sample_index": sample_det,
        "full_polynomial_coordinate_reconstruction": "PASS",
        "first_coefficients_index": "PASS",
    }

    if uniform_g:
        assert all(weight(n) % g == 0 for n in range(1, base+size))
        assert all(reduce(gcd, (weight(b*q+d) for d in range(1, b))) == g
                   for q in range((base+size-1)//b + 1))
        expected_basis = diag(*[g**i for i in range(m+1)])
        assert hnf == expected_basis
        assert full_index == g**(m*(m+1)//2)
        certificate = basis_certificate(b, weight, a, m, g)
        assert Matrix(certificate) * generator_rows == expected_basis
        assert all(row[i] % g**i == 0 for row in direct for i in range(m+1))
        output["integer_basis_reconstruction"] = "PASS"
        output["largest_bezout_certificate_coefficient"] = max(
            abs(c) for row in certificate for c in row)
        output["predicted_full_index"] = g**(m*(m+1)//2)

    if prefix_invariant:
        assert all(weight(base+r) == weight(r) for r in range(1, size))
        assert all(direct[r] == [(polynomials[r][j] if j < len(polynomials[r]) else 0)
                                 for j in range(m+1)] for r in range(size))
        expected_sample = prod(weight(b**t)**(m-t) for t in range(m))
        assert sample_det == expected_sample
        output["sample_formula"] = expected_sample
        output["coefficient_translation"] = "PASS"

    return output


def nonprefix_uniform_two(n):
    q, d = divmod(n, 3)
    if d:
        return 2*(q+d)
    return 2*(q*q+1)


def main():
    examples = [
        audit("ternary_coprime_nonconstant", 3,
              radix_weight(3, lambda t, d: 2*t+d+1), 4, 4),
        audit("quaternary_g2_nonconstant", 4,
              radix_weight(4, lambda t, d: 2*(t+d)), 2, 4),
        audit("binary_g3_nonconstant", 2,
              radix_weight(2, lambda t, d: 3*(t+1)), 3, 4),
        audit("quinary_g6_nonconstant", 5,
              radix_weight(5, lambda t, d: 6*(t*t+d+1)), 2, 3),
        audit("nonprefix_uniform_g2", 3,
              nonprefix_uniform_two, 2, 3, prefix_invariant=False),
        audit("divisibility_counterexample", 2,
              radix_weight(2, lambda t, d: 3 if t == 1 else 2), 1, 2,
              uniform_g=False),
        audit("m_zero_endpoint", 3,
              radix_weight(3, lambda t, d: 2*t+d+1), 2, 0),
    ]
    bad = examples[-2]
    assert bad["full_index"] == 4 and bad["sample_index"] == 12
    assert nonprefix_uniform_two(4) != nonprefix_uniform_two(1)
    print(json.dumps({"status": "PASS", "cases": examples}, indent=2))


if __name__ == "__main__":
    main()
