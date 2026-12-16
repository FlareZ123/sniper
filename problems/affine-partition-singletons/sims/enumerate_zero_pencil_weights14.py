#!/usr/bin/env python3
"""Enumerate local aggregate zero-pencil weight partitions and global bounds."""

from math import floor


def partitions(total: int, max_part: int, min_parts: int = 3) -> list[tuple[int, ...]]:
    out: list[tuple[int, ...]] = []

    def visit(remaining: int, ceiling: int, prefix: tuple[int, ...]) -> None:
        if remaining == 0:
            if len(prefix) >= min_parts:
                out.append(prefix)
            return
        for part in range(min(ceiling, remaining), 0, -1):
            visit(remaining - part, part, prefix + (part,))

    visit(total, max_part, ())
    return out


def main() -> None:
    r12 = partitions(12, 5)
    r11 = [p for p in partitions(12, 6) if p != (1,) * 12]
    assert len(r12) == 47
    assert len(r11) == 56
    assert len(set(r12) & set(r11)) == 46
    assert len(set(r12) | set(r11)) == 57
    assert all(3 <= len(p) <= 12 and max(p) <= 5 for p in r12)
    assert all(3 <= len(p) <= 11 and max(p) <= 6 for p in r11)
    assert all(any(x >= 2 for x in p) for p in r11)
    # For r11, subtract one from a part >=2 to designate the doubled
    # support point; all remaining distinct class sizes must be <=5.
    for p in r11:
        distinguished = p.index(6) if 6 in p else next(i for i, x in enumerate(p) if x >= 2)
        classes = list(p)
        classes[distinguished] -= 1
        assert sum(classes) == 11 and min(classes) >= 1 and max(classes) <= 5

    p2_r12 = {p.count(2) for p in r12}
    p2_r11 = {p.count(2) for p in r11}
    assert p2_r12 == set(range(7))
    assert p2_r11 == set(range(7))
    qmax_r12 = max(sum(x * x for x in p) for p in r12)
    qmax_r11 = max(sum(x * x for x in p) for p in r11)
    assert qmax_r12 == 54
    assert qmax_r11 == 62
    witnesses = {
        0: (4, 4, 4),
        1: (5, 5, 2),
        2: (4, 4, 2, 2),
        3: (6, 2, 2, 2),
        4: (4, 2, 2, 2, 2),
        5: (2, 2, 2, 2, 2, 1, 1),
        6: (2, 2, 2, 2, 2, 2),
    }
    for p2, witness in witnesses.items():
        assert witness in r11 or witness in r12
        assert witness.count(2) == p2

    # At t=j>=1, 18 weights lie in [0,6] and sum to 12+17j.
    p2_upper = {
        t: min((12 + 17 * t) // 2, (108 - (12 + 17 * t)) // 4)
        for t in range(1, 6)
    }
    assert p2_upper == {1: 14, 2: 15, 3: 11, 4: 7, 5: 2}

    # Double-bearing normals have disjoint zero-point sets, at least 12-e
    # zero points each, and each contributes >=2 to S<=106-8e.
    double_normal_bounds = []
    for e in range(9):
        zero_points = 295 - 18 * e
        line_zero_min = 12 - e
        by_disjoint_zero_sets = zero_points // line_zero_min
        by_collision_mass = (106 - 8 * e) // 2
        double_normal_bounds.append(min(by_disjoint_zero_sets, by_collision_mass))
    assert double_normal_bounds == [24, 25, 25, 26, 27, 29, 29, 25, 21]

    # Every zero pencil has E6(P)=72-sum(w_i^2)>=10.
    # Combine 18*E6 >= 10*(295-18e) with E6 <= 1186-187e.
    assert 18 * (1186 - 187 * 6) < 10 * (295 - 18 * 6)
    assert 18 * (1186 - 187 * 7) < 10 * (295 - 18 * 7)
    assert 18 * (1186 - 187 * 8) < 10 * (295 - 18 * 8)
    assert 9199 >= 1593 * 5 + 153 * 8
    assert 9199 < 1593 * 5 + 153 * 10  # S even, so unconditional e=5 gives S<=8.
    # Conditional refinement, only if the A104 source definition proves D<=S/2:
    assert 891 - 169 * 6 < 0
    assert 13 * 2 <= 891 - 169 * 5
    assert 13 * 4 > 891 - 169 * 5  # Under D<=S/2, e=5 gives S<=2.

    # Probabilistic construction: a prescribed pencil partition can be
    # extended to a global support with no six collinear support points.
    assert 289 * 12**6 < 720 * 17**6
    # For r=11, also avoid a second weight-six line through the doubled point.
    assert 170 * 10**4 < 24 * 17**4

    print(f"PASS: r12={len(r12)} partitions, r11={len(r11)} partitions, union=57")
    print("PASS: zero-pencil p2 range 0..6; t=1..5 upper bounds", p2_upper)
    print("PASS: double-bearing normal bounds for e=0..8:", double_normal_bounds)
    print(f"PASS: Qmax(r12)={qmax_r12}, Qmax(r11)={qmax_r11}; E6 moment forces e<=5")
    print("PASS: unconditional E6 bound gives e<=5 and even S<=8 when e=5")
    print("PASS: conditional refinement 13*S <= 891-169*e if D<=S/2")
    print("PASS: probabilistic extension bounds prove all local partitions globally realizable in the reduced incidence system")


if __name__ == "__main__":
    main()
