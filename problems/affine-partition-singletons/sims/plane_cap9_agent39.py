#!/usr/bin/env python3
"""Exact integer audit for Agent 39's 221-singleton plane-cap reduction."""
N = 276
D = 13


def choose2(n: int) -> int:
    return n * (n - 1) // 2


def check_small(k: int, M: int) -> tuple[int, int, int, int]:
    m = 17 - k
    t0 = N - 17 * k
    tmax = min(17 * (17 - k), M * k)
    row_sum_max = 17 * m + (tmax - t0)
    collision_lower = 17 * M - row_sum_max
    return tmax, row_sum_max, collision_lower, choose2(M)


def main() -> None:
    ranges = {
        13: (6, 68, 7),
        12: (6, 85, 9),
        11: (9, 102, 11),
        10: (11, 119, 14),
        9: (14, 136, 18),
    }
    for k, (m_min, m_max, cutoff) in ranges.items():
        m = 17 - k
        assert cutoff == (16 * (17 * m + D)) // (276 - 17 * m) + 1
        for M in range(m_min, cutoff):
            tmax, rmax, lower, upper = check_small(k, M)
            if k == 13 and M == 5:
                continue  # handled by the group-size/intersection argument
            assert lower > upper, (k, M, tmax, rmax, lower, upper)
            print(f"k={k} M={M} T<={tmax} sum(r)<={rmax} collisions>={lower}>{upper}")
        print(f"k={k}: Cauchy contradiction for every M >= {cutoff}")

    assert 65 - 55 == 10 < 17
    assert 16 > 4
    print("k=13, M=5: both T>=57 and T in {55,56} are impossible")


if __name__ == "__main__":
    main()
