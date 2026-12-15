#!/usr/bin/env python3
"""Check the exact H93 row-length budget by integer enumeration."""

N = 2000


def main() -> None:
    bands = [
        (223, 250, 8),
        (251, 285, 7),
        (286, 333, 6),
        (334, 399, 5),
        (400, 500, 4),
    ]
    grouped = 0
    for lo, hi, floor_value in bands:
        count = hi - lo + 1
        assert all(N // d == floor_value for d in range(lo, hi + 1))
        grouped += count * floor_value

    direct = sum(N // d for d in range(223, 501))
    assert grouped == direct == 1491

    low_total = 4 * 9
    high_total = 93 * 4
    baseline = low_total + direct + high_total
    assert baseline == 1899

    long_middle_rows = N - baseline
    assert long_middle_rows == 101

    print(
        "PASS: middle floor sum=1491; H93 baseline=1899; "
        "exactly 101 longer middle rows are required."
    )


if __name__ == "__main__":
    main()
