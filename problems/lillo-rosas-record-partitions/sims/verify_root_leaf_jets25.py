#!/usr/bin/env python3
"""Exact symbolic regression for the universal endpoint jets of core PGFs.
Enumerates all rooted unlabeled trees through order 7. For each core T of
order n, checks D_T(1,t)=(n-1)!(1-t)^(n-1) and
partial_y D_T(1,t)=(n-1)!(n-1)(1-t)^(n-1), plus the induced two universal
leading coefficients of K_T(L,t), the algebraic source of the sharpened
root-leaf collision bound.
"""
from functools import lru_cache
from math import factorial
import sympy as sp

u, t, y, x = sp.symbols("u t y x")


@lru_cache(None)
def trees(n):
    if n == 1:
        return ((),)
    out = set()

    def rec(remaining, minimum, acc):
        if remaining == 0:
            out.add(tuple(acc))
            return
        for m in range(1, remaining + 1):
            for tree in trees(m):
                key = repr(tree)
                if key < minimum:
                    continue
                rec(remaining - m, key, acc + [tree])

    rec(n - 1, "", [])
    return tuple(sorted(out, key=repr))


@lru_cache(None)
def conditional_pgf(tree):
    child_product = sp.prod(
        (conditional_pgf(child) for child in tree), start=sp.Integer(1)
    )
    return sp.expand(
        u * child_product
        + t * sp.integrate(child_product.subs(u, x), (x, u, 1))
    )


def normalized_core_polynomial(tree):
    def size(current):
        return 1 + sum(size(child) for child in current)

    n = size(tree)
    N = n - 1
    child_product = sp.expand(
        sp.prod(
            (conditional_pgf(child) for child in tree), start=sp.Integer(1)
        )
    )
    D = sp.Poly(
        sp.cancel(
            factorial(N)
            * (1 - t) ** N
            * child_product.subs(u, (y - t) / (1 - t))
        ),
        y,
    )
    return N, D


expected_tree_counts = (1, 1, 2, 4, 9, 20, 48)
for n, expected_count in enumerate(expected_tree_counts, start=1):
    shapes = trees(n)
    assert len(shapes) == expected_count, (n, len(shapes))
    for tree in shapes:
        N, D = normalized_core_polynomial(tree)
        if N == 0:
            continue
        universal = factorial(N) * (1 - t) ** N
        d0 = sp.factor(D.as_expr().subs(y, 1))
        d1 = sp.factor(sp.diff(D.as_expr(), y).subs(y, 1))
        assert sp.simplify(d0 - universal) == 0, (tree, d0)
        assert sp.simplify(d1 - N * universal) == 0, (tree, d1)

        # Coefficients of L^N and L^(N-1) in
        # K(L,t)=sum_j d_j(t) product_{i != j}(L+i+1).
        ds = [sp.expand(D.nth(j)) for j in range(N + 1)]
        sum_d = sum(ds)
        weighted_sum_d = sum((j + 1) * ds[j] for j in range(N + 1))
        S = sp.Rational((N + 1) * (N + 2), 2)
        assert sp.simplify(sum_d - universal) == 0, tree
        assert sp.simplify(weighted_sum_d - (N + 1) * universal) == 0, tree
        assert sp.simplify(
            S * sum_d - weighted_sum_d
            - sp.Rational(N * (N + 1), 2) * universal
        ) == 0, tree
    print(
        f"PASS endpoint jets and K leading coefficients: "
        f"order {n}, {expected_count} rooted trees",
        flush=True,
    )

print("PASS: exact endpoint-jet and collision-degree regression")
