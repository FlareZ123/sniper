#!/usr/bin/env python3
"""Exact replay of Agent 55's q=8, B=10 Hall-coupling exclusion."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent


def load_module(name: str, filename: str):
    spec = importlib.util.spec_from_file_location(name, HERE / filename)
    if spec is None or spec.loader is None:
        raise RuntimeError(f"cannot load {filename}")
    module = importlib.util.module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


a116 = load_module("golden_arbitrary_marks_agent116", "golden-arbitrary-marks-agent116.py")
g = a116.g


def exact_certificate(data, row, rhs, name):
    labels, E, eb, U, ub, enames, unames, states, xc, yc, xs, ys, outer_count = data
    augmented = (
        labels, E, eb, U + [row], ub + [rhs], enames,
        unames + [(name,)], states, xc, yc, xs, ys, outer_count,
    )
    certificate = g.generate(augmented)
    if certificate is None:
        raise AssertionError(f"no exact certificate generated for {name}")
    eq, upper = certificate
    lo, hi, margin = g.check(augmented, eq, upper)
    if margin <= 0:
        raise AssertionError(f"nonpositive exact margin for {name}: {lo}, {hi}")
    print(f"{name}: exact certificate margin {margin} ({lo} > {hi})")


def verify_coefficients():
    # zid=0 is the independent graph on three marks.
    zgraph = a116.mark_graphs(3)[0]
    for i in range(3):
        for j in range(3):
            if i != j and ((zgraph[i] >> j) & 1):
                raise AssertionError("zid=0 is not the independent mark graph")

    # Outer shape (0,0): neither exceptional K-column meets any mark.
    outer = a116.outer(2, 3, 0, 4, 0)
    assert outer[0][0] == (0, 0)
    data = a116.model(8, 10, 0, 4, 0, [0], 5)
    labels, E, eb, U, ub, enames, unames, states, xc, yc, xs, ys, outer_count = data

    # Whole-Q state 5 has b=0,c=1,d=0,omega=1: one exceptional
    # K-column is adjacent to every Q vertex and hence isolated in D.
    b, c, d, omega, profile, residue = states[xc[8][5]]
    if (b, c, d, omega) != (0, 1, 0, 1):
        raise AssertionError(f"unexpected whole-Q state 5: {(b, c, d, omega)}")

    top = {}
    degree = {}
    for a, indices in xc.items():
        for i in indices:
            b, c, d, om, p, residue = states[i]
            j = xs[a, i]
            if a + b + c == 12:
                top[j] = 1
            if a == 1:
                degree[j] = b + c

    # T <= 5 is impossible, so the integer T is at least 6.
    exact_certificate(data, top, 5, "T_ge_6")

    # degree >= 43 is impossible, so the integer degree is at most 42.
    # There are 8*12 = 96 possible K-Q pairs, hence M >= 54.
    exact_certificate(data, {j: -v for j, v in degree.items()}, -43, "missing_edges_ge_54")


def diagnose_b11_transformed_profile():
    # The independent-mark rows=(0,3) residual has three alternative
    # maximum cliques B union {c_all,Z_i}. Swapping to one such clique gives
    # a necessary q=8, B'=11, C'=1, independent-row-zero model.
    b11_shapes = a116.outer(1, 3, 0, 4, 0)
    if b11_shapes[0][0] != (0,):
        raise AssertionError(f"unexpected B'=11 zero-row shape: {b11_shapes[0][0]}")
    data = a116.model(8, 11, 0, 4, 0, [0], 0)
    _labels, _E, _eb, _U, _ub, _en, _un, states, xc, *_rest = data
    if states[xc[8][0]][:4] != (0, 0, 0, 0):
        raise AssertionError(f"unexpected B'=11 whole-Q state: {states[xc[8][0]]}")
    certificate = g.generate(data)
    if certificate is None:
        raise AssertionError("B11 transformed support model is feasible; no second exclusion")

    eq, upper = certificate
    lo, hi, margin = g.check(data, eq, upper)
    if margin <= 0:
        raise AssertionError(f"invalid B11 transformed certificate: {lo}, {hi}")
    print(f"B11 transformed profile: exact infeasibility certificate, margin {margin}")


def diagnose_switched_one_edge_profile():
    # The original one-edge rows=(0,2) profile has a 12-clique
    # B union {c_2,z_1}. Switching to it leaves three independent
    # outer vertices and two disjoint singleton incidence rows.
    one_edge = a116.mark_graphs(3)[1]
    if not (one_edge[1] & ~(1 << 1)):
        raise AssertionError("zid=1 row-mask bit 1 is not an endpoint of the mark edge")
    shapes = a116.outer(2, 3, 0, 4, 0)
    candidates = [
        i for i, (rows, _sig) in enumerate(shapes)
        if len(rows) == 2
        and all(x > 0 and (x & (x - 1)) == 0 for x in rows)
        and rows[0] != rows[1]
    ]
    if not candidates:
        raise AssertionError("could not locate the switched independent-mark outer shape")
    data = a116.model(8, 10, 0, 4, 0, [candidates[0]], 0)
    _labels, _E, _eb, _U, _ub, _en, _un, states, xc, *_rest = data
    if states[xc[8][0]][:4] != (0, 0, 0, 0):
        raise AssertionError(f"unexpected switched whole-Q state: {states[xc[8][0]]}")
    certificate = g.generate(data)
    if certificate is None:
        raise AssertionError("switched one-edge (0,2), state-0 support model is feasible")
    eq, upper = certificate
    lo, hi, margin = g.check(data, eq, upper)
    if margin <= 0:
        raise AssertionError(f"invalid switched one-edge certificate: {lo}, {hi}")
    print(f"switched one-edge (0,2) profile: exact infeasibility certificate, margin {margin}")


def verify_hall_table(filename: str):
    rows = []
    for line in Path(filename).read_text(encoding="ascii").splitlines():
        if line.strip():
            q, t, f, T, v = map(int, line.split())
            if q == 8 and t == 1:
                rows.append((f, T, v))
    if not rows:
        raise AssertionError("Hall enumerator produced no q=8,t=1 rows")

    def total_missing(f: int, v: int) -> int:
        return f * (12 - 8 + f) + v

    high_T = [total_missing(f, v) for f, T, v in rows if T >= 7]
    if max(high_T) != 53:
        raise AssertionError(f"expected max M=53 for T>=7, got {max(high_T)}")

    at_six = [(f, v, total_missing(f, v)) for f, T, v in rows if T == 6]
    if max(M for _, _, M in at_six) != 54:
        raise AssertionError(f"expected max M=54 at T=6, got {at_six}")
    extremizers = [(f, v) for f, v, M in at_six if M == 54]
    if extremizers != [(5, 9)]:
        raise AssertionError(f"unexpected T=6 extremizers: {extremizers}")

    # The isolated K-column is one of the unmatched K vertices. It removes
    # one possible forced-block edge per forced Q vertex.
    f, v = extremizers[0]
    m = 8 - f
    isolated_column_bound = f * (12 - m - 1) + v
    if isolated_column_bound != 49:
        raise AssertionError(f"expected isolated-column bound 49, got {isolated_column_bound}")
    print("Hall table: M<=53 for T>=7; at T=6 only (f,v)=(5,9), refined M<=49")


if __name__ == "__main__":
    verify_coefficients()
    diagnose_b11_transformed_profile()
    diagnose_switched_one_edge_profile()
    if len(sys.argv) > 1:
        verify_hall_table(sys.argv[1])
