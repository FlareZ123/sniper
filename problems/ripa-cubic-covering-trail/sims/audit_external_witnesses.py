#!/usr/bin/env python3
"""Independent exact-arithmetic audit of the published 22/23-link witnesses."""
from itertools import product

GRID = tuple(product(range(4), repeat=3))

TRAIL22 = (
    (3,3,1),(-1,3,1),(2,0,1),(2,4,3),(2,0,3),(-1,0,0),
    (3,0,0),(0,3,3),(0,0,3),(3,3,0),(0,3,0),(3,-6,3),
    (3,4,3),(0,1,0),(4,1,0),(1,4,3),(1,-1,3),(4,2,0),
    (0,2,0),(0,0,2),(0,5,2),(3,-1,2),(3,3,2),
)

TRAIL23 = (
    (1,1,3),(1,1,0),(1,3,0),(4,3,3),(0,3,3),(3,0,0),
    (3,4,0),(3,0,4),(0,3,1),(0,0,1),(4,0,1),(0,4,1),
    (4,2,3),(0,2,3),(0,0,3),(3,0,3),(0,3,0),(0,0,0),
    (2,0,0),(2,4,0),(4,0,2),(0,0,2),(0,4,2),(3,1,2),
)


def sub(a, b):
    return tuple(x - y for x, y in zip(a, b))


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def cross(a, b):
    return (
        a[1] * b[2] - a[2] * b[1],
        a[2] * b[0] - a[0] * b[2],
        a[0] * b[1] - a[1] * b[0],
    )


def on_segment(point, start, end):
    direction = sub(end, start)
    offset = sub(point, start)
    if direction == (0, 0, 0):
        return point == start
    if cross(offset, direction) != (0, 0, 0):
        return False
    projection = dot(offset, direction)
    length_squared = dot(direction, direction)
    return 0 <= projection <= length_squared


def covered_points(trail):
    return {
        point
        for point in GRID
        if any(on_segment(point, a, b) for a, b in zip(trail, trail[1:]))
    }


def supports_are_pairwise_distinct(trail):
    supports = []
    for start, end in zip(trail, trail[1:]):
        direction = sub(end, start)
        if direction == (0, 0, 0):
            return False
        for other_start, other_direction in supports:
            if (
                cross(direction, other_direction) == (0, 0, 0)
                and cross(sub(other_start, start), direction) == (0, 0, 0)
            ):
                return False
        supports.append((start, direction))
    return True


def audit(name, trail, expected_count):
    assert len(trail) - 1 == expected_count
    assert all(a != b for a, b in zip(trail, trail[1:]))
    assert supports_are_pairwise_distinct(trail)
    covered = covered_points(trail)
    omitted = set(GRID) - covered
    assert len(covered) == (63 if expected_count == 22 else 64)
    if expected_count == 22:
        assert omitted == {(3, 0, 1)}
    else:
        assert omitted == set()
        assert all(0 <= coordinate <= 4 for vertex in trail for coordinate in vertex)
    print(
        f"{name}: {expected_count} links, {len(covered)}/64 points, "
        f"omitted={sorted(omitted)}, pairwise_distinct_supports=True"
    )


if __name__ == "__main__":
    audit("published 22-link maximum partial trail", TRAIL22, 22)
    audit("published 23-link covering trail", TRAIL23, 23)
    print("PASS: exact integer/rational incidence audit")
