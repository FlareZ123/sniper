#!/usr/bin/env python3
"""Independent exact-integer regression checks for Agent35's cut argument.

This checks the scalar inequalities used by the manuscript. The analytic
prime-window estimates and polynomial interpolation remain in the proof note;
this script is not presented as an end-to-end proof of the prime theorem.
"""

def main() -> None:
    for u in range(7, 256):
        lo = 1 << u
        hi = (1 << (u + 1)) - 1
        s = 2 * u + 4
        assert lo > 10 * u + 24
        assert (2 * hi + 1) ** 2 < (1 << s)
        assert 5 * s + 2 == 10 * u + 22

    for b in range(1, 2001):
        for g in range(4):
            total = g + (g + 1) * (b - 1)
            assert total + 1 <= 4 * b
        for g in range(6):
            total = g + (g + 1) * (b - 1)
            assert total + 1 <= 6 * b

    segment = 257 * 4**6 * 6**6
    cycle = 6 * segment
    assert segment == 49_113_464_832
    assert cycle == 294_680_788_992
    print("PASS: dyadic scale, cut recurrence, and published constants")

if __name__ == "__main__":
    main()
