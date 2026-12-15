"""Exact verification of the off-diagonal common-word reserve lemma.

Imports the sparse construction under review and independently checks its
empty-pole coefficients against the closed formulas in the accompanying proof.
All arithmetic is exact.
"""
from fractions import Fraction
from math import comb, factorial
from rowcorefull77 import sparse, flux


def delta(c: int, s: int) -> Fraction:
    return Fraction(s * (s - 1), c * (c + s) * (c + 1))


def closed_empty_coefficients(r: int, s: int, b: int):
    assert r > b >= 33 and s > b
    q = r + s
    K = max(r, s) - 1
    W = comb(q + b, b - 1) * comb(q, s)
    if s <= r:
        b0 = Fraction(W * r) * delta(r, s) / K
        a0 = Fraction(W) * (
            Fraction(q + 1, q) * delta(r - 1, s)
            - delta(r, s)
            + sum(
                (Fraction(q + 1, c + s + 1) * delta(c, s))
                for c in range(b, r - 1)
            )
        )
    else:
        b0 = Fraction(W * r) * delta(r, s) / K
        a0 = Fraction(W) * (
            Fraction(K - r, K) * delta(r, s)
            + sum(Fraction(q + 1, c + s + 1) * delta(c, s) for c in range(b, r))
        )
    return K, W, a0, b0


def verify_top_previous(r: int, s: int):
    if s > r:
        return
    K = r - 1
    q = r + s
    top = flux(r, s, K)
    previous = flux(r - 1, s, K)
    for pole_set, top_vector in top.items():
        previous_vector = previous.get(pole_set, [Fraction(0)] * len(top_vector))
        assert len(previous_vector) == len(top_vector)
        for j, top_coefficient in enumerate(top_vector):
            assert top_coefficient <= Fraction(3 * K, 4) * previous_vector[j]

    # Independently check the closed singleton and adjacent-pair ratios.
    for k in range(s):
        if s == r and k in (0, K):
            top_left = previous_left = Fraction(0)
        else:
            top_left = (
                1
                - Fraction((r - k) * (s - 1 - k), r * K - 2 * (k + 1))
                - Fraction(k * k, r * K - 2 * (k - 1))
            )
            previous_left = (
                1
                - Fraction((K - k) * (s - 1 - k), K * K)
                - Fraction(k * k, K * K)
            )
        if previous_left == 0:
            assert top_left == 0
        else:
            assert top_left <= 2 * previous_left
            q_ratio = Fraction(r * r, q * (r - k))
            assert q_ratio * top_left / previous_left <= Fraction(3 * K, 4)
    for k in range(s - 1):
        edge_ratio = Fraction(r * K, q * (K - k))
        assert edge_ratio <= Fraction(3 * K, 4)


def verify(r: int, s: int, b: int):
    verify_top_previous(r, s)\n    K, m, W0, excess, weights = sparse(r, s, b)
    assert excess == 1
    K1, W, a0, b0 = closed_empty_coefficients(r, s, b)
    assert K == K1 and W0 == W
    observed_a0 = weights.get(((), 1), Fraction(0))
    observed_b0 = weights.get(((), 0), Fraction(0))
    assert observed_a0 == a0, (r, s, b, observed_a0, a0)
    assert observed_b0 == b0, (r, s, b, observed_b0, b0)

    M = sum(1 for (pole_set, _j) in weights if pole_set)
    assert M <= 7 * m
    assert m <= K + 1
    required = 2 * M + 4 * M * K**3
    assert required <= 84 * K**4
    assert a0 >= 84 * K**4
    assert b0 >= 84 * K**4
    assert min(a0, b0) >= required

    if s <= r:
        assert factorial(17) * W >= (r + 1) ** 17
        assert a0 >= Fraction(W * s * (s - 1), r**4)
        assert b0 >= Fraction(W * s * (s - 1), 2 * r**2 * (r + 1))
    else:
        assert W >= 168 * s**5
        assert a0 >= Fraction(W, 2 * r)
        assert b0 >= Fraction(W, 2 * s)
    return M


def main():
    cases = set()
    for b in (33, 34, 35, 40, 48, 64, 80, 100):
        for r in sorted({b + 1, b + 2, b + 5, b + 12, 2 * b, 3 * b}):
            for s in sorted({b + 1, b + 2, max(b + 1, r - 1),
                             r, r + 1, 2 * r, 3 * b + 1}):
                if s > b:
                    cases.add((r, s, b))
    # Stress both arms with large separation and the transition s=r.
    cases.update((b + 1, 5 * b * b, b) for b in (33, 34, 40, 64))
    cases.update((5 * b * b, b + 1, b) for b in (33, 34, 40, 64))
    total_terms = 0
    for r, s, b in sorted(cases):
        total_terms += verify(r, s, b)
    print(
        f"PASS {len(cases)} exact off-diagonal triples; "
        f"{total_terms} sparse nonempty terms; "
        "closed empty-pole formulas and both common-word reserves agree."
    )


if __name__ == "__main__":
    main()
