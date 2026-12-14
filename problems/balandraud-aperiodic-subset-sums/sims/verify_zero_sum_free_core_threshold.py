from math import isqrt


def target_floor(m: int) -> int:
    return (m + 1) ** 2 // 4


def universal_threshold(m: int) -> int:
    q = 2 * target_floor(m) - 2 * m - 1
    assert q > 0
    s = isqrt(q)
    return 1 + s + (s * s < q)


def minimality_threshold(m: int) -> int:
    # ceil(2(m+1)/3)
    return (2 * (m + 1) + 2) // 3


def universal_condition(m: int, d: int) -> bool:
    return d * d // 2 + m - d + 1 >= target_floor(m)


def minimality_condition(m: int, d: int) -> bool:
    return d * d // 2 + (m - d + 1) ** 2 // 4 + 1 >= target_floor(m)


def check(limit: int = 5000) -> None:
    for m in range(4, limit + 1):
        du = universal_threshold(m)
        assert universal_condition(m, du)
        if du > 1:
            assert not universal_condition(m, du - 1)

        dm = minimality_threshold(m)
        assert dm <= m
        for d in range(dm, m + 1):
            assert minimality_condition(m, d), (m, d, dm)


if __name__ == "__main__":
    check()
    print("verified integer threshold inequalities for every m<=5000")
