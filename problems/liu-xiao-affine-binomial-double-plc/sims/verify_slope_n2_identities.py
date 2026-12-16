#!/usr/bin/env python3
"""Exact symbolic checks for Agent 45's n=2 unequal-slope identities.

This verifies polynomial identities only; the positivity argument is in
im-results/necessary-slope-obstruction-agent45.md. Requires SymPy.
"""
import sympy as sp

beta, gamma, u = sp.symbols("beta gamma u", nonnegative=True)
phi = gamma**2 + 2 * beta * gamma - beta**2 + beta


def choose(top, k):
    return sp.prod(top - j for j in range(k)) / sp.factorial(k)


d1 = [sp.Integer(1), beta + 2 * gamma + u]
d2 = [sp.Integer(1), beta + gamma + u, choose(2 * beta + gamma + u, 2)]
d3 = [
    sp.Integer(1),
    beta + u,
    choose(2 * beta + u, 2),
    choose(3 * beta + u, 3),
]


def product_coefficient(left, right, degree):
    lo = max(0, degree - len(right) + 1)
    hi = min(len(left) - 1, degree)
    return sp.expand(
        sum(left[i] * right[degree - i] for i in range(lo, hi + 1))
    )


delta = {
    k: sp.factor(
        product_coefficient(d2, d2, k) - product_coefficient(d1, d3, k)
    )
    for k in range(5)
}

expected = {
    2: (2 * beta + 2 * gamma + u) * (2 * beta + 2 * gamma + u - 1) / 2,
    3: (
        (5 * beta + 2 * gamma - 2) * phi / 2
        + beta * gamma**2 / 2
        + u
        * (
            phi / 2
            + 5 * beta * gamma
            + beta
            + sp.Rational(5, 2) * gamma**2
            - gamma
            - sp.Rational(1, 3)
        )
        + u**2 * (beta + 2 * gamma)
        + u**3 / 3
    ),
    4: (
        u**4 / 12
        + (beta + 2 * gamma) * u**3 / 3
        + (
            3 * beta * gamma
            + beta / 2
            + 3 * gamma**2 / 2
            - gamma / 2
            - sp.Rational(1, 12)
        )
        * u**2
        + u
        * (
            (2 * beta - 2 * gamma - 1) * phi / 2
            + (
                42 * beta * gamma**2
                + 12 * beta * gamma
                + beta
                + 12 * gamma**3
                - 6 * gamma**2
                - gamma
            )
            / 6
        )
        + (beta**2 + 4 * beta * gamma - 3 * gamma**2 - 2 * gamma)
        * phi
        / 2
        + gamma**2
        * (
            12 * beta * gamma
            + 2 * beta
            + 7 * gamma**2
            + 2 * gamma
            + 1
        )
        / 4
    ),
}

for degree, formula in expected.items():
    assert sp.factor(delta[degree] - formula) == 0, degree

# The other two nontrivial endpoint truncations:
assert sp.factor(
    (beta + gamma + u) ** 2
    - (beta + 2 * gamma + u) * (beta + u)
    - gamma**2
) == 0
assert sp.factor(
    (beta + gamma + u) ** 2
    - choose(2 * beta + u, 2)
    - (phi + 2 * gamma * u + u * (u + 1) / 2)
) == 0

assert delta[0] == 0 and delta[1] == 0
print("PASS: exact n=2 coefficient and endpoint-truncation identities")
