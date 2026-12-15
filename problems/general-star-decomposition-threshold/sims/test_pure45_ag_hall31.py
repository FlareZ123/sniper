#!/usr/bin/env python3
"""Exhaustive Hall-cut replay for the AG(2,4) pure (4,5) factor witness."""


def gf4_add(a, b):
    if a == 0:
        return b
    if b == 0:
        return a
    if a == b:
        return 0
    return {(1, 2): 3, (2, 1): 3, (1, 3): 2, (3, 1): 2}.get((a, b), 1)


def gf4_mul(a, b):
    if a == 0 or b == 0:
        return 0
    if a == 1:
        return b
    if b == 1:
        return a
    return {(2, 2): 3, (2, 3): 1, (3, 2): 1, (3, 3): 2}[(a, b)]


def incident(point, line):
    return gf4_add(
        gf4_add(gf4_mul(point[0], line[0]), gf4_mul(point[1], line[1])),
        gf4_mul(point[2], line[2]),
    ) == 0


def main():
    points = [(1, y, z) for y in range(4) for z in range(4)] + [(0, 1, z) for z in range(4)]
    lines = [(0, 0, 1)] + [(0, 1, z) for z in range(1, 4)] + [(1, y, z) for y in range(4) for z in range(1, 4)]
    selected = [
        ((1, 3, 0), (0, 0, 1)), ((1, 1, 0), (0, 0, 1)),
        ((1, 0, 0), (0, 1, 1)), ((1, 1, 1), (0, 1, 1)),
        ((1, 3, 2), (0, 1, 2)), ((1, 0, 0), (0, 1, 2)),
        ((1, 0, 0), (0, 1, 3)), ((1, 1, 2), (0, 1, 3)),
        ((1, 0, 1), (1, 0, 1)), ((1, 1, 1), (1, 0, 1)),
        ((1, 0, 3), (1, 0, 2)), ((1, 1, 3), (1, 0, 2)),
        ((1, 3, 2), (1, 0, 3)), ((1, 0, 2), (1, 0, 3)),
        ((1, 3, 2), (1, 1, 1)), ((1, 0, 1), (1, 1, 1)),
        ((1, 0, 3), (1, 1, 2)), ((1, 1, 0), (1, 1, 2)),
        ((1, 0, 2), (1, 1, 3)), ((1, 1, 0), (1, 1, 3)),
        ((1, 3, 0), (1, 2, 1)), ((1, 1, 3), (1, 2, 1)),
        ((1, 3, 0), (1, 2, 2)), ((1, 1, 2), (1, 2, 2)),
        ((1, 3, 0), (1, 2, 3)), ((1, 1, 1), (1, 2, 3)),
        ((1, 0, 1), (1, 3, 1)), ((1, 1, 2), (1, 3, 1)),
        ((1, 3, 2), (1, 3, 2)), ((1, 0, 3), (1, 3, 2)),
        ((1, 0, 2), (1, 3, 3)), ((1, 1, 3), (1, 3, 3)),
    ]
    point_degree = {p: sum(q == p for q, _ in selected) for p in points}
    line_degree = {l: sum(q == l for _, q in selected) for l in lines}
    assert len(points) == 20 and len(lines) == 16 and len(selected) == 32
    assert set(line_degree.values()) == {2}
    assert set(point_degree.values()) == {0, 3, 4}

    inactive = {p for p in points if point_degree[p] == 0}
    residual = {l: {p for p in points if p not in inactive and incident(p, l)} for l in lines}
    a_count = {l: sum(incident(p, l) for p in inactive) for l in lines}
    slots = {l: 3 - a_count[l] for l in lines}
    assert len(inactive) == 10
    # A simpler zero-slot factor: the last eight listed points (the affine
    # row y=3 plus the four points at infinity) meet every line twice.
    simple_active = set(points[12:])
    simple_A = set(points[:12])
    assert len(simple_active) == 8 and len(simple_A) == 12
    assert all(sum(incident(p, l) for p in simple_A) == 3 for l in lines)
    assert all(sum(incident(p, l) for p in simple_active) == 2 for l in lines)
    assert sorted(a_count.values()) == [2] * 8 + [3] * 8
    assert sorted(slots.values()) == [0] * 8 + [1] * 8
    assert all(len(residual[l]) == 5 - a_count[l] for l in lines)

    matching = [
        ((0, 0, 1), (1, 0, 0)), ((1, 2, 1), (1, 0, 1)),
        ((1, 2, 3), (1, 0, 2)), ((1, 2, 2), (1, 0, 3)),
        ((1, 0, 3), (1, 1, 2)), ((1, 1, 1), (1, 1, 0)),
        ((1, 3, 2), (1, 1, 1)), ((0, 1, 2), (1, 1, 3)),
    ]
    assert len({l for l, _ in matching}) == len(matching) == 8
    assert len({p for _, p in matching}) == 8
    assert all(slots[l] == 1 and p in residual[l] for l, p in matching)

    minimum_nonempty_slack = len(points)
    checked = 0
    for mask in range(1, 1 << len(lines)):
        chosen = [lines[i] for i in range(len(lines)) if mask >> i & 1]
        demand = sum(slots[l] for l in chosen)
        union = set().union(*(residual[l] for l in chosen))
        slack = len(union) - demand
        assert slack >= 0, (chosen, demand, len(union))
        minimum_nonempty_slack = min(minimum_nonempty_slack, slack)
        checked += 1
    assert checked == 65535
    assert minimum_nonempty_slack == 2
    print("PASS: AG(2,4) Hall matching; all 65,535 nonempty cuts; minimum slack 2")


if __name__ == "__main__":
    main()
