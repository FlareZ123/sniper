"""Exact constructive kernels for c(p)=alpha, c(p*q)=beta.

All arithmetic is rational. The weighted sparse feature representation proves
positive semidefiniteness for arbitrary finite input sets, with at most ten
nonzero feature coordinates per index. See comparable-complete-region-agent96.md
for the exact necessity theorem and author/review scope.
"""
from __future__ import annotations

import argparse
import json
from fractions import Fraction
from math import isqrt


def _prime(n: int) -> bool:
    return n >= 2 and (n == 2 or (n % 2 == 1 and
        all(n % d for d in range(3, isqrt(n) + 1, 2))))


class ComparableKernel:
    """A rational weighted Gram completion on all positive integer indices."""

    def __init__(self, p: int, q: int, alpha, beta):
        if p == q or not _prime(p) or not _prime(q):
            raise ValueError("p and q must be distinct primes")
        self.p, self.q = p, q
        self.alpha, self.beta = Fraction(alpha), Fraction(beta)
        A, B = abs(self.alpha), abs(self.beta)
        self.A, self.B = A, B
        self.sign_p = -1 if self.alpha < 0 else 1
        self.sign_q = self.sign_p * (-1 if self.beta < 0 else 1)
        # A channel is (weight, literal coefficient string, parity multiplier).
        if A >= 4 * B:
            self.branch = "linear"
            self.M = 2 * A
            channels = [((A - 4 * B) / 2, (1, 1), False),
                        (B / 2, (1, 2, 1), False),
                        (A / 2, (1, -1), True),
                        (B / 2, (1, 0, -1), True)]
        else:
            self.branch = "curved"
            self.M = A + 2 * B + A * A / (8 * B)
            channels = [(B / 2, (1, A / (2 * B), 1), False),
                        (A / 2, (1, -1), True),
                        (B / 2, (1, 0, -1), True)]
        if self.M > 1:
            raise ValueError("No global extension exists: exact M = " + str(self.M))
        self.channels = tuple((w, tuple(map(Fraction, c)), signed)
                              for w, c, signed in channels if w)
        self.weights = {j: w for j, (w, _, _) in enumerate(self.channels)}
        self.weights["identity"] = 1 - self.M

    def coordinates(self, n: int):
        if not isinstance(n, int) or isinstance(n, bool) or n < 1:
            raise ValueError("indices must be positive integers")
        d, a, b = n, 0, 0
        while d % self.p == 0:
            d //= self.p
            a += 1
        while d % self.q == 0:
            d //= self.q
            b += 1
        return d, a, b

    def features(self, n: int):
        """Return rational coefficients; weights are common to each channel."""
        d, a, b = self.coordinates(n)
        k, parity = a + b, (-1) ** a
        gauge = self.sign_p ** a * self.sign_q ** b
        result = {}
        for j, (_, coefficients, signed) in enumerate(self.channels):
            factor = gauge * (parity if signed else 1)
            for shift, coefficient in enumerate(coefficients):
                if coefficient:
                    result[(j, d, k + shift)] = factor * coefficient
        if self.weights["identity"]:
            result[("identity", n, 0)] = Fraction(1)
        return result

    def inner(self, left, right):
        if len(left) > len(right):
            left, right = right, left
        return sum((self.weights[key[0]] * value * right.get(key, 0)
                    for key, value in left.items()), Fraction(0))

    def entry(self, m: int, n: int):
        return self.inner(self.features(m), self.features(n))

    def prescribed(self, ratio: int):
        if ratio == 1:
            return Fraction(1)
        if ratio == self.p:
            return self.alpha
        if ratio == self.p * self.q:
            return self.beta
        return Fraction(0)

    def matrix(self, indices):
        vectors = [self.features(n) for n in indices]
        return [[self.inner(u, v) for v in vectors] for u in vectors]

    def quadratic_certificate(self, indices, coefficients):
        """Return exact nonnegative summands in a requested quadratic form."""
        if len(indices) != len(coefficients):
            raise ValueError("one coefficient is required per index")
        total = {}
        for n, scalar in zip(indices, map(Fraction, coefficients)):
            for key, value in self.features(n).items():
                total[key] = total.get(key, Fraction(0)) + scalar * value
        return {key: self.weights[key[0]] * value * value
                for key, value in total.items() if value}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--p", type=int, default=2)
    parser.add_argument("--q", type=int, default=3)
    parser.add_argument("--alpha", default="8/25")
    parser.add_argument("--beta", default="8/25")
    parser.add_argument("indices", nargs="*", type=int,
                        default=[1, 2, 3, 6, 9, 12, 18, 36])
    args = parser.parse_args()
    kernel = ComparableKernel(args.p, args.q, args.alpha, args.beta)
    matrix = kernel.matrix(args.indices)
    report = {"indices": args.indices, "p": args.p, "q": args.q,
              "alpha": str(kernel.alpha), "beta": str(kernel.beta),
              "exact_M": str(kernel.M), "branch": kernel.branch,
              "nonnegative_channel_weights": {str(k): str(v)
                  for k, v in kernel.weights.items()},
              "max_nonzero_features_per_index": max(map(
                  lambda n: len(kernel.features(n)), args.indices), default=0),
              "matrix": [[str(x) for x in row] for row in matrix]}
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
