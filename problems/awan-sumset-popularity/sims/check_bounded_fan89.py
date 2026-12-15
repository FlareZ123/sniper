#!/usr/bin/env python3
"""Independent exact replay of the bounded shortest-scale coefficient census."""
from math import gcd


def primitive_pairs(limit: int):
    return [
        (a, b)
        for a in range(1, limit)
        for b in range(1, limit)
        if a + b <= limit and gcd(a, b) == 1
    ]


def main() -> None:
    pairs = primitive_pairs(24)
    assert len(pairs) == 179
    assert len(set(pairs)) == 179
    assert all(a > 0 and b > 0 and gcd(a, b) == 1 and a + b <= 24
               for a, b in pairs)

    # The coefficient bound is strict: h < 5U and
    # U(a+b) <= 5w <= 5h imply a+b < 25.
    for U in range(1, 25):
        for h in range(0, 5 * U):
            for w in range(h + 1):
                for a in range(0, 26):
                    for b in range(0, 26 - a):
                        if U * (a + b) <= 5 * w:
                            assert a + b <= 24
    print("PASS: 179 primitive positive pairs; bounded coefficient implication replayed")


if __name__ == "__main__":
    main()
