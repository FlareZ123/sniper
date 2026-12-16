#!/usr/bin/env python3
"""Independent verifier for a CP-SAT H93 candidate partition."""
from __future__ import annotations

import json
import sys
from collections import Counter
from pathlib import Path

N = 2000


def expected_long_middle() -> int:
    # Independently derive the baseline from literal shortest full rows.
    floor_sum = sum(len(range(d, N + 1, d)) for d in range(223, 501))
    quota = N - (4 * 9 + floor_sum + 93 * 4)
    if (floor_sum, quota) != (1492, 100):
        raise AssertionError(("H93 length budget", floor_sum, quota))
    return quota


def main(path: str) -> None:
    if not __debug__:
        raise RuntimeError("candidate checks must not run with Python -O")
    data = json.loads(Path(path).read_text())
    rows = data["rows"]
    assert len(rows) == 375

    seen_d = set()
    cover = [0] * (N + 1)
    groups = Counter()
    long_middle = 0
    second_band = 0
    middle_second = 0
    starts = set()

    for row in rows:
        a, d, k, group = row["a"], row["d"], row["k"], row["group"]
        assert 1 <= a <= d <= 629
        assert d not in seen_d
        seen_d.add(d)
        assert k == (N - a) // d + 1
        groups[group] += 1
        starts.add(a)

        if group == "low":
            assert 201 <= d <= 222 and k == 9
        elif group == "middle":
            assert 223 <= d <= 500 and 4 <= k <= 8
            long_middle += k > N // d
            if 223 <= d <= 445 and 224 <= a + d <= 446:
                middle_second += 1
        elif group == "high":
            assert 501 <= d <= 629 and k == 4
        else:
            raise AssertionError(f"unknown group {group!r}")

        if 224 <= a + d <= 446:
            second_band += 1

        for j in range(k):
            cover[a + j * d] += 1

    assert groups == Counter({"low": 4, "middle": 278, "high": 93})
    assert long_middle == expected_long_middle()
    assert all(v == 1 for v in cover[1:])
    assert set(range(1, 224)).issubset(starts)
    assert all(a <= 500 for a in starts)
    assert 71 <= second_band <= 125
    assert 67 <= middle_second <= 121
    print(
        f"PASS: {len(rows)} disjoint rows cover [1,{N}]; "
        f"long_middle={long_middle}; second_band={second_band}; "
        f"middle_second={middle_second}."
    )


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: verify_h93_solution.py h93_solution.json")
    main(sys.argv[1])
