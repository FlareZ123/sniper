#!/usr/bin/env python3
"""Exact localized nine-hit segment primal, Agent104.

The objective charges only k=9 mass at t<=1/9; B-nine rows are free.
Discovery uses SciPy. Acceptance reconstructs and checks rational weights.
The paired-segment geometry and sparse elimination are reused, by exact
Git-blob pin, from Agent82's existing method. Run without python -O.
"""
from fractions import Fraction as F
from pathlib import Path
import argparse
import hashlib
import importlib.util
import json
import sys
import time

METHOD_BLOB = "ff5913e333927c9232d1582b7c5ac128f6456f6c"
A82_TOTAL_UPPER = F(160773, 100000000)


def load_method():
    path = Path(__file__).with_name("segment_nine_primal82.py")
    raw = path.read_bytes()
    blob = hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\0" + raw).hexdigest()
    if blob != METHOD_BLOB:
        raise RuntimeError("paired-segment method blob changed: " + blob)
    spec = importlib.util.spec_from_file_location("segment_method82_pinned", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def a_fraction(M, label):
    """Fraction of this paired segment's theta interval with k=9,t<=1/9."""
    if label[0] != 9:
        return F(0)
    return max(F(0), min(F(1), F(M, 9) - label[1]))


def replay(data, method=None):
    if sys.flags.optimize:
        raise RuntimeError("exact replay requires assertions enabled")
    method = method or load_method()
    started = time.monotonic()
    assert data.get("objective", "nine-hit modulus <=1/9") == "nine-hit modulus <=1/9"
    assert data.get("method_blob", METHOD_BLOB) == METHOD_BLOB
    M = data["M"]
    cap = F(data["cap"])
    support = [tuple(c) for c in data["support"]]
    assert type(M) is int and M > 0 and M % 2 == 0
    assert 0 < cap < 1 and len(set(support)) == len(support)
    P, Q = method.rows(M, support)
    count = len(support)
    assert all(type(a) is int and 0 <= a < len(Q) for a in data["active"])
    assert len(set(data["active"])) == len(data["active"])
    equations = [{**row, count: F(1)} for row in P]
    equations += [{**Q[a], count: cap} for a in data["active"]]
    equations += [{j: F(1), count: F(value)} for j, value in data.get("free", [])]
    z = method.eliminate(equations, count)
    assert set(z) == set(range(count))
    assert all(value > 0 for value in z.values())
    assert all(sum(z[j] * value for j, value in row.items()) == 1 for row in P)
    loads = [sum(z[j] * value for j, value in row.items()) for row in Q]
    assert all(load <= cap for load in loads)
    total_point_mass = sum(label[0] * z[j] / M for j, label in enumerate(support))
    assert total_point_mass == 1
    mass_a = sum(a_fraction(M, label) * z[j] / M for j, label in enumerate(support))
    mass_nine = sum(z[j] / M for j, label in enumerate(support) if label[0] == 9)
    mass_b = mass_nine - mass_a
    assert 0 <= mass_a <= mass_nine and mass_b >= 0
    if "upper_bound" in data:
        assert mass_a < F(data["upper_bound"])
    fractions = [a_fraction(M, c) for c in support if c[0] == 9]
    return {
        "objective": "nine-hit modulus <=1/9",
        "method_blob": METHOD_BLOB,
        "M": M,
        "segments": count,
        "active_modulus_bins": len(data["active"]),
        "fixed_free_coordinates": len(data.get("free", [])),
        "cap": str(cap),
        "maximum_modulus_load": str(max(loads)),
        "positive_coefficients": count,
        "exact_half_point_equations": len(P),
        "total_point_mass": str(total_point_mass),
        "A_row_density": str(mass_a),
        "A_point_density": str(9 * mass_a),
        "B9_row_density": str(mass_b),
        "total9_row_density": str(mass_nine),
        "A_row_density_float": float(mass_a),
        "A_point_density_percent": float(900 * mass_a),
        "A82_total_upper": str(A82_TOTAL_UPPER),
        "improves_A82_total_upper_for_A": mass_a < A82_TOTAL_UPPER,
        "A_full_segments": sum(value == 1 for value in fractions),
        "A_boundary_crossing_segments": sum(0 < value < 1 for value in fractions),
        "B9_full_segments": sum(value == 0 for value in fractions),
        "upper_bound": data.get("upper_bound"),
        "exact_reconstruction_seconds": time.monotonic() - started,
    }


def discover(M=720, cap=F(99999, 100000), slopes=(1,), max_iterations=8):
    if sys.flags.optimize:
        raise RuntimeError("exact discovery requires assertions enabled")
    import numpy as np
    from scipy.optimize import linprog

    method = load_method()
    started = time.monotonic()
    support = method.candidates(M, slopes)
    history = []
    for iteration in range(max_iterations):
        P, Q = method.rows(M, support)
        count = len(support)
        objective = np.array([float(a_fraction(M, label) / M) for label in support])
        result = linprog(
            objective,
            A_eq=method.mat(P, count), b_eq=np.ones(len(P)),
            A_ub=method.mat(Q, count), b_ub=np.full(len(Q), float(cap)),
            bounds=(0, None), method="highs",
            options={"dual_feasibility_tolerance": 1e-8,
                     "primal_feasibility_tolerance": 1e-8},
        )
        if not result.success:
            raise RuntimeError("discovery LP failed: " + result.message)
        keep = [j for j, value in enumerate(result.x) if value > 1e-9]
        history.append({"iteration": iteration, "columns": count,
                        "positive_columns": len(keep), "candidate_objective": float(result.fun)})
        print("localized A discovery: " + json.dumps(history[-1]), file=sys.stderr, flush=True)
        if len(keep) == count:
            break
        support = [support[j] for j in keep]
    else:
        raise RuntimeError("support reduction did not stabilize")

    errors = []
    for tolerance in (1e-7, 1e-9, 1e-11):
        active = [
            a for a, row in enumerate(Q)
            if abs(sum(result.x[j] * float(value) for j, value in row.items()) - float(cap))
            < tolerance
        ]
        data = {"objective": "nine-hit modulus <=1/9", "method_blob": METHOD_BLOB,
                "M": M, "cap": str(cap), "support": support, "active": active, "free": []}
        try:
            receipt = replay(data, method)
        except AssertionError as error:
            detail = error.args[0] if error.args else None
            if isinstance(detail, tuple) and detail and detail[0] == "nonunique system":
                free_indices = sorted(detail[1])
                for denominator in (10**12, 10**14, 10**16):
                    data["free"] = [
                        (j, str(F(round(result.x[j] * denominator), denominator)))
                        for j in free_indices
                    ]
                    try:
                        receipt = replay(data, method)
                        break
                    except AssertionError as retry_error:
                        errors.append(repr(retry_error))
                else:
                    continue
            else:
                errors.append(repr(error))
                continue

        mass_a = F(receipt["A_row_density"])
        denominator = 10**12
        upper = F(mass_a.numerator * denominator // mass_a.denominator + 1, denominator)
        assert mass_a < upper
        data["upper_bound"] = str(upper)
        receipt["upper_bound"] = str(upper)
        receipt["discovery_history"] = history
        receipt["discovery_and_exact_seconds"] = time.monotonic() - started
        return data, receipt

    raise RuntimeError("no exact feasible reconstruction: " + "; ".join(errors))


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--M", type=int, default=720)
    parser.add_argument("--cap", default="99999/100000")
    parser.add_argument("--slopes", default="1")
    parser.add_argument("--replay", type=Path)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    if args.replay:
        certificate = json.loads(args.replay.read_text())
        receipt = replay(certificate)
    else:
        certificate, receipt = discover(
            args.M, F(args.cap), tuple(map(int, args.slopes.split(","))))
    output = {"certificate": certificate, "receipt": receipt}
    text = json.dumps(output, indent=2) + "\n"
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(text)
    print(text, end="", flush=True)
