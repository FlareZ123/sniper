#!/usr/bin/env python3
"""Literal integer replay of the H93 four-nine term layers and length budget.

Preserves Agent 33's phase inequalities and checks the full admissible row
universe independently using range lengths, including the endpoint d=400.
No solver, non-stdlib package, or mathematical completeness claim.
"""
from collections import Counter

N = 2000


def require(condition, detail):
    if not condition:
        raise AssertionError(detail)


def main():
    middle = range(223, 501)
    floors = {d: N // d for d in middle}
    histogram = Counter(floors.values())
    require(histogram == {8: 28, 7: 35, 6: 48, 5: 67, 4: 100}, histogram)
    require(floors[400] == 5 and floors[401] == 4, "floor-band boundary")
    baseline = 4 * 9 + sum(floors.values()) + 93 * 4
    quota = N - baseline
    require((sum(floors.values()), baseline, quota) == (1492, 1900, 100),
            (sum(floors.values()), baseline, quota))

    phases = Counter()
    floor_moduli = set()
    long_moduli = set()
    long_phases = 0
    for d in range(201, 630):
        q, r = divmod(N, d)
        for a in range(1, d + 1):
            row = range(a, N + 1, d)
            k = len(row)
            require(k == q + (a <= r), ("length formula", d, a, k, q, r))
            if d <= 222 and k == 9:
                phases["low"] += 1
                require(225 <= row[1] <= 444 and row[2] >= 447,
                        ("low layers", d, a))
            elif 223 <= d <= 500 and 4 <= k <= 8:
                phases["middle"] += 1
                require(row[1] >= 224 and row[2] >= 447,
                        ("middle layers", d, a))
                if k == q:
                    floor_moduli.add(d)
                else:
                    long_moduli.add(d)
                    long_phases += 1
            elif d >= 501 and k == 4:
                phases["high"] += 1
                require(a <= 497 and row[1] >= 502 and row[2] >= 1003,
                        ("high layers", d, a))
    require(phases == {"low": 2530, "middle": 97473, "high": 39345}, phases)
    require(sum(phases.values()) == 139348, phases)
    require(floor_moduli == set(middle), "every mandatory modulus has a floor row")
    expected_long = set(range(251, 400)) | set(range(401, 500))
    require(long_moduli == expected_long and len(long_moduli) == 248,
            ("long-eligible moduli", sorted(long_moduli ^ expected_long)))
    require(long_phases == 42059, long_phases)
    require(baseline + 100 == N and baseline + 101 == N + 1,
            "100 is required; 101 overfills")

    rows = 4 + 278 + 93
    extra_starts = rows - 223
    t_min = 223 - extra_starts
    t_max = t_min + 54
    require((rows, extra_starts, t_min, t_max, t_min - 4, t_max - 4) ==
            (375, 152, 71, 125, 67, 121), "second-term budget")
    print("PASS H93 literal rows: low=2530 middle=97473 high=39345 total=139348")
    print("PASS H93 floor histogram: 8:28 7:35 6:48 5:67 4:100; sum=1492")
    print("PASS H93 baseline=1900 long-quota=100 eligible-moduli=248 long-phases=42059")
    print("PASS H93 layers: 223 initial starts; 71..125 second terms, 67..121 middle")


if __name__ == "__main__":
    main()
