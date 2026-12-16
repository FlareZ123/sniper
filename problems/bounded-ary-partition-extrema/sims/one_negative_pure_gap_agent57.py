#!/usr/bin/env python3
"""Exact coefficient witnesses for the pure-shorter-gap obstruction.

This checks only the explicit theorem witnesses; it does not accept a
polynomial from a positive finite prefix or enumerate possible supports.
"""

from functools import lru_cache
import json


def coefficient(radix, terms, index):
    @lru_cache(None)
    def value(n):
        if n == 0:
            return 1
        return sum(weight * value((n - exponent) // radix)
                   for exponent, weight in terms
                   if exponent <= n and (n - exponent) % radix == 0)
    return value(index)


def main():
    checked = 0
    immediate = 0
    descended = 0
    largest_index = 0
    for L in (6, 7, 10):
        for a in (L + 1, L + 2, 2 * L, 3 * L + 1):
            for h in (1, 2, 3):
                e = a * L ** h
                for right_gap in sorted({L, a, e // (L - 1)}):
                    lower = max(e, L * right_gap)
                    for right_distance in sorted({lower, e + right_gap,
                                                  e + 2 * right_gap}):
                        if right_distance < lower:
                            continue
                        D = e + right_distance
                        upper_start = D - right_gap
                        for r1, r2 in ((1, 1), (1, L - 1), (L - 1, L - 1)):
                            assert a + L <= e - L + r2
                            assert e + L + r1 <= upper_start
                            assert upper_start + L <= D
                            terms = ((0, 1), (a, 1), (upper_start, 1), (D, 1),
                                     (e, -1), (e - L + r2, 1), (e + r1, 1))
                            if upper_start > 2 * e:
                                index = 2 * e
                                immediate += 1
                            else:
                                index = L ** h * (e - L + r2 + a)
                                descended += 1
                            assert coefficient(L, terms, index) == -1, (
                                L, a, h, right_gap, right_distance, r1, r2, index)
                            checked += 1
                            largest_index = max(largest_index, index)
    print(json.dumps({"status": "PASS", "explicit_witnesses": checked,
                      "immediate_witnesses": immediate,
                      "descended_witnesses": descended,
                      "largest_exact_index": largest_index}, indent=2))


if __name__ == "__main__":
    main()
