#!/usr/bin/env python3
"""Independent target-orbit coverage check for Agent35's exact four-target runs.

This program verifies census coverage and canonicalizes deterministic receipts.
It does NOT replace replay of the C++ occupancy search.  No SAT/UNKNOWN line is
accepted as an exclusion. Run without arguments for completed orders 27..46;
add --through-53 only after that separately bounded run finishes.
"""
from __future__ import annotations

import argparse
import hashlib
import itertools
import json
import math
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent
BALANCED = tuple(v for v in itertools.product((-1, 0, 1), repeat=4) if sum(v) == 0)
assert len(BALANCED) == 19
LINE = re.compile(
    r"(\d+) (\d+) (\d+) (\d+) (\d+) result=(SAT|UNSAT|UNKNOWN) "
    r"nodes=(\d+)(?: required_edges=(\d+))? secs=([0-9.eE+-]+)"
)


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def central(s: tuple[int, ...], n: int) -> bool:
    # This coefficient-vector construction is independent of the C++ loops
    # over ordered differences and disjoint pair sums.
    return len({sum(v * t for v, t in zip(c, s)) % n for c in BALANCED}) == 19


def target_orbits(n: int) -> tuple[set[tuple[int, ...]], set[tuple[int, ...]], int]:
    remaining = {
        (0,) + rest for rest in itertools.combinations(range(1, n), 3)
        if central((0,) + rest, n)
    }
    raw_count = len(remaining)
    units = [u for u in range(n) if math.gcd(u, n) == 1]
    searched, order3 = set(), set()
    while remaining:
        s = min(remaining)
        orbit = {
            tuple(sorted((u * (t - a)) % n for t in s))
            for u in units for a in s
        }
        # Affine images of a central set remain central and anchored.  This
        # assertion also catches accidental overlap across processed orbits.
        assert orbit <= remaining, (n, s, "orbit closure")
        remaining.difference_update(orbit)
        has_order3 = any((3 * (a - b)) % n == 0 for a, b in itertools.combinations(s, 2))
        (order3 if has_order3 else searched).add(s)
    return searched, order3, raw_count


def middle_labels(s: tuple[int, ...], n: int) -> set[int]:
    return {
        b for a, b in itertools.permutations(s, 2)
        if (c := (3 * b - 2 * a) % n) in s and c not in (a, b)
    }


def parse_log(path: Path) -> dict[tuple[int, tuple[int, ...]], dict]:
    rows = {}
    for lineno, line in enumerate(path.read_text().splitlines(), 1):
        match = LINE.fullmatch(line)
        assert match, (path.name, lineno, "unrecognized or witness line", line)
        vals = match.groups()
        n = int(vals[0])
        s = tuple(map(int, vals[1:5]))
        key = (n, s)
        assert key not in rows, (path.name, key, "duplicate")
        assert vals[5] == "UNSAT", (path.name, key, vals[5])
        row = dict(order=n, targets=list(s), surplus=n*n//729+1,
                   result=vals[5], nodes=int(vals[6]))
        if vals[7] is not None:
            row["required_edges"] = int(vals[7])
        rows[key] = row
    return rows


def parse_summary(path: Path) -> tuple[dict[int, dict[str, int]], dict[str, int]]:
    orders, total = {}, None
    for line in path.read_text().splitlines():
        kind, *fields = line.split()
        row = {key: int(value) for key, value in (part.split("=") for part in fields)}
        if kind == "SUMMARY":
            n = row.pop("n")
            assert n not in orders
            orders[n] = row
        elif kind == "TOTAL":
            assert total is None
            total = row
        else:
            raise AssertionError((path.name, "unexpected summary", line))
    assert total is not None, (path.name, "run is incomplete: no TOTAL")
    return orders, total


def check_run(source: str, log: str, summary: str, lo: int, hi: int,
              middle_cut: bool) -> dict:
    rows = parse_log(HERE/log)
    summaries, total = parse_summary(HERE/summary)
    assert set(summaries) == set(range(lo, hi+1))
    assert all(lo <= n <= hi for n, _ in rows)
    expected_keys = set()
    checked_orders = []
    for n in range(lo, hi+1):
        searched, order3, raw_count = target_orbits(n)
        expected_keys.update((n, s) for s in searched)
        d = n*n//729+1
        assert 129*d <= 13*n
        found = [row for (q, _), row in rows.items() if q == n]
        assert len(found) == len(searched), (n, "case count")
        for s in searched:
            row = rows[n, s]
            assert row["nodes"] <= 2_000_000
            if middle_cut:
                required = sum(max(d+1, 3*d) if t in middle_labels(s,n) else d+1 for t in s)
                assert row["required_edges"] == required
                if 2*required > n+d:
                    assert row["nodes"] == 0
            else:
                assert "required_edges" not in row
        actual = dict(tested=len(searched), order3_excluded=len(order3),
                      nodes=sum(r["nodes"] for r in found), unknown=0)
        stored = summaries[n].copy()
        if "delta" in stored:
            assert stored.pop("delta") == d
        assert stored == actual, (n, stored, actual)
        checked_orders.append(dict(order=n, surplus=d, central_sets=raw_count, **actual))
    assert set(rows) == expected_keys, ("missing or extra target orbits", set(rows)^expected_keys)
    assert total == dict(tested=len(rows), nodes=sum(r["nodes"] for r in rows.values()), unknown=0)
    return dict(
        range=[lo, hi], source=source, source_sha256=sha256(HERE/source),
        stdout=log, stdout_sha256=sha256(HERE/log),
        stderr=summary, stderr_sha256=sha256(HERE/summary),
        command=f"./{Path(source).stem} {lo} {hi} 2000000",
        middle_label_cut=middle_cut, orders=checked_orders, total=total,
        cases=[rows[key] for key in sorted(rows)],
    )


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--through-53", action="store_true")
    parser.add_argument("--receipt", default="four-target-efficiency-receipt35.json")
    args = parser.parse_args()
    runs = [
        ("four_ratio_pilot35.cpp", "four_ratio_pilot35.log", "four_ratio_pilot35_summary.log", 27, 38, False),
        ("four_ratio35.cpp", "four_ratio35_39_46.log", "four_ratio35_39_46_summary.log", 39, 46, False),
    ]
    if args.through_53:
        runs.append(("four_ratio_middle35.cpp", "four_ratio35_47_53.log", "four_ratio35_47_53_summary.log", 47, 53, True))
    checked = [check_run(*run) for run in runs]
    receipt = dict(
        schema="agent35-four-target-efficiency-coverage-v1",
        purpose="Complete target-orbit coverage and deterministic occupancy-search receipts; not an independent occupancy proof",
        central_coefficient_vectors=[list(c) for c in BALANCED],
        node_cap_per_case=2_000_000,
        runs=checked,
        combined=dict(tested=sum(r["total"]["tested"] for r in checked),
                      nodes=sum(r["total"]["nodes"] for r in checked),
                      order3_excluded=sum(o["order3_excluded"] for r in checked for o in r["orders"]),
                      unknown=0),
    )
    output = HERE / args.receipt
    output.write_text(json.dumps(receipt, sort_keys=True, indent=2)+"\n")
    print(json.dumps({"status":"PASS", "orders":[27,53 if args.through_53 else 46],
                      **receipt["combined"], "receipt":output.name}, sort_keys=True))


if __name__ == "__main__":
    main()
