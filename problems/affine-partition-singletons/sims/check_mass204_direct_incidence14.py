#!/usr/bin/env python3
"""Exact integer replay of the mass-204 e<=8 pair-incidence contradiction.

This checks only the finite arithmetic after the geometric zero-pencil
interface has been established; it does not verify that interface.
"""

EXPECTED = [
    (0, 12, 25, 300, 660),
    (1, 30, 38, 703, 1650),
    (2, 48, 51, 1275, 3630),
    (3, 66, 64, 2016, 3630),
    (4, 84, 77, 2926, 4620),
    (5, 102, 90, 4005, 5610),
    (6, 120, 103, 5253, 6600),
    (7, 138, 116, 6670, 7590),
    (8, 156, 129, 8256, 8580),
]


def row(e: int) -> tuple[int, int, int, int, int]:
    total_one_points = 12 + 18 * e
    max_double_lines = (307 + 13 * total_one_points) // 18
    max_line_pairs = max_double_lines * (max_double_lines - 1) // 2
    min_line_pairs = 55 * total_one_points
    return (e, total_one_points, max_double_lines, max_line_pairs, min_line_pairs)


def main() -> None:
    actual = [row(e) for e in range(9)]
    assert actual == EXPECTED, (actual, EXPECTED)
    for e, total, h2, upper, lower in actual:
        assert 0 <= total <= 307
        assert 18 * h2 <= 307 + 13 * total
        assert upper == h2 * (h2 - 1) // 2
        assert lower == 55 * total
        assert upper < lower, (e, upper, lower)
        print(
            f"e={e}: T={total}, H2<={h2}, "
            f"C(H2,2)<={upper} < {lower}=55T; gap={lower-upper}"
        )
    print("PASS: all nine exact integer contradictions")


if __name__ == "__main__":
    main()
