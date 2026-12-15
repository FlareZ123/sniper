#!/usr/bin/env python3
"""Exact endpoint-Bernstein cone hierarchy for dense FKM shift words.

For N=4m, Q(u)=Omega(-m-u), u0=C-m and q_j=[x^j]Q(u0+x),
the endpoint Bernstein coefficients are b_j=C^j*q_j/binom(N,j).
For each word, r_i=C-s_i and p_i=r_i/C lie in [0,1], so
b_j=C^N*e_(N-j)(p)/binom(N,N-j). The finite-difference identity in the
companion note proves every forward difference of (b_j) is nonnegative.
"""
from fractions import Fraction
from math import comb, factorial
import sympy as sp
import terminal_phase81 as phase

u=sp.Symbol("u")


def exact_order_polynomial(d,m):
    P,R=phase.cleared(d,m)
    G=sp.Poly(sp.prod(u+j for j in range(1,m+1)),u,domain=sp.QQ).mul_ground(sp.Rational(1,factorial(m)))
    return ((G**4)*P).exquo(R)


def taylor_integer_coefficients(omega,C,m):
    N=omega.degree()
    _,integer=omega.clear_denoms(convert=True)
    return [int(integer.shift(C-m).nth(j)) for j in range(N+1)]


def check_word_transform():
    y=sp.Symbol("y")
    shifts=[0,2,4,4,1,3]
    C,m,N=4,2,len(shifts)
    Q=sp.Poly(sp.prod(m+u-s for s in shifts),u,domain=sp.QQ)
    q=Q.shift(C-m)
    b=[sp.Rational(C**j)*q.nth(j)/comb(N,j) for j in range(N+1)]
    lhs=sp.Poly(sp.cancel((1-y)**N*Q.as_expr().subs(u,C/(1-y)-m)),y,domain=sp.QQ)
    rhs=sp.Poly(sum(comb(N,j)*b[j]*y**j*(1-y)**(N-j) for j in range(N+1)),y,domain=sp.QQ)
    assert lhs==rhs and all(v>=0 for v in b)


def check_all_differences(coeffs,C):
    N=len(coeffs)-1
    bernstein=[Fraction(C**j*coeffs[j],comb(N,j)) for j in range(N+1)]
    current=bernstein
    checked=0
    for order in range(1,N+1):
        current=[current[j+1]-current[j] for j in range(len(current)-1)]
        assert all(v>=0 for v in current), f"negative forward difference at order {order}"
        checked+=len(current)
    assert checked==N*(N+1)//2
    return checked


def main():
    check_word_transform()

    # d=9,m=145: exact full-degree polynomial, checked against literal determinant.
    d,m,N=9,145,580
    omega=exact_order_polynomial(d,m)
    assert omega.degree()==N
    for v in (Fraction(1,3),Fraction(1),Fraction(7,4),Fraction(9,2)):
        literal,_=phase.original_det(d,m,v)
        assert omega.eval(sp.Rational(v.numerator,v.denominator))==sp.Rational(literal.numerator,literal.denominator)

    at146=omega.shift(146-m)
    negative=[j for j in range(N+1) if at146.nth(j)<0]
    assert negative==[2]
    expected=sp.Rational(
        -2644589837415203031042586327985774667449231653824018527533023198959474900230592165436069133616656792452631467385107800396997908130979788599,
        24616201952933010926977107895933832013990633506469209623731584760606556417352544884224607467762467051084642391942832833084883424000000,
    )
    assert at146.nth(2)==expected

    at147=omega.shift(147-m)
    taylor147=[at147.nth(j) for j in range(N+1)]
    assert all(v>0 for v in taylor147)
    integer147=taylor_integer_coefficients(omega,147,m)
    differences=check_all_differences(integer147,147)
    assert all(147*j*integer147[j]>=(N-j+1)*integer147[j-1] for j in range(1,N+1))
    print("d=9,m=145: C=146 has unique negative Taylor coefficient j=2.")
    print("d=9,m=145: C=147 passes all 581 coefficients and all 168490 nontrivial Bernstein finite differences.")

    # Regression/counterexample: Newton ULC is not preserved by positive sums.
    # A81's exact real/integer cap is 55 here; its checker runs in the workflow.
    d2,m2,C2=7,54,55
    omega2=exact_order_polynomial(d2,m2)
    q2=taylor_integer_coefficients(omega2,C2,m2)
    N2=4*m2
    assert all(v>0 for v in q2)
    ulc_delta=(N2-1)*q2[1]**2-2*N2*q2[0]*q2[2]
    assert ulc_delta<0
    differences2=check_all_differences(q2,C2)
    print("d=7,m=54,C=55: all 217 coefficients and all 23436 Bernstein finite differences are nonnegative.")
    print("d=7,m=54,C=55: the first Newton/ULC inequality fails (exact negative 2099-bit witness).")
    print(f"PASS: word identity; 4 literal determinant checks; {differences} + {differences2} exact finite differences.")


if __name__=="__main__":
    main()
