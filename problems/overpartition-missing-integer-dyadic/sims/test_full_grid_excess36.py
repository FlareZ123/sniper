#!/usr/bin/env python3
"""Exact arithmetic regression for the full 3/5 Deuring-excess strip."""
from itertools import product

def v2(n: int) -> int:
    assert n > 0
    return (n & -n).bit_length() - 1

def deuring_I(b: int, c: int) -> int:
    assert b >= 1 and c >= 0
    if c == 0:
        return (1 << (3**b)) - (1 << (3 ** (b - 1)))
    return ((1 << (3**b * 5**c)) - (1 << (3 ** (b - 1) * 5**c))
            - (1 << (3**b * 5 ** (c - 1))) + (1 << (3 ** (b - 1) * 5 ** (c - 1))))

def excess(omega: int, s: int, u: int) -> int:
    assert omega >= 1 and s >= 0 and u % 2 == 1
    return (1 << (omega - 1)) * ((1 << s) * u - 1)

def expected_mod8(omega: int, s: int, u: int) -> int:
    if omega == 1: return (u - 1) % 8
    if omega == 2 and s == 0: return (2 * (u - 1)) % 8
    if omega == 2 and s == 1: return 2
    if omega == 2 and s >= 2: return 6
    if omega == 3 and s == 0: return 0
    if omega == 3 and s >= 1: return 4
    return 0

def expected_mod4(omega: int, s: int, u: int) -> int:
    if omega == 1: return (u - 1) % 4
    if omega == 2 and s == 0: return 0
    if omega == 2 and s >= 1: return 2
    return 0

def check_deuring_grid():
    cases = 0
    for b in range(2, 5):
        for c in range(0, 3):
            t = 3**b * 5**c
            value = deuring_I(b, c)
            assert value % t == 0, (b, c, t)
            quotient = value // t
            assert quotient % 8 == 0, (b, c, v2(value), quotient % 8)
            expected_v2 = 3 ** (b - 1) * (5 ** (c - 1) if c else 1)
            assert v2(value) == expected_v2, (b, c, v2(value), expected_v2)
            cases += 1
    return cases, max(v2(deuring_I(b, c)) for b in range(2, 5) for c in range(3))

def check_excess_layers():
    cases = 0
    for omega, s, u in product(range(1, 8), range(0, 7), range(1, 40, 2)):
        if omega == 1 and s != 0: continue
        x = excess(omega, s, u)
        assert x % 8 == expected_mod8(omega, s, u)
        assert x % 4 == expected_mod4(omega, s, u)
        assert x % 2 == 0
        cases += 1
    return cases, 7 * 7 * 20

def check_grid_cells():
    cases = 0
    valid_pairs = [(g, e) for g, e in product(range(8), repeat=2) if (2 * g + e) % 8 == 0]
    for lower_count in range(0, 5):
        for pairs in product(valid_pairs, repeat=lower_count):
            for top_g, top_e in valid_pairs:
                cell = 2 * (2 * sum(g for g, _ in pairs) + top_g) + 2 * sum(e for _, e in pairs) + top_e
                assert cell % 8 == 0
                cases += 1
    return cases, 4

def check_adjacent_recurrence():
    cases = 0
    for f, g in product(range(0, 64, 2), repeat=2):
        if (f + g) % 8 == 0:
            assert f % 4 == g % 4
            cases += 1
    return cases


def check_adjacent_four_residues() -> int:
    cases = 0
    for f, g in product(range(0, 64, 4), repeat=2):
        if (f + g) % 8 == 0:
            assert f % 8 == g % 8
            cases += 1
    return cases

def main():
    deuring_cases, max_v2 = check_deuring_grid()
    layer_cases, layer_space = check_excess_layers()
    grid_cases, max_lower = check_grid_cells()
    adjacent_cases = check_adjacent_recurrence()
    four_cases = check_adjacent_four_residues()
    genus_cases = check_adjacent_genus_residues()
    print("FULL_GRID_EXCESS_36_PASS "
          f"deuring={deuring_cases} max_v2={max_v2} "
          f"excess_layers={layer_cases}/{layer_space} "
          f"grid_cells={grid_cases} max_lower={max_lower} "
          f"adjacent_even_pairs={adjacent_cases} "
        f"adjacent_four_pairs={four_cases} "
        f"adjacent_genus_pairs={genus_cases}")

if __name__ == "__main__":
    main()
