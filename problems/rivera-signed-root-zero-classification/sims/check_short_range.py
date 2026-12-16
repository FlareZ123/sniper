#!/usr/bin/env python3
"""Independent checks of the general short-range theorem and next-range reduction."""
from __future__ import annotations

import json
import random
from math import lcm

from check_three_free import signed_counts
from check_two_generators import primes_through


def forbidden_powers(k: int, n: int) -> list[int]:
    result = []
    for p in primes_through(n):
        power = p
        while k % power == 0:
            power *= p
        if power <= n:
            result.append(power)
    return sorted(result)


def main() -> None:
    rng = random.Random(20261214)
    powers = []
    for p in primes_through(61):
        q = p
        while q <= 61:
            powers.append((q, p))
            q *= p
    cases = checked = zeros = next_range_repeated = next_range_pairs = 0
    parity_checks = at_most_eight_checks = 0
    max_generators = 0
    for q, p in sorted(powers):
        degree = 4 * q - 1
        base = 1
        for j in range(1, q):
            base = lcm(base, j)
        candidates = [m for m in range(q + 1, degree + 1) if m % q]
        exponents = {base}
        for _ in range(20):
            k = base
            for m in rng.sample(candidates, min(15, len(candidates))):
                k = lcm(k, m)
            assert k % q
            exponents.add(k)
        for k in sorted(exponents):
            generators = forbidden_powers(k, degree)
            assert generators[0] == q
            max_generators = max(max_generators, len(generators))
            reachable = [False] * (degree + 1)
            reachable[0] = True
            for n in range(1, degree + 1):
                reachable[n] = any(x <= n and reachable[n - x] for x in generators)
            values = signed_counts(k, degree)
            for n in range(3 * q):
                supported = reachable[n] or (n > 0 and reachable[n - 1])
                assert (values[n] == 0) == (not supported), (q, k, n, values[n])
                checked += 1
                zeros += values[n] == 0
            if k % 2 == 0:
                for n in range(3 * q, degree + 1):
                    supported = reachable[n] or reachable[n - 1]
                    if sum(x <= n for x in generators) <= 8:
                        assert (values[n] == 0) == (not supported), (q, k, n, generators)
                        at_most_eight_checks += 1
                    if k % n or k % (n - 1):
                        continue
                    repeated = any(m >= 2*x and reachable[m - 2*x]
                                   for m in (n, n - 1) for x in generators)
                    if repeated:
                        assert values[n] != 0, (q, k, n, generators)
                        next_range_repeated += 1
                    pair = any(m - x in generators for m in (n, n - 1) for x in generators)
                    if pair:
                        assert values[n] != 0, (q, k, n, generators)
                        next_range_pairs += 1
                    if supported and not repeated and not pair:
                        even_generator = 2
                        while k % even_generator == 0:
                            even_generator *= 2
                        even_degree = n if n % 2 == 0 else n - 1
                        odd_generators = [x for x in generators if x % 2]
                        pair_count = sum(y < even_degree - even_generator - y
                                         and even_degree - even_generator - y in odd_generators
                                         for y in odd_generators)
                        if pair_count == 0 or pair_count % 4:
                            assert values[n] != 0, (q, k, n, generators, pair_count)
                            parity_checks += 1
            cases += 1
    print(json.dumps({
        "status": "PASS",
        "exponents_checked": cases,
        "short_range_counts_checked": checked,
        "zero_values_checked": zeros,
        "repeated_generator_next_range_checks": next_range_repeated,
        "two_generator_next_range_checks": next_range_pairs,
        "parity_pair_next_range_checks": parity_checks,
        "at_most_eight_generators_next_range_checks": at_most_eight_checks,
        "maximum_simultaneous_forbidden_generators": max_generators,
        "scope": "analytic theorem n<3q for all exponents; repeated-generator reduction n<4q",
    }, indent=2))


if __name__ == "__main__":
    main()
