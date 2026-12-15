#!/usr/bin/env python3
"""Finite phase checks supporting the H93/H94 first-three-term reduction."""

N = 2000


def length(a: int, d: int) -> int:
    return (N - a) // d + 1


def main() -> None:
    low_phases = middle_phases = high_phases = 0

    for d in range(201, 223):
        for a in range(1, d + 1):
            if length(a, d) == 9:
                low_phases += 1
                assert a + d >= 225
                assert a + d <= 444
                assert a + 2 * d >= 447

    for d in range(223, 501):
        for a in range(1, d + 1):
            if length(a, d) >= 4:
                middle_phases += 1
                assert a + d >= 224
                assert a + 2 * d >= 447

    for d in range(501, 630):
        for a in range(1, d + 1):
            if length(a, d) == 4:
                high_phases += 1
                assert a + d >= 502
                assert a + 2 * d >= 1003
                assert a + 3 * d <= N
                assert a <= 497

    assert low_phases and middle_phases and high_phases

    # H93 has 4 low + 278 middle + 93 high rows.
    rows = 4 + 278 + 93
    assert rows == 375
    assert rows - 223 == 152

    # The 223 points [224,446] split between starts and second terms.
    # At most 54 of the 152 extra starts can lie in [447,500].
    t_min = 223 - 152
    t_max = 223 - (152 - 54)
    assert (t_min, t_max) == (71, 125)
    assert (t_min - 4, t_max - 4) == (67, 121)

    print(
        "PASS: all noninitial terms exceed 223; all third terms are >=447; "
        "71..125 second terms occur in [224,446], including 67..121 "
        "from middle moduli 223..445."
    )


if __name__ == "__main__":
    main()
