from math import gcd


def ceildiv(a: int, b: int) -> int:
    return -(-a // b)


def degree_profile_bound(v: int, q: int) -> int:
    assert 2 <= q <= v
    return min(
        q * (v - t) + ceildiv(max(0, (2 * q + 1) * t - q * v), 2)
        for t in range(q, v + 1)
    )


def high_h_bound(s: int, m: int) -> tuple[int, int, int, int]:
    assert s >= 2 and 2 * s < m <= 2 * s * s
    g = gcd(m, 2 * s)
    q = ceildiv(m, 2 * s)
    p = max(degree_profile_bound(4 * s, q), ceildiv(m * (4 * s - 1), 3 * s))
    h = max(degree_profile_bound(2 * s, q), ceildiv(m * (2 * s - 1), 2 * s))
    return 18 * m + 12 * s - 6 * g + 4 * p + h, p, h, g


def main() -> None:
    assert degree_profile_bound(8, 2) == 10
    assert degree_profile_bound(4, 2) == 5
    assert degree_profile_bound(12, 2) == 15
    assert degree_profile_bound(6, 2) == 8
    assert degree_profile_bound(12, 3) == 21
    assert degree_profile_bound(6, 3) == 11

    examples = {
        (2, 5): (150, 10, 5, 1),
        (2, 7): (190, 10, 6, 1),
        (3, 7): (224, 15, 8, 1),
        (3, 10): (273, 15, 9, 2),
        (3, 13): (359, 21, 11, 1),
    }
    for (s, m), expected in examples.items():
        actual = high_h_bound(s, m)
        assert actual == expected, ((s, m), actual, expected)

    checked = 0
    for s in range(2, 41):
        for m in range(2 * s + 1, 2 * s * s + 1):
            bound, p, h, g = high_h_bound(s, m)
            base = 30 * s + 18 * m - 6 * g - 5
            assert bound >= base + 10, (s, m, bound, base, p, h, g)
            assert p >= 4 * s + 1 and h >= 2 * s + 1
            checked += 1
    print(f"PASS exact high-h arithmetic: {checked} parameter pairs")
    for key, value in examples.items():
        print(key, value)


if __name__ == "__main__":
    main()
