#!/usr/bin/env python3
"""Exact reversed-product witnesses for pure-shorter opposite-gap closure."""

from functools import lru_cache
from itertools import product
import json


def coefficient(L, terms, index):
    @lru_cache(None)
    def value(n):
        if n == 0:
            return 1
        return sum(weight * value((n - exponent) // L)
                   for exponent, weight in terms
                   if exponent <= n and (n - exponent) % L == 0)
    return value(index)


def cantor_high(n, L):
    position = 0
    while n:
        digit = n % L
        if digit not in (0, 1) or (position < 2 and digit):
            return False
        n //= L
        position += 1
    return True


def reverse_terms(A, E, e, L, r1, r2):
    D = e + E
    return ((0, 1), (A, 1), (D - L, 1), (D, 1),
            (E, -1), (E - r1, 1), (E + L - r2, 1))


def main():
    counts = {"opposite_pure": 0, "mixed_delta_zero": 0,
              "mixed_delta_positive": 0}
    largest_index = 0
    for L in (6, 7, 10):
        pairs = ((1, 1), (1, L - 1), (L - 1, L - 1))
        # Pure opposite ratios: enumerate only the explicit Cantor remainders
        # needed to instantiate the derived witness, not arbitrary supports.
        for N in range(3, 7):
            e = L ** N
            remainders = [sum(bit * L ** j for bit, j in zip(bits, range(2, N)))
                          for bits in product((0, 1), repeat=N - 2)]
            for k in range(1, N):
                q = L ** k
                for delta in remainders:
                    if (e - delta) % (q - 1):
                        continue
                    A = (e - delta) // (q - 1)
                    E = A * q
                    if A <= L or E <= e or delta >= A:
                        continue
                    assert 0 <= delta and E >= L * A
                    for r1, r2 in pairs:
                        index = q * (E - r1 + A)
                        assert coefficient(L, reverse_terms(A, E, e, L, r1, r2),
                                           index) == -1
                        counts["opposite_pure"] += 1
                        largest_index = max(largest_index, index)

        # Mixed opposite ratios. Positive delta cases include arbitrarily
        # separated raw scales in the theorem; these are finite replay cases.
        for k in (1, 2, 3):
            q = L ** k
            for Mpower in range(2, 7):
                for d in (0, 1, L, L + 1, L ** 2, L ** 2 + 1, L ** 2 + L):
                    A = L ** Mpower - d
                    delta = q * d
                    if A <= L or delta >= A or not cantor_high(delta, L):
                        continue
                    e = L ** (Mpower + k)
                    E = A * (1 + q)
                    assert E > e and E >= L * A
                    M = A * (q - 1) // (L - 1)
                    for r1, r2 in pairs:
                        if delta:
                            index = q * (E + A - r1) + M
                            kind = "mixed_delta_positive"
                        else:
                            index = q * (E + A + L - r2) + M
                            kind = "mixed_delta_zero"
                        assert coefficient(L, reverse_terms(A, E, e, L, r1, r2),
                                           index) == -1, (
                                               L, k, Mpower, d, r1, r2, index)
                        counts[kind] += 1
                        largest_index = max(largest_index, index)
    print(json.dumps({"status": "PASS", "witnesses": counts,
                      "total": sum(counts.values()),
                      "largest_exact_index": largest_index}, indent=2))


if __name__ == "__main__":
    main()
