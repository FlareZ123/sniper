#!/usr/bin/env python3
"""Exhaustive encoding tests and exact CRT interval-conflict regression."""
import json
import math
import tempfile
from pathlib import Path

import solve_exact_2000_agent95 as model

N, LO, HI = 2000, 497, 1504


def read_cnf(path):
    clauses = []
    for line in Path(path).read_text().splitlines():
        xs = [int(x) for x in line.split()]
        if xs and xs[0] != 0:
            clauses.append(xs[:-1])
    return clauses


def clause_holds(clause, values):
    return any(values[abs(lit)] == (lit > 0) for lit in clause)


def test_amo_exhaustive():
    for n in range(2, 7):
        with tempfile.TemporaryDirectory() as td:
            p = Path(td) / "amo.cnf"
            cnf = model.CNF(p)
            cnf.variables = n
            cnf.amo(list(range(1, n + 1)))
            cnf.close()
            clauses = read_cnf(p)
            aux = cnf.variables - n
            for mask in range(1 << n):
                possible = False
                for extra in range(1 << aux):
                    values = [False] * (cnf.variables + 1)
                    for i in range(n):
                        values[i + 1] = bool(mask & (1 << i))
                    for i in range(aux):
                        values[n + i + 1] = bool(extra & (1 << i))
                    if all(clause_holds(c, values) for c in clauses):
                        possible = True
                        break
                assert possible == (mask.bit_count() <= 1), (n, mask)


def test_threshold_exhaustive():
    for n in range(1, 6):
        for k in range(1, min(4, n) + 1):
            with tempfile.TemporaryDirectory() as td:
                p = Path(td) / "threshold.cnf"
                cnf = model.CNF(p)
                cnf.variables = n
                states = cnf.threshold(list(range(1, n + 1)), k)
                cnf.close()
                clauses = read_cnf(p)
                aux = cnf.variables - n
                for mask in range(1 << n):
                    inputs = [bool(mask & (1 << i)) for i in range(n)]
                    count = sum(inputs)
                    expected = tuple(count >= j for j in range(1, k + 1))
                    observed = set()
                    for extra in range(1 << aux):
                        values = [False] * (cnf.variables + 1)
                        for i, bit in enumerate(inputs):
                            values[i + 1] = bit
                        for i in range(aux):
                            values[n + i + 1] = bool(extra & (1 << i))
                        if all(clause_holds(c, values) for c in clauses):
                            observed.add(tuple(s if isinstance(s, bool) else values[s]
                                                for s in states[1:]))
                    assert observed == {expected}, (n, k, mask, observed, expected)


def crt_point(a, d, b, e):
    g = math.gcd(d, e)
    if (a - b) % g:
        return None
    m = e // g
    t = 0 if m == 1 else (((b - a) // g) * pow(d // g, -1, m)) % m
    period = d * m
    x0 = a + d * t
    q = max(0, (LO - x0 + period - 1) // period)
    x = x0 + q * period
    return x if x <= HI else None


def test_crt_interval_theorem():
    forced = range(223, 375)
    high = range(501, 630)
    nine = range(201, 223)
    for d in forced:
        for a in range(1, d + 1):
            k = 1 + (N - a) // d
            if 4 <= k <= 8:
                assert a <= LO and a + (k - 1) * d >= HI
    for d in high:
        for a in range(1, d + 1):
            if 1 + (N - a) // d == 4:
                assert a <= LO and a + 3 * d >= HI
    for d in nine:
        for a in range(1, d + 1):
            if 1 + (N - a) // d == 9:
                assert a <= LO and a + 8 * d >= HI

    moduli = list(forced) + list(high) + list(nine)
    pairs = 0
    compatible_start_pairs = 0
    for i, d in enumerate(moduli):
        for e in moduli[i + 1:]:
            g = math.gcd(d, e)
            period = d // g * e
            if period > HI - LO + 1:
                continue
            pairs += 1
            for a in range(1, d + 1):
                for b in range(1, e + 1):
                    if (a - b) % g == 0:
                        x = crt_point(a, d, b, e)
                        assert x is not None, (d, e, g, period, a, b)
                        assert x % d == a % d and x % e == b % e
                        compatible_start_pairs += 1
    assert pairs == 118
    assert compatible_start_pairs == 77218
    print(json.dumps({"crt_pairs": pairs,
                      "compatible_start_pairs_checked": compatible_start_pairs,
                      "common_interval": [LO, HI],
                      "max_period": 1008}, sort_keys=True))


def test_model_hook():
    rows = []
    for d in range(223, 375):
        a = d
        k = 1 + (N - a) // d
        rows.append((a, d, k, tuple(range(a, N + 1, d)), 0))
    for d in range(501, 630):
        a = 1
        k = 1 + (N - a) // d
        assert k == 4
        rows.append((a, d, k, tuple(range(a, N + 1, d)), 0))
    for d in range(201, 223):
        a = d
        k = 1 + (N - a) // d
        assert k == 9
        rows.append((a, d, k, tuple(range(a, N + 1, d)), 0))
    with tempfile.TemporaryDirectory() as td:
        p = Path(td) / "crt.cnf"
        cnf = model.CNF(p)
        cnf.variables = len(rows)
        stats = model.add_crt_residue_conflicts(cnf, rows)
        cnf.close()
    assert stats["crt_modulus_pairs"] == 118
    assert stats["crt_residue_groups"] > 0
    assert stats["crt_row_occurrences"] >= 2 * stats["crt_residue_groups"]
    print(json.dumps({"synthetic_crt_encoding": stats}, sort_keys=True))


if __name__ == "__main__":
    test_amo_exhaustive()
    test_threshold_exhaustive()
    test_crt_interval_theorem()
    test_model_hook()
    print("PASS: AMO/threshold equivalence and exact CRT residue-conflict strengthening")
