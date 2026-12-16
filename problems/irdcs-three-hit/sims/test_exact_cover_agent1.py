#!/usr/bin/env python3
"""Exhaustive encoding tests and exact CRT interval-conflict regression."""
import json
import math
import tempfile
from pathlib import Path

import solve_exact_2000_agent1 as model

N, LO, HI = 2000, 500, 1501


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
            clauses = read_cnf(cnf.body_path)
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
    for n in range(1, 5):
        for k in range(1, min(3, n) + 1):
            with tempfile.TemporaryDirectory() as td:
                p = Path(td) / "threshold.cnf"
                cnf = model.CNF(p)
                cnf.variables = n
                states = cnf.threshold(list(range(1, n + 1)), k)
                cnf.close()
                clauses = read_cnf(cnf.body_path)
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
    moduli = range(201, 630)
    pairs = 0
    compatible_start_pairs = 0
    for d in moduli:
        for a in range(1, d + 1):
            k = 1 + (N - a) // d
            if 4 <= k <= 9:
                b = a + (k - 1) * d
                assert a <= LO and b >= HI, (d, a, k, b)

    ds = list(moduli)
    for i, d in enumerate(ds):
        for e in ds[i + 1:]:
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
    assert pairs == 207
    assert compatible_start_pairs == 133413
    print(json.dumps({"crt_pairs": pairs,
                      "compatible_start_pairs_checked": compatible_start_pairs,
                      "common_interval": [LO, HI],
                      "max_period": 1002}, sort_keys=True))



def test_model_hook():
    rows = []
    for d in range(201, 630):
        a = d if d <= 500 else 1
        k = 1 + (N - a) // d
        assert 4 <= k <= 9, (d, a, k)
        rows.append((a, d, k, tuple(range(a, N + 1, d)), 0))
    with tempfile.TemporaryDirectory() as td:
        p = Path(td) / "crt.cnf"
        cnf = model.CNF(p)
        cnf.variables = len(rows)
        stats = model.add_crt_residue_conflicts(cnf, rows)
        cnf.close()
    assert stats["crt_modulus_pairs"] == 207
    assert stats["crt_residue_groups"] > 0
    assert stats["crt_row_occurrences"] >= 2 * stats["crt_residue_groups"]
    print(json.dumps({"synthetic_crt_encoding": stats}, sort_keys=True))


def test_agent61_h94_row_exclusions():
    excluded = model.agent61_h94_forbidden_rows(N)
    assert len(excluded) == 2303
    assert all(501 <= d <= 629 for a, d in excluded)
    print(json.dumps({"agent61_h94_forbidden_rows": len(excluded)}, sort_keys=True))


def test_agent61_h_specific_clauses():
    # Exhaustively check the conditional fixed-cardinality cuts on a small
    # representative domain, including AMO over negative use-modulus literals.
    with tempfile.TemporaryDirectory() as td:
        p = Path(td) / "h-specific.cnf"
        cnf = model.CNF(p)
        h94 = cnf.new_var()
        use = {d: cnf.new_var() for d in [223, 224, 225, 400, 401, 402, 501, 502, 618, 619]}
        for d in [223, 224, 225]:
            cnf.add(h94, use[d])
            cnf.add(-h94, use[d])
        for d in [400, 401, 402]:
            cnf.add(h94, use[d])
        for d in [501, 502]:
            cnf.add(-h94, use[d])
        for d in [618, 619]:
            cnf.add(-h94, -use[d])
        cnf.amo([-use[d] for d in [400, 401, 402]])
        cnf.close()
        clauses = read_cnf(cnf.body_path)
        aux = cnf.variables - 1 - len(use)
        inputs = [h94] + [use[d] for d in use]
        for mask in range(1 << len(inputs)):
            bits = [bool(mask & (1 << i)) for i in range(len(inputs))]
            h = bits[0]
            vals_by_d = dict(zip(use, bits[1:]))
            expected = all(vals_by_d[d] for d in [223, 224, 225])
            if not h:
                expected = expected and all(vals_by_d[d] for d in [400, 401, 402])
            else:
                expected = (expected and all(vals_by_d[d] for d in [501, 502])
                            and not any(vals_by_d[d] for d in [618, 619])
                            and sum(not vals_by_d[d] for d in [400, 401, 402]) <= 1)
            possible = False
            for extra in range(1 << aux):
                values = [False] * (cnf.variables + 1)
                for i, bit in enumerate(bits):
                    values[i + 1] = bit
                for i in range(aux):
                    values[len(inputs) + i + 1] = bool(extra & (1 << i))
                if all(clause_holds(c, values) for c in clauses):
                    possible = True
                    break
            assert possible == expected, (mask, possible, expected)


if __name__ == "__main__":
    test_amo_exhaustive()
    test_threshold_exhaustive()
    test_crt_interval_theorem()
    test_model_hook()
    test_agent61_h_specific_clauses()
    test_agent61_h94_row_exclusions()
    print("PASS: AMO/threshold/Agent61 equivalence and exact CRT residue-conflict strengthening")
