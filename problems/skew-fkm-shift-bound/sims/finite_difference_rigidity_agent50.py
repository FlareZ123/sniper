"""Exact checks for equality cases in the endpoint Bernstein finite-difference cone."""
from fractions import Fraction as Q
from itertools import product, combinations
from math import comb
import random


def elementary(xs):
    out = [Q(1)]
    for x in xs:
        nxt = [Q(0)] * (len(out) + 1)
        for k, a in enumerate(out):
            nxt[k] += a
            nxt[k + 1] += x * a
        out = nxt
    return out


def word_moments(C, xs):
    n = len(xs)
    e = elementary([Q(x, C) for x in xs])
    return [e[k] / comb(n, k) for k in range(n + 1)]


def finite_difference(m, k, r):
    return sum(((-1)**ell * comb(r, ell) * m[k + ell]
                for ell in range(r + 1)), Q(0))


def subset_identity(C, xs, k, r):
    n = len(xs)
    m = word_moments(C, xs)
    lhs = finite_difference(m, k, r)
    rhs_sum = Q(0)
    for U_tuple in combinations(range(n), k + r):
        U = set(U_tuple)
        for S_tuple in combinations(sorted(U), k):
            S = set(S_tuple)
            term = Q(1)
            for i in S:
                term *= Q(xs[i], C)
            for j in U - S:
                term *= Q(C - xs[j], C)
            rhs_sum += term
    rhs = rhs_sum / (comb(n, k + r) * comb(k + r, k))
    assert lhs == rhs, (C, xs, k, r, lhs, rhs)
    return lhs


def predicted_zero(C, xs, k, r):
    positive = sum(x > 0 for x in xs)
    below_one = sum(x < C for x in xs)
    return positive < k or below_one < r


def check_word(C, xs, k, r):
    value = subset_identity(C, xs, k, r)
    assert value >= 0
    assert (value == 0) == predicted_zero(C, xs, k, r), (
        C, xs, k, r, value
    )


def check_mixture(C, words, weights, k, r):
    assert all(w > 0 for w in weights)
    mixed = [Q(0)] * (len(words[0]) + 1)
    for xs, w in zip(words, weights):
        moments = word_moments(C, xs)
        mixed = [a + w*b for a, b in zip(mixed, moments)]
    value = finite_difference(mixed, k, r)
    assert value == sum((
        w * subset_identity(C, xs, k, r)
        for xs, w in zip(words, weights)
    ), Q(0))
    expected = all(
        predicted_zero(C, xs, k, r) for xs in words
    )
    assert (value == 0) == expected, (
        C, words, weights, k, r, value
    )
    assert value >= 0


def poly_mul(a, b):
    out = [Q(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return out


def poly_add(a, b):
    out = [Q(0)] * max(len(a), len(b))
    for i, x in enumerate(a):
        out[i] += x
    for i, x in enumerate(b):
        out[i] += x
    return out


def poly_scale(a, q):
    return [q*x for x in a]


def decomposition_conditions(C, omega, k, r):
    n = len(omega)-1
    a, b = n-k+1, n-r+1
    g = [Q(comb(a,j))*C**(a-j) for j in range(a+1)]
    q = []
    for j in range(b):
        rhs = omega[j] if j < len(omega) else Q(0)
        for m in range(1, min(a,j)+1):
            rhs -= g[m]*q[j-m]
        q.append(rhs/g[0])
        explicit = sum((omega[i] * (-1)**(j-i) *
                        comb(a+j-i-1, j-i) * C**(-a-j+i)
                        for i in range(j+1)), Q(0))
        assert q[j] == explicit
    return all(q[j] == 0 for j in range(k,b)), q[:k], g, b


def check_polynomial_subspace(C, omega, k, r):
    n = len(omega)-1
    ok, A, g, b = decomposition_conditions(C, omega, k, r)
    GA = poly_mul(g, A) if A else [Q(0)]
    residual = poly_add(omega, poly_scale(GA, -1))
    if ok:
        assert all(residual[j] == 0 for j in range(b))
        B = residual[b:]
        assert len(B) <= r
        rebuilt = poly_add(GA, [Q(0)]*b + B)
        assert rebuilt == omega


def main():
    word_cases = 0
    for C in range(1, 4):
        for n in range(1, 6):
            for xs in product(range(C + 1), repeat=n):
                for k in range(n + 1):
                    for r in range(n - k + 1):
                        check_word(C, xs, k, r)
                        word_cases += 1

    mixture_cases = 0
    for C, n in ((1, 2), (2, 3)):
        words = list(product(range(C + 1), repeat=n))
        for i, left in enumerate(words):
            for right in words[i:]:
                for weights in ((Q(1), Q(1)), (Q(1), Q(2)), (Q(2), Q(3))):
                    for k in range(n + 1):
                        for r in range(n - k + 1):
                            check_mixture(C, (left, right), weights, k, r)
                            mixture_cases += 1

    rng = random.Random(506)
    rational_word_cases = 0
    rational_mixture_cases = 0
    for _ in range(5000):
        C = rng.choice((Q(1), Q(3, 2), Q(2), Q(5, 2)))
        n = rng.randrange(1, 9)
        xs1 = tuple(C * Q(rng.randrange(0, 7), 6) for _ in range(n))
        xs2 = tuple(C * Q(rng.randrange(0, 7), 6) for _ in range(n))
        k = rng.randrange(n + 1)
        r = rng.randrange(n - k + 1)
        check_word(C, xs1, k, r)
        rational_word_cases += 1
        weights = (Q(rng.randrange(1, 5), rng.randrange(1, 5)),
                   Q(rng.randrange(1, 5), rng.randrange(1, 5)))
        check_mixture(C, (xs1, xs2), weights, k, r)
        rational_mixture_cases += 1

    subspace_cases = 0
    for _ in range(2000):
        C = Q(rng.randrange(1, 6), rng.randrange(1, 5))
        n = rng.randrange(1, 8)
        k = rng.randrange(n + 1)
        r = rng.randrange(n-k+1)
        omega = [Q(rng.randrange(-5, 6), rng.randrange(1, 6))
                 for _ in range(n+1)]
        check_polynomial_subspace(C, omega, k, r)
        subspace_cases += 1
        a, b = n-k+1, n-r+1
        A = [Q(rng.randrange(-5, 6), rng.randrange(1, 6)) for _ in range(k)]
        B = [Q(rng.randrange(-5, 6), rng.randrange(1, 6)) for _ in range(r)]
        G = [Q(comb(a,j))*C**(a-j) for j in range(a+1)]
        constructed = poly_add(poly_mul(G, A) if A else [Q(0)],
                               [Q(0)]*b + B if B else [Q(0)])
        constructed += [Q(0)] * (n+1-len(constructed))
        ok, _, _, _ = decomposition_conditions(C, constructed, k, r)
        assert ok
        check_polynomial_subspace(C, constructed, k, r)

    print(f"finite-difference word equality: PASS ({word_cases} integer cases; {rational_word_cases} rational cases)")
    print(f"saturated-facet polynomial subspace reconstruction: PASS ({subspace_cases} exact rational cases)")
    print(f"positive-mixture equality: PASS ({mixture_cases} integer cases; {rational_mixture_cases} rational cases)")


if __name__ == "__main__":
    main()
