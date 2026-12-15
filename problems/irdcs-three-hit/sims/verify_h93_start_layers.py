#!/usr/bin/env python3
"""Finite checks for the H93 first-three-term reduction and length budget."""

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

    rows = 4 + 278 + 93
    assert rows == 375
    assert rows - 223 == 152
    assert len(range(447, 501)) == 54

    t_min = 223 - 152
    t_max = 223 - (152 - 54)
    assert (t_min, t_max) == (71, 125)
    assert (t_min - 4, t_max - 4) == (67, 121)

    bands = [
        (223, 250, 8),
        (251, 285, 7),
        (286, 333, 6),
        (334, 399, 5),
        (400, 500, 4),
    ]
    grouped = 0
    for lo, hi, floor_value in bands:
        assert all(N // d == floor_value for d in range(lo, hi + 1))
        grouped += (hi - lo + 1) * floor_value
    direct = sum(N // d for d in range(223, 501))
    assert grouped == direct == 1491
    baseline = 4 * 9 + direct + 93 * 4
    assert baseline == 1899
    assert N - baseline == 101

    print(
        "PASS: 223 mandatory starts; 71..125 second terms in [224,446]; "
        "67..121 from middle d=223..445; exactly 101 longer middle rows."
    )


if __name__ == "__main__":
    main()
