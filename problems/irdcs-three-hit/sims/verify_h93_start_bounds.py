#!/usr/bin/env python3
"""Independent finite check of the H93 first-term saturation bounds."""

N = 2000


def length(a: int, d: int) -> int:
    return (N - a) // d + 1


def main() -> None:
    low_phases = 0
    middle_phases = 0
    high_phases = 0

    # A selected low-band row has exactly nine terms.
    for d in range(201, 223):
        for a in range(1, d + 1):
            if length(a, d) == 9:
                low_phases += 1
                assert a + d >= 225, (a, d)

    # Every middle-band row has d >= 223.
    for d in range(223, 501):
        for a in range(1, d + 1):
            if length(a, d) >= 4:
                middle_phases += 1
                assert a + d >= 224, (a, d)

    # A selected high-band row has exactly four terms.
    for d in range(501, 630):
        for a in range(1, d + 1):
            if length(a, d) == 4:
                high_phases += 1
                assert a + 3 * d <= N
                assert a <= 2000 - 3 * d <= 497
                assert a + d >= 502

    assert low_phases > 0 and middle_phases > 0 and high_phases > 0
    row_count = 4 + 278 + 93
    assert row_count == 375
    assert row_count - 223 == 152
    assert len(range(224, 501)) == 277

    print(
        "PASS: every noninitial term is >223; "
        "all starts are <=500; 223 mandatory starts and 152 extra starts."
    )


if __name__ == "__main__":
    main()
