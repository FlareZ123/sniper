#!/usr/bin/env python3
"""Audit the endpoint-basis normalization against actual shift-word generators."""
from fractions import Fraction
from math import comb, factorial
import sympy as sp
import terminal_phase81 as phase

u=sp.Symbol("u")


def endpoint_poly(d,m):
    P,R=phase.cleared(d,m)
    G=sp.Poly(sp.prod(u+j for j in range(1,m+1)),u,domain=sp.QQ).mul_ground(sp.Rational(1,factorial(m)))
    return ((G**4)*P).exquo(R)


def correct_endpoint_coefficients(q,C,N):
    # Q(x) = sum_j e_j x^j (x+C)^(N-j).
    return [
        Fraction(
            sum((-1)**(j-k)*comb(N-k,j-k)*C**k*q[k] for k in range(j+1)),
            C**N,
        )
        for j in range(N+1)
    ]


def prior_code_coefficients(q,C,N):
    # Formula currently used in endpoint_coeff_phase81.py.
    return [
        sum(comb(N-k,j-k)*(-C)**(j-k)*q[k] for k in range(j+1))
        for j in range(N+1)
    ]


def check_synthetic_generator():
    # W(t)=(t+1)^2 is a legal cap-2 shift word.
    # At t=-2-x, its positive even-degree transform is Q(x)=(1+x)^2.
    N,C=2,2
    q=[1,2,1]
    correct=correct_endpoint_coefficients(q,C,N)
    prior=prior_code_coefficients(q,C,N)
    assert correct==[Fraction(1,4),Fraction(1,2),Fraction(1,4)]
    assert prior==[1,-2,1]
    x=sp.Symbol("x")
    lhs=sp.Poly((1+x)**2,x,domain=sp.QQ)
    rhs=sp.Poly(sum(sp.Rational(e.numerator,e.denominator)*x**j*(x+C)**(N-j) for j,e in enumerate(correct)),x,domain=sp.QQ)
    assert lhs==rhs
    # The prior formula instead expands in x^j(1+C*x)^(N-j).
    rhs_prior=sp.Poly(sum(prior[j]*x**j*(1+C*x)**(N-j) for j in range(N+1)),x,domain=sp.QQ)
    assert lhs==rhs_prior
    print("Synthetic generator: correct shift endpoint weights=(1/4,1/2,1/4); prior formula=(1,-2,1).")


def check_target(d,m,C):
    N=4*m
    Q=endpoint_poly(d,m).shift(C-m)
    q=[Q.nth(k) for k in range(N+1)]
    e=correct_endpoint_coefficients(q,C,N)
    assert all(v>=0 for v in e), f"negative correct endpoint weight for {(d,m,C)}"
    target_weights=[factorial(N)*v for v in e]
    assert all((v*C**N).denominator==1 for v in target_weights), "C^N saturation failed"
    nonintegral=sum(v.denominator!=1 for v in target_weights)
    return nonintegral


def main():
    check_synthetic_generator()
    nonint_7=check_target(7,54,55)
    nonint_9=check_target(9,145,147)
    assert nonint_9>0, "expected nonintegral endpoint weights for the dense target"
    print(f"d=7,m=54,C=55: correct real endpoint weights nonnegative; nonintegral integer-target weights={nonint_7}.")
    print(f"d=9,m=145,C=147: correct real endpoint weights nonnegative; nonintegral integer-target weights={nonint_9}.")
    print("For both targets, multiplying the integer-scaled polynomial by C^N clears every endpoint-basis weight denominator.")
    print("PASS: synthetic generator identity, correct basis expansion, and exact rational endpoint weights.")


if __name__=="__main__":
    main()
