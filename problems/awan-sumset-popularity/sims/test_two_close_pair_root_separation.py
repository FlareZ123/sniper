"""Finite regression checks for the two-close-pair root-separation lemma.

These tests check the exact positive-part inequalities used in the proof.
They are sanity checks, not a substitute for the analytic argument.
"""
from itertools import product


def pos(x: int) -> int:
    return max(x, 0)


def weight(v):
    return sum(pos(x) for x in v)


def test_positive_part_increment_bounds():
    for x in range(-20, 21):
        for d in range(-20, 21):
            assert pos(x + d) - pos(x) <= pos(d)
            assert pos(x - d) - pos(x) <= pos(-d)


def test_same_side_right_forces_shorter_v_plus_u():
    checked = 0
    for u in product(range(-3, 4), repeat=5):
        if sum(u) != 0:
            continue
        if not (u[0] > 0 > u[1] and u[2] > 0 > u[3]):
            continue

        rhs = u[1] + u[3] + pos(u[4])
        assert rhs < 0

        # All four close-pair roots are strictly to the right of 1:
        # v_i + u_i < 0 for positive u_i, and v_j + u_j > 0
        # for negative u_j. The fifth entry enforces sum(v) = 0.
        v = [-u[0] - 1, -u[1] + 1, -u[2] - 1, -u[3] + 1, 0]
        v[4] = -sum(v[:4])
        assert weight([v[r] + u[r] for r in range(5)]) - weight(v) <= rhs
        assert weight([v[r] + u[r] for r in range(5)]) < weight(v)
        checked += 1
    assert checked > 0


def test_same_side_left_forces_shorter_v_minus_u():
    checked = 0
    for u in product(range(-3, 4), repeat=5):
        if sum(u) != 0:
            continue
        if not (u[0] > 0 > u[1] and u[2] > 0 > u[3]):
            continue

        rhs = -u[0] - u[2] + pos(-u[4])
        assert rhs < 0

        # All four close-pair roots are strictly to the left of -1.
        v = [u[0] + 1, u[1] - 1, u[2] + 1, u[3] - 1, 0]
        v[4] = -sum(v[:4])
        assert weight([v[r] - u[r] for r in range(5)]) - weight(v) <= rhs
        assert weight([v[r] - u[r] for r in range(5)]) < weight(v)
        checked += 1
    assert checked > 0


def test_large_pair_sum_forces_roots_outside_two():
    checked = 0
    for u in product(range(-3, 4), repeat=5):
        if sum(u) != 0:
            continue
        if not (u[0] > 0 > u[1] and u[2] > 0 > u[3]):
            continue
        U = weight(u)
        if U == 0:
            continue
        for ri in range(-20, 21):
            for rj in range(max(-20, ri - 2), min(20, ri + 2) + 1):
                C = -u[0] * ri - u[1] * rj
                if abs(C) >= 10 * U:
                    assert abs(ri) >= 4
                    assert abs(rj) >= 2
                    assert (ri > 0 and rj > 0) or (ri < 0 and rj < 0)
                    checked += 1
    assert checked > 0


if __name__ == "__main__":
    test_positive_part_increment_bounds()
    test_same_side_right_forces_shorter_v_plus_u()
    test_same_side_left_forces_shorter_v_minus_u()
    test_large_pair_sum_forces_roots_outside_two()
    print("two-close-pair root-separation checks passed")
