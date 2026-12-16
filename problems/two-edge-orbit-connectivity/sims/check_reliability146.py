#!/usr/bin/env python3
"""Exact two-state connected-induced-subgraph formula and literal checks."""

from __future__ import annotations

import argparse
import json
import math
import time

from check_minimum_cuts146 import adjacency, component_sizes


def trim(p: list[int]) -> list[int]:
    while len(p) > 1 and p[-1] == 0:
        p.pop()
    return p


def add(*polys: list[int]) -> list[int]:
    out = [0] * max(map(len, polys))
    for p in polys:
        for i, value in enumerate(p):
            out[i] += value
    return trim(out)


def scale(p: list[int], factor: int) -> list[int]:
    return trim([factor * x for x in p])


def multiply(p: list[int], q: list[int]) -> list[int]:
    out = [0] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i + j] += x * y
    return trim(out)


def recurrence(first: list[int], second: list[int], t: list[int], u: list[int], last: int) -> list[list[int]]:
    seq = [first, second]
    for m in range(2, last + 1):
        seq.append(add(multiply(t, seq[-1]), multiply(u, seq[-2])))
    return seq


def connected_polynomial(a: int, n: int) -> list[int]:
    """Coefficient k counts nonempty connected vertex subsets of size k."""
    assert a >= 3 and n >= 4
    robust = [0, 0] + [math.comb(a, k) for k in range(2, a + 1)]
    h = add(robust, [0, a])
    t = add(robust, [0, a - 1])
    u = [0] + robust
    paths = recurrence([1], h, t, u, n)
    traces = recurrence([2], t, t, u, n)
    singleton_entry = recurrence([1], [0, a - 1], t, u, n)
    exceptional = [0] * (n + 1)
    exceptional[n] = -(n - 1) * (a - 1) * ((-1) ** n)
    result = add(
        scale(add(*paths[1:n]), n),
        traces[n],
        scale([0] + singleton_entry[n - 1], n),
        exceptional,
    )
    assert len(result) == a * n + 1
    assert result[0] == 0 and result[-1] == 1 and min(result) >= 0
    # Independent consequences of the minimum-cut theorem.
    for k in range(a * n - 2 * a + 1, a * n + 1):
        assert result[k] == math.comb(a * n, k)
    count = n * (n - 3) // 2 + (3 * n if a == 3 else 0)
    assert math.comb(a * n, 2 * a) - result[a * n - 2 * a] == count
    return result


def check(a: int, n: int) -> dict:
    started = time.monotonic()
    expected = connected_polynomial(a, n)
    adj = adjacency(a, n)
    actual = [0] * (a * n + 1)
    for alive in range(1, 1 << (a * n)):
        if len(component_sizes(adj, alive)) == 1:
            actual[alive.bit_count()] += 1
    assert actual == expected, (a, n, actual, expected)
    return {"a": a, "n": n, "vertices": a * n,
            "checked_nonempty_subsets": (1 << (a * n)) - 1,
            "connected_subset_count": sum(actual),
            "connected_size_coefficients": actual,
            "seconds": round(time.monotonic() - started, 6), "status": "PASS"}


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("cases", nargs="*", default=["3:4", "3:5", "3:6", "4:4", "4:5", "5:4"])
    parser.add_argument("--output")
    args = parser.parse_args()
    cases = []
    for item in args.cases:
        row = check(*map(int, item.split(":")))
        cases.append(row)
        print(json.dumps({key: value for key, value in row.items() if key != "connected_size_coefficients"}), flush=True)
    out = {"checker": "independent_agent146_vertex_reliability", "cases": cases,
           "total_nonempty_subsets": sum(c["checked_nonempty_subsets"] for c in cases), "status": "PASS"}
    if args.output:
        with open(args.output, "w", encoding="utf-8") as handle:
            json.dump(out, handle, indent=2, sort_keys=True)
            handle.write("\n")
    print(json.dumps({"total_nonempty_subsets": out["total_nonempty_subsets"], "status": "PASS"}), flush=True)


if __name__ == "__main__":
    main()
