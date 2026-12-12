#!/usr/bin/env python3
"""Verify the finite five-block, four-minus-edge zero-block remainder.

The C++ budget checker supplies the exhaustive finite range p=5..127.
Every failed budget allocation is either already covered by the <=3-run
integer theorem or is certified by the exact {0,1,p} carry normal form,
possibly after factoring the largest rising factorial R_L.
The p=4 boundary is checked directly by the same carry identity.
"""
from __future__ import annotations
import argparse
from collections import Counter
from itertools import product
from math import comb
import re
from fourrow37 import word, nruns, rankpoly, carry, div1, rise, expand


def verify_one(p: int, a: tuple[int, ...], code: int) -> str:
    w = word(a)
    if nruns(w) <= 3:
        return "run-compression"
    f = rankpoly(w)
    cert = carry(f, p)
    if cert is not None:
        assert expand(cert, p + 4, p) == f, (p, a, code, "direct")
        return "carry"
    L = max(a)
    g = f
    for s in range(1, L + 1):
        g = div1(g, s)
    reduced = carry(g, p)
    assert reduced is not None, (p, a, code, "factored carry failed")
    cert = {tuple(sorted(ww + rise(L))): multiplicity
            for ww, multiplicity in reduced.items()}
    assert expand(cert, p + 4, p) == f, (p, a, code, "factored expansion")
    return "factored-carry"


def compositions5(total: int):
    for a in range(total + 1):
        for b in range(total - a + 1):
            for c in range(total - a - b + 1):
                for d in range(total - a - b - c + 1):
                    e = total - a - b - c - d
                    yield (a, b, c, d, e)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("fail_files", nargs="+")
    ap.add_argument("--logs", nargs="+", required=True)
    ap.add_argument("--p4", action="store_true")
    ap.add_argument("--lo", type=int, default=5)
    ap.add_argument("--hi", type=int, default=127)
    args = ap.parse_args()

    expected_total = sum(comb(p + 4, 4) - comb(p - 1, 4)
                         for p in range(args.lo, args.hi + 1))
    log_total = log_fallback = 0
    log_cases_by_p = {}
    log_fallback_by_p = {}
    for path in args.logs:
        text = open(path, encoding="utf-8").read()
        cumulative = 0
        for line in text.splitlines():
            row = re.fullmatch(r"(\d+) cases=(\d+) fallback=(\d+) cumulative=(\d+)", line)
            if row:
                p, cases, fallbacks, reported_cumulative = map(int, row.groups())
                assert p not in log_cases_by_p, (p, "duplicate log range")
                cumulative += cases
                assert cumulative == reported_cumulative, (path, p, cumulative, reported_cumulative)
                log_cases_by_p[p] = cases
                log_fallback_by_p[p] = fallbacks
        match = re.search(r"TOTAL\s+(\d+)\s+fallback\s+(\d+)", text)
        assert match, f"missing TOTAL line in {path}"
        subtotal, subfallback = map(int, match.groups())
        assert subtotal == cumulative, (path, subtotal, cumulative)
        log_total += subtotal
        log_fallback += subfallback
    assert log_total == expected_total, (log_total, expected_total)
    assert set(log_cases_by_p) == set(range(args.lo, args.hi + 1))
    for p, cases in log_cases_by_p.items():
        expected = comb(p + 4, 4) - comb(p - 1, 4)
        assert cases == expected, (p, cases, expected)

    stats = Counter()
    seen = set()
    fail_by_p = Counter()
    for path in args.fail_files:
        for line_no, line in enumerate(open(path, encoding="utf-8"), 1):
            fields = list(map(int, line.split()))
            assert len(fields) == 7, (path, line_no, line)
            p, *rest = fields
            a, code = tuple(rest[:5]), rest[5]
            assert args.lo <= p <= args.hi and sum(a) == p, (p, a, code)
            assert min(a) == 0, (p, a, "expected zero-containing composition")
            key = (p, a)
            assert key not in seen, (path, line_no, key, "duplicate")
            seen.add(key)
            fail_by_p[p] += 1
            stats[verify_one(p, a, code)] += 1
    assert len(seen) == log_fallback, (len(seen), log_fallback)
    assert dict(fail_by_p) == log_fallback_by_p, (dict(fail_by_p), log_fallback_by_p)

    p4 = Counter()
    if args.p4:
        for a in compositions5(4):
            p4[verify_one(4, a, 0)] += 1
        assert sum(p4.values()) == comb(8, 4) == 70
        assert p4["run-compression"] == 8 and p4["carry"] == 62
        assert p4["factored-carry"] == 0

    print({
        "p4_compositions": dict(p4),
        "p5_to_p127_zero_block_compositions": log_total,
        "budget_fallback_cases": log_fallback,
        "budget_success_cases": log_total - log_fallback,
        "fallback_certificates": dict(stats),
        "fallback_cases_reconciled": len(seen),
    })


if __name__ == "__main__":
    main()
