#!/usr/bin/env python3
"""Bounded exact checks of the weighted Stern companion theorem.

Run with Python 3 and SymPy.  All computations are symbolic over QQ[t] or in
an exact number field; no floating-point tolerance is used.  The bounds are
the requested r <= 8 for determinants and r <= 6 for kernels and Smith forms.
This is an author-team check, not an independent-identity review.
"""

from functools import lru_cache
from time import perf_counter

import sympy as sp
from sympy.matrices.normalforms import smith_normal_form
from sympy.polys.domains import QQ
from sympy.polys.matrices import DomainMatrix


t, x, y, z = sp.symbols("t x y z")
QT = QQ.poly_ring(t)


def must(statement, message):
    if not statement:
        raise AssertionError(message)


@lru_cache(None)
def source_matrix(r):
    """The literal weighted source-entry formula, not a spectral construction."""
    def entry(i, j):
        first = sp.binomial(i, j) * t ** (i - j) if j <= i else 0
        second = sp.binomial(2*r-i, j-i) * t ** (j-i) if j >= i else 0
        third = sp.binomial(2*r-i, j) * t ** (2*r-i-j)
        fourth = sp.binomial(2*r-i, r) * t ** (r-i) if j == r else 0
        return sp.expand(first + second + third - fourth)
    return sp.ImmutableMatrix(r+1, r+1, entry)


def phi(f):
    return sp.expand(f.subs(x, x+t*y) + f.subs(y, t*x+y))


def K(f):
    return sp.expand(f.subs({x: y, y: -x}, simultaneous=True))


def basis_polynomial(r, i):
    # This includes b_r = 2*x**r*y**r, as required by the source matrix.
    return x**(2*r-i)*y**i + x**i*y**(2*r-i)


def basis_coordinates(r, f):
    poly = sp.Poly(f, x, y)
    return sp.Matrix([
        sp.expand(poly.coeff_monomial(x**(2*r-i)*y**i) / (2 if i == r else 1))
        for i in range(r+1)
    ])


def gram_diagonal(r):
    return sp.diag(*[
        sp.Rational(4 if i == r else 2, sp.binomial(2*r, i))
        for i in range(r+1)
    ])


@lru_cache(None)
def S(m):
    # Independent first-kind Chebyshev implementation from SymPy.
    return sp.expand(2*sp.chebyshevt(m, t/2))


@lru_cache(None)
def trace_cyclotomic(q):
    """C_(8q) from the cyclotomic resultant, independently of the theorem's
    Chebyshev factorization. The map z -> z+z^-1 pairs inverse roots, so the
    resultant is the square of the required monic irreducible polynomial.
    """
    resultant = sp.Poly(
        sp.resultant(sp.cyclotomic_poly(8*q, z), z*z-t*z+1, z),
        t, domain=QQ,
    )
    scalar, factors = sp.factor_list(resultant)
    must(scalar == 1 and len(factors) == 1 and factors[0][1] == 2,
         f"unexpected cyclotomic resultant for q={q}: {resultant}")
    C = factors[0][0].monic()
    must(C.is_irreducible, f"C_(8q) is reducible for q={q}")
    must(C.degree() == sp.totient(4*q), f"wrong degree for q={q}")
    must(C.count_roots(-2, 2) == C.degree(),
         f"not all trace-cyclotomic roots real in (-2,2), q={q}")
    return C


def explicit_w(r, k):
    inner = sum(
        (-1)**j * sp.binomial(2*k, j) * S(abs(j-k)) * x**(2*k-j)*y**j
        for j in range(2*k+1)
    )
    return sp.expand((x*x-t*x*y+y*y)**(r-k) * inner)


def is_zero_mod(expr, modulus):
    return sp.Poly(sp.expand(expr), t, domain=QQ).rem(modulus).is_zero


def polynomial_is_zero_mod(f, modulus):
    return all(is_zero_mod(coefficient, modulus)
               for coefficient in sp.Poly(f, x, y).coeffs())


def matrix_is_zero_mod(M, modulus):
    return all(is_zero_mod(entry, modulus) for entry in M)


def matrix_equal(A, B):
    return A.shape == B.shape and all(sp.expand(a-b) == 0 for a, b in zip(A, B))


def exact_field_matrix(M, number_field):
    # Construct canonical field elements directly from polynomial remainders.
    # This avoids expression-domain minpoly reconstruction and makes the
    # embedding Q[t]/(C) -> QQ(alpha) explicit.
    modulus = sp.Poly.from_list(number_field.ext.minpoly.all_coeffs(), t, domain=QQ)
    def field_element(expr):
        reduced = sp.Poly(expr, t, domain=QQ).rem(modulus)
        return number_field([QQ.convert(c) for c in reduced.all_coeffs()])
    entries = [[field_element(expr) for expr in row] for row in M.tolist()]
    return DomainMatrix(entries, M.shape, number_field)


def monic_expression(expr):
    poly = sp.Poly(expr, t, domain=QQ)
    must(not poly.is_zero, "unexpected zero Smith entry")
    return poly.monic().as_expr()


def check_determinants():
    for r in range(9):
        M = source_matrix(r)
        actual = DomainMatrix.from_Matrix(sp.Matrix(M)).convert_to(QT).det()
        actual = sp.expand(QT.to_sympy(actual))
        expected = sp.expand((-1)**(r*(r+1)//2) * sp.prod(S(2*k) for k in range(r+1)))
        must(actual == expected, f"determinant mismatch at r={r}")

        # Direct binomial expansion checks the transpose and central basis factor.
        representation = sp.Matrix.hstack(*[
            basis_coordinates(r, phi(basis_polynomial(r, j)))
            for j in range(r+1)
        ])
        must(matrix_equal(representation, M.T), f"source-basis mismatch r={r}")
        G = gram_diagonal(r)
        must(matrix_equal(G*M.T, M*G), f"Gram conversion mismatch r={r}")

        # The independent cyclotomic construction must give the stated complete
        # determinant factorization, not just its individual vanishing roots.
        factored = sp.Integer(2) * (-1)**((r+1)//2)
        for q in range(1, r+1):
            factored *= trace_cyclotomic(q).as_expr() ** ((r+q)//(2*q))
        must(sp.expand(factored) == actual, f"irreducible-factor mismatch r={r}")
        must(M.subs(t, 0) == 2*sp.eye(r+1), f"t=0 mismatch r={r}")
        must(actual.subs(t, 2) != 0 and actual.subs(t, -2) != 0,
             f"unexpected endpoint singularity r={r}")
        print(f"det r={r}: degree={sp.degree(actual,t)}, determinant, source basis, "
              "Gram conversion, cyclotomic factors, endpoints PASS", flush=True)


def check_kernels():
    fields = {q: QQ.alg_field_from_poly(trace_cyclotomic(q), alias=f"alpha_{q}")
              for q in range(1, 7)}
    pair_count = 0
    column_count = 0
    for r in range(1, 7):
        M = source_matrix(r)
        G = gram_diagonal(r)
        # Verify the full polynomial identity before specializing. This is
        # stronger than checking zero remainders only at singular parameters.
        polynomials = {k: explicit_w(r, k) for k in range(1, r+1)}
        for k, w in polynomials.items():
            must(sp.expand(w.subs({x: y, y: x}, simultaneous=True)-w) == 0,
                 f"kernel polynomial not symmetric r={r}, k={k}")
            must(sp.expand(phi(w)-S(2*k)*K(w)) == 0,
                 f"full kernel identity failed r={r}, k={k}")

        for q in range(1, r+1):
            modulus = trace_cyclotomic(q)
            indices = [k for k in range(1, r+1) if k % q == 0 and (k//q) % 2 == 1]
            predicted_nullity = (r+q)//(2*q)
            must(len(indices) == predicted_nullity, f"index-count mismatch {r=}, {q=}")
            coefficients = sp.Matrix.hstack(*[
                basis_coordinates(r, polynomials[k]) for k in indices
            ])
            for k in indices:
                must(polynomial_is_zero_mod(phi(polynomials[k]), modulus),
                     f"Phi(w) remainder failed r={r}, q={q}, k={k}")
            must(matrix_is_zero_mod(M.T*coefficients, modulus),
                 f"transpose kernel remainder failed r={r}, q={q}")
            right_coefficients = G*coefficients
            must(matrix_is_zero_mod(M*right_coefficients, modulus),
                 f"right kernel conversion failed r={r}, q={q}")

            number_field = fields[q]
            matrix_rank = exact_field_matrix(M, number_field).rank()
            left_basis_rank = exact_field_matrix(coefficients, number_field).rank()
            right_basis_rank = exact_field_matrix(right_coefficients, number_field).rank()
            must(r+1-matrix_rank == predicted_nullity,
                 f"exact number-field nullity failed r={r}, q={q}")
            must(left_basis_rank == right_basis_rank == predicted_nullity,
                 f"kernel-basis independence failed r={r}, q={q}")
            pair_count += 1
            column_count += len(indices)
            print(f"kernel r={r}, q={q}: field degree={modulus.degree()}, "
                  f"k={indices}, nullity={predicted_nullity}; polynomial reductions, "
                  "number-field rank, both kernel bases PASS", flush=True)
    print(f"kernel coverage: {pair_count} (r,q) pairs and {column_count} basis columns; "
          "all real embeddings covered by irreducible polynomial identities", flush=True)


def check_smith():
    for r in range(7):
        M = source_matrix(r)
        actual_matrix = smith_normal_form(sp.Matrix(M), domain=QT)
        actual = [monic_expression(actual_matrix[i, i]) for i in range(r+1)]
        L = (r+1)//2
        expected = [sp.Integer(1)] * (r+1-L)
        for j in range(L, 0, -1):
            expected.append(sp.expand(sp.prod(
                trace_cyclotomic(q).as_expr() for q in range(1, r//(2*j-1)+1)
            )))
        must(actual == expected, f"Q[t] Smith mismatch r={r}: {actual} != {expected}")
        for i in range(r):
            must(sp.rem(actual[i+1], actual[i], t) == 0,
                 f"Smith divisibility failed r={r}, index={i}")
        print(f"smith r={r}: monic invariant degrees="
              f"{[sp.degree(f,t) for f in actual]} PASS", flush=True)


def main():
    start = perf_counter()
    print(f"SymPy {sp.__version__}; exact QQ[t] and algebraic-field arithmetic", flush=True)
    check_determinants()
    check_kernels()
    check_smith()
    print(f"ALL REQUESTED CHECKS PASSED in {perf_counter()-start:.3f} seconds", flush=True)


if __name__ == "__main__":
    main()
