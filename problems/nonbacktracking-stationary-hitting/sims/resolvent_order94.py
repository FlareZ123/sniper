"""Exact rational replay of the normalized-resolvent pair identity.

For positive spectral values x_i, nonnegative weights w_i, and d >= 0,
A*T - S*B is exactly d/2 times a sum of nonnegative pair kernels.
This is a finite exact check, not a substitute for the spectral theorem proof.
"""
from fractions import Fraction as F
from itertools import product


def check(xs, d):
    # Each pair is (nonnegative spectral weight, positive eigenvalue).
    S = sum((w * x for w, x in xs), F(0))
    A = sum((w * x * x for w, x in xs), F(0))
    T = sum((w * x / (1 + d * x) for w, x in xs), F(0))
    B = sum((w * x * x / (1 + d * x) for w, x in xs), F(0))
    P = sum((wi * wj * xi * xj * (xi - xj) ** 2 /
             ((1 + d * xi) * (1 + d * xj))
             for wi, xi in xs for wj, xj in xs), F(0))
    assert A * T - S * B == d * P / 2, (xs, d, A*T-S*B, d*P/2)
    assert P >= 0, (xs, d, P)
    if S > 0 and T > 0:
        assert B / (S * T) <= A / (S * S), (xs, d)
    return 1


def main():
    values = (F(1, 2), F(1), F(3, 2), F(2), F(3))
    weights = (F(0), F(1), F(2))
    deltas = (F(0), F(1, 6), F(1, 3), F(1))
    count = 0
    for n in range(1, 4):
        for pairs in product(tuple(product(weights, values)), repeat=n):
            if not any(w for w, _ in pairs):
                continue
            for d in deltas:
                count += check(pairs, d)
    extra = (
        ((F(1, 7), F(1, 3)), (F(2, 5), F(7, 4)), (F(5, 6), F(11, 3))),
        ((F(3, 8), F(2, 9)), (F(4, 7), F(5, 2)), (F(1, 5), F(13, 6)), (F(2, 3), F(17, 5))),
    )
    for xs in extra:
        for d in (F(0), F(1, 6), F(7, 13), F(5, 2)):
            count += check(xs, d)
    print(f"NORMALIZED_RESOLVENT_EXACT_CASES={count}")
    print("PAIRWISE_SQUARE_IDENTITY=PASS")
    print("NORMALIZED_CROSS_SCORE_BOUND=PASS")


if __name__ == "__main__":
    main()
