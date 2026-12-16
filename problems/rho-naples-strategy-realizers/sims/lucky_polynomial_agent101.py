#!/usr/bin/env python3
"""Exact lucky-count polynomials for fixed Naples preference words.

The interval recursion is the last-hole decomposition.  For I=[lo,hi], let
A_I be the first |I| cars whose preferences lie in I.  If |A_I|<|I|, there
is no complete trace.  Otherwise j=max(A_I).  A possible final hole p must
be unrequested by A_I\\{j} and have exactly p-lo earlier preferences below
it.  The left and right interval problems then factor, and the root is lucky
iff a_j=p.

A separate occupancy-mask simulator independently checks the recurrence.
Only the Python standard library is used.
"""
from __future__ import annotations

from collections import Counter
from functools import lru_cache
from itertools import product
import argparse
import random


def interval_lucky_polynomial(word: tuple[int, ...]) -> tuple[int, ...]:
    """Return F_k, the number of complete traces with exactly k lucky cars."""
    n = len(word)

    @lru_cache(maxsize=None)
    def solve(lo: int, hi: int) -> tuple[int, ...]:
        m = hi - lo + 1
        if m == 0:
            return (1,)

        first_m = []
        for i, a in enumerate(word):
            if lo <= a <= hi:
                first_m.append(i)
                if len(first_m) == m:
                    break
        if len(first_m) != m:
            return ()

        root_car = first_m[-1]
        freq = [0] * (n + 1)
        for i in first_m[:-1]:
            freq[word[i]] += 1

        out = [0] * (m + 1)
        left_count = 0
        for p in range(lo, hi + 1):
            if freq[p] == 0 and left_count == p - lo:
                left = solve(lo, p - 1)
                right = solve(p + 1, hi)
                if left and right:
                    shift = int(word[root_car] == p)
                    for i, x in enumerate(left):
                        if x:
                            for j, y in enumerate(right):
                                if y:
                                    out[i + j + shift] += x * y
            left_count += freq[p]

        while out and out[-1] == 0:
            out.pop()
        return tuple(out)

    return solve(1, n)


def direct_lucky_polynomial(word: tuple[int, ...]) -> tuple[int, ...]:
    """Independent exact simulator on occupied-site bitmasks."""
    n = len(word)

    @lru_cache(maxsize=None)
    def visit(i: int, occupied: int) -> tuple[int, ...]:
        if i == n:
            return (1,)

        p = word[i] - 1
        if not ((occupied >> p) & 1):
            return (0,) + visit(i + 1, occupied | (1 << p))

        out: Counter[int] = Counter()
        for direction in (-1, 1):
            q = p + direction
            while 0 <= q < n and ((occupied >> q) & 1):
                q += direction
            if 0 <= q < n:
                for k, count in enumerate(visit(i + 1, occupied | (1 << q))):
                    out[k] += count
        if not out:
            return ()
        return tuple(out.get(k, 0) for k in range(max(out) + 1))

    return visit(0, 0)


def verify_exhaustive(max_n: int = 6) -> int:
    checked = 0
    for n in range(1, max_n + 1):
        for word in product(range(1, n + 1), repeat=n):
            a = interval_lucky_polynomial(word)
            b = direct_lucky_polynomial(word)
            if a != b:
                raise AssertionError(f"n={n}, word={word}: {a} != {b}")
            for k, count in enumerate(a):
                if k < n and count > 2 ** (n - k - 1):
                    raise AssertionError(
                        f"one-bit bound failed: n={n}, word={word}, k={k}, F_k={count}"
                    )
            checked += 1
        print(f"exhaustive n={n}: checked {n**n} words")
    print(f"PASS: {checked} preference words checked")
    return checked


def nonunimodality_certificate() -> None:
    word = (2, 2, 2, 4, 5, 5)
    poly = interval_lucky_polynomial(word)
    assert poly == (0, 2, 1, 2)
    assert direct_lucky_polynomial(word) == poly
    assert poly[2] ** 2 < poly[1] * poly[3]
    print(f"non-unimodality witness: word={word}, coefficients={poly}")


def sample_ratios(max_n: int = 12, samples: int = 1000, seed: int = 101) -> None:
    """Exploratory only: compare F_k with 2^(n-k)(n-k+1)^(-2^(-k))."""
    rng = random.Random(seed)
    for n in range(7, max_n + 1):
        best: dict[int, tuple[float, tuple[int, ...], int]] = {}
        for t in range(samples):
            q = rng.randint(1, min(n, 8))
            alphabet = [rng.randint(1, n) for _ in range(q)]
            word = (tuple(rng.randint(1, n) for _ in range(n)) if t % 2
                    else tuple(rng.choice(alphabet) for _ in range(n)))
            poly = interval_lucky_polynomial(word)
            for k, count in enumerate(poly):
                m = n - k
                target = (2 ** m) * ((m + 1) ** (-(2.0 ** (-k))))
                ratio = count / target
                if k not in best or ratio > best[k][0]:
                    best[k] = (ratio, word, count)
        print(f"sample n={n}, words={samples}, seed={seed}")
        for k in sorted(best):
            ratio, word, count = best[k]
            print(f"  k={k}: ratio={ratio:.6g}, F_k={count}, word={word}")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-exhaustive", type=int, default=6)
    parser.add_argument("--max-sample", type=int, default=12)
    parser.add_argument("--samples", type=int, default=1000)
    parser.add_argument("--skip-sampling", action="store_true")
    args = parser.parse_args()
    verify_exhaustive(args.max_exhaustive)
    nonunimodality_certificate()
    if not args.skip_sampling:
        sample_ratios(args.max_sample, args.samples)


if __name__ == "__main__":
    main()
