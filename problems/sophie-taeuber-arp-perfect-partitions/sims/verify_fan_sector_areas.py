#!/usr/bin/env python3
"""Exhaustively check the six fan-sector shoelace formulae in a fundamental chamber."""

def cross(a, b):
    return a[0] * b[1] - a[1] * b[0]


def area_units(poly):
    return sum(cross(poly[i], poly[(i + 1) % len(poly)]) for i in range(len(poly)))


def sector_polygons(n, x, y):
    o = (x, y)
    v0, v1, v2 = (n, 0), (0, n), (-n, n)
    v3, v4, v5 = (-n, 0), (0, -n), (n, -n)
    p0 = (n - y, y)
    p1 = (x, n - x)
    p2 = (x + y - n, n)
    p3 = (-n, y)
    p4 = (x, -n)
    p5 = (n, x + y - n)
    return [
        [o, p0, p1],
        [o, p1, v1, p2],
        [o, p2, v2, p3],
        [o, p3, v3, v4, p4],
        [o, p4, v5, p5],
        [o, p5, v0, p0],
    ]


def expected(n, x, y):
    return [
        (n - x - y) ** 2,
        (n - y) ** 2 - x ** 2,
        n ** 2 + 2 * n * x - 2 * x * y - y ** 2,
        n ** 2 + 2 * n * (x + y) + 2 * x * y,
        n ** 2 + 2 * n * y - x ** 2 - 2 * x * y,
        (n - x) ** 2 - y ** 2,
    ]


def main(limit=50):
    cases = 0
    for n in range(1, limit + 1):
        for x in range(n):
            for y in range(x, n - x):
                if x + y >= n:
                    continue
                actual = [area_units(p) for p in sector_polygons(n, x, y)]
                want = expected(n, x, y)
                assert actual == want, (n, x, y, actual, want)
                assert sum(actual) == 6 * n * n, (n, x, y, actual)
                assert all(a > 0 for a in actual), (n, x, y, actual)
                cases += 1
    print(f"PASS: {cases} interior lattice points checked for n <= {limit}")


if __name__ == "__main__":
    main()
