#!/usr/bin/env python3
"""Exact checks for the Agent 41 Stirling P47 coefficient search."""
from __future__ import annotations

import math
import sys
from pathlib import Path


def read_rows(path: str) -> dict[int, list[int]]:
    rows: dict[int, list[int]] = {}
    for line in Path(path).read_text().splitlines():
        fields = line.split()
        if not fields or fields[0] != "ROW":
            continue
        n = int(fields[1])
        if n in rows:
            raise AssertionError(f"duplicate ROW {n}")
        rows[n] = [int(x) for x in fields[2:]]
    return rows


def catalan(n: int) -> int:
    return math.comb(2 * n, n) // (n + 1)


def check(rows: dict[int, list[int]], nmax: int) -> None:
    expected = set(range(nmax + 1))
    if set(rows) != expected:
        missing = sorted(expected - set(rows))
        extra = sorted(set(rows) - expected)
        raise AssertionError(f"row index mismatch; missing={missing[:10]}, extra={extra[:10]}")

    mass = 1
    ordinary_lc_failures = []
    for n in range(nmax + 1):
        if n:
            mass *= 2 * n - 1
        p = rows[n]
        if len(p) != n + 1:
            raise AssertionError(f"row {n}: expected {n+1} coefficients, got {len(p)}")
        if any(x < 0 for x in p):
            raise AssertionError(f"row {n}: negative coefficient")
        if sum(p) != mass:
            raise AssertionError(f"row {n}: total mass mismatch")
        if n == 0:
            if p != [1]:
                raise AssertionError(f"row 0 mismatch: {p}")
        else:
            if p[0] != 0:
                raise AssertionError(f"row {n}: zero-luck coefficient should vanish")
            if p[1] != math.factorial(n - 1):
                raise AssertionError(f"row {n}: one-luck coefficient mismatch")
            if p[n] != catalan(n):
                raise AssertionError(f"row {n}: all-lucky coefficient mismatch")

        peak = max(p)
        left = p.index(peak)
        right = len(p) - 1 - p[::-1].index(peak)
        for k in range(left):
            if p[k] > p[k + 1]:
                raise AssertionError(
                    f"UNIMODALITY COUNTEREXAMPLE n={n}, k={k}: "
                    f"a[k]={p[k]} > a[k+1]={p[k+1]} before first maximum {left}"
                )
        for k in range(right, n):
            if p[k] < p[k + 1]:
                raise AssertionError(
                    f"UNIMODALITY COUNTEREXAMPLE n={n}, k={k}: "
                    f"a[k]={p[k]} < a[k+1]={p[k+1]} after last maximum {right}"
                )

        for k in range(1, n):
            if p[k] * p[k] < p[k - 1] * p[k + 1]:
                ordinary_lc_failures.append((n, k))

        if n in (32, 64, 100, 150, 200, nmax):
            print(f"ROW {n}: mode interval [{left},{right}], max={peak}")

    print(f"PASS exact total mass, endpoint identities, and unimodality for rows 0..{nmax}")
    print(f"ordinary log-concavity failures in this range: {len(ordinary_lc_failures)}")
    if ordinary_lc_failures:
        print("first ordinary-LC failures:", ordinary_lc_failures[:10])


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit("usage: verify_agent41_p47_unimodality.py ROWS_FILE NMAX")
    check(read_rows(sys.argv[1]), int(sys.argv[2]))
