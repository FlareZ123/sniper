#!/usr/bin/env python3
"""Exact endpoint-Bernstein necessary-condition test for dense FKM, d=9,m=145.

A shift word W(t)=prod_i(t+s_i), 0<=s_i<=C, has even degree N=4m.
With Q(u)=W(-m-u), u0=C-m, and q_j=[x^j]Q(u0+x),
  (1-y)^N Q(C/(1-y)-m) = sum_j q_j C^j y^j (1-y)^(N-j).
Thus its degree-N Bernstein coefficients are C^j*q_j/binom(N,j), all
nonnegative because Q(u0+x)=prod_i(C-s_i+x). Nonnegative sums inherit this.
The converse is not asserted: this is a necessary cone condition only.
"""
from fractions import Fraction
from math import comb, factorial
import sympy as sp
import terminal_phase81 as phase

u = sp.Symbol("u")


def exact_order_polynomial(d: int, m: int) -> sp.Poly:
    cleared, denominator = phase.cleared(d, m)
    central = sp.Poly(
        sp.prod(u + j for j in range(1, m + 1)), u, domain=sp.QQ
    ).mul_ground(sp.Rational(1, factorial(m)))
    return ((central ** 4) * cleared).exquo(denominator)


def check_word_transform() -> None:
    y = sp.Symbol("y")
    shifts = [0, 2, 4, 4, 1, 3]
    C, m, N = 4, 2, len(shifts)
    Q = sp.Poly(sp.prod(m + u - s for s in shifts), u, domain=sp.QQ)
    u0 = C - m
    q = Q.shift(u0)
    bernstein = [
        sp.Rational(C**j) * q.nth(j) / comb(N, j)
        for j in range(N + 1)
    ]
    lhs = sp.Poly(
        sp.cancel((1-y)**N * Q.as_expr().subs(u, C/(1-y)-m)),
        y, domain=sp.QQ
    )
    rhs = sp.Poly(sum(
        comb(N, j) * bernstein[j] * y**j * (1-y)**(N-j)
        for j in range(N + 1)
    ), y, domain=sp.QQ)
    assert lhs == rhs
    assert all(v >= 0 for v in bernstein)


def main() -> None:
    check_word_transform()
    d, m, N = 9, 145, 580
    omega = exact_order_polynomial(d, m)
    assert omega.degree() == N

    # Pin the compact cleared-determinant formula to the literal 4x4
    # determinant at independent rational points.
    for v in (Fraction(1, 3), Fraction(1, 1), Fraction(7, 4), Fraction(9, 2)):
        literal, _ = phase.original_det(d, m, v)
        assert omega.eval(sp.Rational(v.numerator, v.denominator)) == sp.Rational(
            literal.numerator, literal.denominator
        )

    at_146 = omega.shift(146 - m)
    negative = [j for j in range(N + 1) if at_146.nth(j) < 0]
    assert negative == [2]
    expected = sp.Rational(
        -2644589837415203031042586327985774667449231653824018527533023198959474900230592165436069133616656792452631467385107800396997908130979788599,
        24616201952933010926977107895933832013990633506469209623731584760606556417352544884224607467762467051084642391942832833084883424000000,
    )
    assert at_146.nth(2) == expected

    at_147 = omega.shift(147 - m)
    taylor = [at_147.nth(j) for j in range(N + 1)]
    assert len(taylor) == 581 and all(v > 0 for v in taylor)
    bernstein = [
        sp.Rational(147**j) * taylor[j] / comb(N, j)
        for j in range(N + 1)
    ]
    assert all(v > 0 for v in bernstein)

    print("Exact literal determinant checks: 4/4 PASS")
    print("C=146: exactly one negative Taylor/Bernstein coefficient, j=2")
    print("C=147: all 581 Taylor/Bernstein coefficients strictly positive")
    print("Endpoint Bernstein hierarchy: PASS; no stronger d=9,m=145 bound")


if __name__ == "__main__":
    main()
