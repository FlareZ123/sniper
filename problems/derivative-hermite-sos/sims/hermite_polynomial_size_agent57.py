#!/usr/bin/env python3
"""Tiny exact symbolic diagnostics for Agent57's separate Hermite companion.

Uniform validity is proved in hermite-polynomial-size-agent57.md.
This checks five small cases, not a census or evidence by extrapolation.
Requires SymPy. All arithmetic is rational; no floating point or root solving.
"""
from itertools import combinations
from math import comb, factorial
import sympy as sp

t, u = sp.symbols("t u")


def esym(values, degree):
    if degree < 0 or degree > len(values):
        return sp.Integer(0)
    return sp.Add(*(sp.prod(q) for q in combinations(values, degree)))


def F(indices, degree, x):
    return sp.expand(esym([t - x[i] for i in indices], degree))


def bez(f, g):
    numerator = sp.expand(f * g.subs(t, u) - f.subs(t, u) * g)
    result, remainder = sp.div(numerator, t - u, t)
    assert sp.expand(remainder) == 0
    return sp.expand(result)


def zero(expression):
    assert sp.expand(expression) == 0


def check(n, r):
    x = sp.symbols(f"x0:{n}")
    S = tuple(range(n))
    f, g = F(S, r, x), F(S, r - 1, x)
    if r >= 2:
        recurrence = 0
        for i in S:
            rest = tuple(k for k in S if k != i)
            h, hprev = F(rest, r - 1, x), F(rest, r - 2, x)
            recurrence += h * h.subs(t, u)
            recurrence += (t - x[i]) * (u - x[i]) * bez(h, hprev)
        zero(r * bez(f, g) - recurrence)
    else:
        zero(bez(f, g) - n)

    kernel = 0
    combined_kernel = 0
    vectors = []
    normalized_factor = sp.Rational(n - r + 1, comb(n, r) ** 2)
    raw_count = 0
    combined_count = 0
    for j in range(r):
        alpha = sp.Rational(factorial(j) * factorial(r - j - 1), factorial(r))
        for I in combinations(S, j):
            for k in S:
                if k in I:
                    continue
                rest = tuple(a for a in S if a not in I and a != k)
                v = sp.expand(sp.prod(t - x[i] for i in I) * F(rest, r - j - 1, x))
                kernel += alpha * v * v.subs(t, u)
                raw_count += 1
                c = sp.Matrix([v.coeff(t, r - 1 - h) for h in range(r)])
                # Direct combinatorial factors versus independent coefficient formula(4).
                m = len(rest)
                for h in range(r):
                    formula = 0
                    for a in range(min(j, h) + 1):
                        top, bottom = m - h + a, r - j - 1 - h + a
                        choose = comb(top, bottom) if 0 <= bottom <= top else 0
                        formula += esym([x[i] for i in I], a) * choose * esym([x[i] for i in rest], h - a)
                    zero(c[h] - (-1) ** h * formula)
                vectors.append((normalized_factor * alpha, c))
                if j < r - 1:
                    combined_kernel += alpha * v * v.subs(t, u)
                    combined_count += 1
            if j == r - 1:
                terminal = sp.sympify(sp.prod(t - x[i] for i in I))
                combined_kernel += sp.Rational(n - r + 1, r) * terminal * terminal.subs(t, u)
                combined_count += 1
    zero(kernel - bez(f, g))
    zero(kernel - combined_kernel)
    assert raw_count == n * sum(comb(n - 1, j) for j in range(r))
    assert combined_count == n * sum(comb(n - 1, j) for j in range(r - 1)) + comb(n, r - 1)

    q = sp.expand(f / comb(n, r))
    zero(normalized_factor * kernel - bez(q, sp.diff(q, t)))
    a = [sp.Integer(1)] + [q.coeff(t, r - h) for h in range(1, r + 1)]
    # Independent Newton sums from the monic coefficients.
    sums = [sp.Integer(r)]
    for k in range(1, 2 * r - 1):
        if k <= r:
            value = -sum(a[j] * sums[k - j] for j in range(1, k)) - k * a[k]
        else:
            value = -sum(a[j] * sums[k - j] for j in range(1, r + 1))
        sums.append(sp.expand(value))
    H = sp.Matrix(r, r, lambda i, j: sums[i + j])
    L = sp.Matrix(r, r, lambda i, j: a[i - j] if i >= j else 0)
    Linv = L.inv()
    G = sp.zeros(r)
    for weight, c in vectors:
        b = Linv * c
        G += weight * b * b.T
    for value in G - H:
        zero(value)
    if r == n:
        ordinary = sum(F(tuple(a for a in S if a != k), n - 1, x) * F(tuple(a for a in S if a != k), n - 1, x).subs(t, u) for k in S)
        zero(kernel - ordinary)
    print(f"PASS n={n}, r={r}: raw={raw_count}, combined={combined_count}, Gram entries={r*r}")


if __name__ == "__main__":
    for case in [(1, 1), (3, 1), (3, 3), (4, 2), (4, 3)]:
        check(*case)
    print("PASS: five exact symbolic cases; recurrence, unrolling, coefficients, normalization, endpoint reduction, and Newton-sum Gram identity.")
