"""Exact normalization diagnostics for the analytic square-graph descent.

Targets are built by direct product/differentiation and direct discriminant.
No numerical root solver or floating-point comparison is used.
"""

from collections import Counter
from itertools import permutations
from math import comb, factorial
import sympy as sp


t, R = sp.symbols("t R")


def derivative_checks():
    count = 0
    nonzero = 0
    for n in range(2, 8):
        for r in range(2, min(n, 5) + 1):
            for xs in (list(range(-2, n - 2)), [i // 2 - 1 for i in range(n)]):
                k = n - r
                P = sp.prod(t - x for x in xs)
                old_raw = sp.diff(P, t, k)
                new_raw = sp.diff((t - R) * P, t, k)
                old_q = old_raw * sp.Rational(factorial(r), factorial(n))
                new_q = new_raw * sp.Rational(factorial(r + 1), factorial(n + 1))
                old_disc = sp.discriminant(old_q, t)
                new_disc = sp.Poly(sp.discriminant(new_q, t), R)
                alpha = sp.Rational(r + 1, n + 1)
                assert new_disc.degree() <= 2 * r
                assert new_disc.nth(2 * r) == alpha ** (2 * r) * old_disc
                old_raw_disc = sp.discriminant(old_raw, t)
                new_raw_disc = sp.Poly(sp.discriminant(new_raw, t), R)
                assert new_raw_disc.nth(2 * r) == (factorial(n) // factorial(r)) ** 2 * old_raw_disc
                count += 1
                nonzero += old_disc != 0
    print(f"PASS discriminant descent: {count} direct derivative pairs, {nonzero} nonzero old discriminants")


def mul_poly(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i + j] += x * y
    return c


def orbit_poly(N, edges, xs):
    """Full S_N orbit with the final assigned value R, using integer polynomials."""
    assert len(xs) == N - 1
    answer = Counter()
    for perm in permutations(range(N)):
        terms = [1]
        for a, b, e in edges:
            i, j = perm[a], perm[b]
            if N - 1 in (i, j):
                other = j if i == N - 1 else i
                # Sign does not matter because the exponent is even.
                factor = [comb(2 * e, h) * (-xs[other]) ** (2 * e - h) for h in range(2 * e + 1)]
                terms = mul_poly(terms, factor)
            else:
                factor = (xs[i] - xs[j]) ** (2 * e)
                terms = [factor * v for v in terms]
        for h, a in enumerate(terms):
            answer[h] += a
    return answer


def orbit_value(N, edges, xs):
    answer = 0
    for perm in permutations(range(N)):
        answer += sp.prod((xs[perm[a]] - xs[perm[b]]) ** (2 * e) for a, b, e in edges)
    return int(answer)


def graph_checks():
    examples = [
        (4, 2, [(0, 1, 1), (1, 2, 1), (2, 0, 1)]),  # triangle and isolate
        (4, 2, [(0, 1, 2), (2, 3, 1)]),              # doubled edge and separate edge
        (4, 2, [(0, 1, 1), (0, 2, 1), (0, 3, 1)]),  # forbidden degree-three star
        (4, 3, [(i, j, 1) for i in range(4) for j in range(i + 1, 4)]),
        (5, 3, [(i, j, 1) for i in range(4) for j in range(i + 1, 4)]),  # K4 and isolate
        (6, 3, [(i, (i + 1) % 6, 1) for i in range(6)]),              # no degree-three vertex
        (5, 3, [(0, 1, 2), (1, 2, 2), (2, 0, 2)]),  # forbidden degree-four triangle
        (5, 4, [(i, j, 1) for i in range(5) for j in range(i + 1, 5)]),
        (6, 4, [(i, j, 1) for i in range(5) for j in range(i + 1, 5)]),
    ]
    admissible = forbidden = no_top = 0
    for N, a, edges in examples:
        xs = [i * i - 2 for i in range(N - 1)]
        degrees = [0] * N
        for i, j, e in edges:
            degrees[i] += e
            degrees[j] += e
        poly = orbit_poly(N, edges, xs)
        actual_degree = max(h for h, c in poly.items() if c)
        assert actual_degree == 2 * max(degrees)
        assert poly[actual_degree] > 0
        if max(degrees) > a:
            forbidden += 1
            continue
        expected = 0
        for v in range(N):
            if degrees[v] == a:
                relabel = {old: new for new, old in enumerate(i for i in range(N) if i != v)}
                deleted = [(relabel[i], relabel[j], e) for i, j, e in edges if v not in (i, j)]
                expected += orbit_value(N - 1, deleted, xs)
        assert poly[2 * a] == expected
        admissible += 1
        no_top += expected == 0
    print(f"PASS graph orbit checks: {admissible} deletion identities, {forbidden} forbidden maximum degrees, {no_top} zero leading coefficients")


if __name__ == "__main__":
    derivative_checks()
    graph_checks()
    print("PASS all exact diagnostics; parameter-uniform theorem rests on the manuscript proof")
