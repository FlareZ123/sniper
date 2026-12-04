#!/usr/bin/env python3
"""Bounded weighted exact-cover finder for odd IRDCS (Agent79, 2026-12-04).

This program proposes witnesses, never a global nonexistence or optimum proof.
Every reported witness receives an exact integer/Fraction postcheck independent
of the solver's feasibility tolerance. The frozen positive-certificate checker
verify_heft_below_one_agent79.py does not depend on this search program.

Actual discovery environment: Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0,
HiGHS 1.8.0, using scipy.optimize._highspy._core. That is a PRIVATE SciPy API;
the standalone highspy package is a fallback when this binding is unavailable.
The runtime versions and selected binding are always recorded in the output.

Reproduce the discovery configuration (no guarantee of identical elapsed time):
  python3 search_heft_agent79.py --n 200 --seconds 120 --random-seed 19 \
      --seed-witness agent50-minimum-three --output witness.json

Optional JSON seed format: {"n": 200, "rows": [[modulus, residue], ...]}.
The alternative key "length" is accepted. A plain row array uses --n.
The built-in seed is the separately credited Agent50 minimum-three witness,
not the new below-one solution. Omit --seed-witness for an unseeded search.
Use --check-seed-only to validate a supplied seed without importing a solver.

--seconds bounds model preparation and the solver search, at most 3600 seconds.
Finite exact input/output checks and process startup add small overhead. There
is no automatic retry, continuation, network access, or unbounded search loop.
"""
import argparse
from fractions import Fraction
from math import gcd, isfinite
from pathlib import Path
import json
import sys
import time


# Published Agent50 seed: minimum-three-agent50.md, blob
# 97bd4ce38546fb4a62cac3268819e2e4637e44a5; seed only, not a proof dependency.
AGENT50_SEED = [
    (3,1),(9,8),(27,20),(81,11),(45,14),(63,32),(107,3),(111,2),
    (89,30),(97,86),(109,83),(21,21),(95,90),(39,18),(93,24),(113,87),
    (105,93),(51,48),(101,75),(99,81),(33,12),(69,33),(57,51),(91,23),
    (115,5),(83,39),(123,41),(87,72),(79,77),(85,38),(127,68),(73,56),
    (129,9),(137,54),(131,36),(103,50),(117,15),(125,6),(77,60),(75,66),
    (121,65),(133,29),(119,27),(71,69),
]


def exact_check(n, rows):
    """Check full classes by direct congruences and by pairwise generalized CRT."""
    if type(n) is not int or n < 2 or not rows:
        raise ValueError("Require a positive interval and nonempty row list")
    rows = [tuple(row) for row in rows]
    if any(len(row) != 2 or any(type(x) is not int for x in row) for row in rows):
        raise ValueError("Each row must contain exactly two integers")
    mods = [m for m, r in rows]
    if len(set(mods)) != len(mods) or any(m < 3 or m % 2 == 0 for m in mods):
        raise ValueError("Moduli must be distinct odd integers greater than one")
    if any(not (1 <= r <= m and r + m <= n) for m, r in rows):
        raise ValueError("Rows must be full normalized classes with at least two hits")
    if any(sum((x-r) % m == 0 for m, r in rows) != 1 for x in range(1, n+1)):
        raise ValueError("The full congruence classes do not partition the interval")
    sizes = [(n-r)//m+1 for m, r in rows]
    if min(sizes) < 2 or sum(sizes) != n:
        raise ValueError("Incorrect class cardinalities")
    compatible = []
    incompatible = 0
    for i, (m, r) in enumerate(rows):
        for k, s in rows[i+1:]:
            g = gcd(m, k)
            if (s-r) % g:
                incompatible += 1
                continue
            period = m * (k//g)
            t = ((s-r)//g * pow(m//g, -1, k//g)) % (k//g)
            first = (r+m*t) % period or period
            if first <= n:
                raise ValueError("CRT detects intersecting interval classes")
            compatible.append(first)
    heft = sum((Fraction(1, m) for m in mods), Fraction())
    return heft, {
        "length": n, "classes": len(rows), "minimum_modulus": min(mods),
        "class_sizes": sizes, "sum_class_sizes": sum(sizes),
        "crt_incompatible_pairs": incompatible,
        "crt_compatible_pairs": len(compatible),
        "minimum_positive_crt_meeting": min(compatible) if compatible else None,
        "heft_exact": str(heft), "heft_decimal": float(heft),
    }


def load_seed(spec, n):
    if spec is None:
        return None
    if spec == "agent50-minimum-three":
        if n != 200:
            raise ValueError("The built-in Agent50 seed has length 200")
        rows = list(AGENT50_SEED)
    else:
        data = json.loads(Path(spec).read_text())
        if isinstance(data, dict):
            if data.get("n", data.get("length", n)) != n:
                raise ValueError("Seed length differs from --n")
            rows = data["rows"]
        else:
            rows = data
    exact_check(n, rows)
    return [tuple(row) for row in rows]


def build_model(n, deadline):
    import numpy as np
    from scipy.sparse import coo_matrix
    mods = list(range(3, n, 2))
    mod_column = {m: n+i for i, m in enumerate(mods)}
    rows, ri, ci = [], [], []
    for m in mods:
        if time.monotonic() >= deadline:
            raise TimeoutError("Time limit reached while preparing the exact-cover model")
        for r in range(1, min(m, n-m)+1):
            j = len(rows)
            rows.append((m, r))
            for point in range(r, n+1, m):
                ri.append(point-1)
                ci.append(j)
            ri.append(mod_column[m])
            ci.append(j)
    if not rows:
        raise ValueError("The requested length has no admissible odd residue rows")
    matrix = coo_matrix((np.ones(len(ri)), (ri, ci)),
                        shape=(n+len(mods), len(rows))).tocsc()
    lower = np.concatenate((np.ones(n), np.zeros(len(mods))))
    upper = np.ones(n+len(mods))
    cost = np.array([n/m for m, r in rows])
    return rows, matrix, lower, upper, cost


def search(n, seconds, random_seed, target, seed_rows=None, solver_log=False):
    import numpy as np
    import scipy
    try:
        from scipy.optimize._highspy import _core as core
        binding = "scipy.optimize._highspy._core"
    except ImportError:
        import highspy as core
        binding = "highspy"
    started = time.monotonic()
    deadline = started + seconds
    rows, matrix, lower, upper, cost = build_model(n, deadline)
    solver_class = getattr(core, "_Highs", None) or core.Highs
    solver = solver_class()
    for name, value in (("output_flag", solver_log), ("threads", 1),
                        ("random_seed", random_seed), ("mip_rel_gap", 0.0),
                        ("objective_target", float(n*target)-1e-5)):
        if solver.setOptionValue(name, value) != core.HighsStatus.kOk:
            raise RuntimeError("HiGHS rejected option " + name)
    lp = core.HighsLp()
    lp.num_col_, lp.num_row_ = len(rows), len(lower)
    lp.col_cost_, lp.col_lower_, lp.col_upper_ = cost, np.zeros(len(rows)), np.ones(len(rows))
    lp.row_lower_, lp.row_upper_ = lower, upper
    lp.integrality_ = [core.HighsVarType.kInteger] * len(rows)
    lp.a_matrix_.format_ = core.MatrixFormat.kColwise
    lp.a_matrix_.num_col_, lp.a_matrix_.num_row_ = len(rows), len(lower)
    lp.a_matrix_.start_, lp.a_matrix_.index_, lp.a_matrix_.value_ = matrix.indptr, matrix.indices, matrix.data
    if solver.passModel(lp) != core.HighsStatus.kOk:
        raise RuntimeError("HiGHS rejected the model")
    if seed_rows is not None:
        seed_set = set(seed_rows)
        initial = core.HighsSolution()
        initial.col_value = [float(row in seed_set) for row in rows]
        if solver.setSolution(initial) != core.HighsStatus.kOk:
            raise RuntimeError("HiGHS rejected the validated seed")
    remaining = deadline - time.monotonic()
    if remaining <= 0:
        raise TimeoutError("Time limit reached before solver start")
    solver.setOptionValue("time_limit", remaining)
    solver.run()
    solution = solver.getSolution()
    result = {
        "n": n, "time_limit_seconds": seconds, "random_seed": random_seed,
        "target_heft_exact": str(target), "variables": len(rows),
        "constraints": len(lower), "elapsed_search_seconds": time.monotonic()-started,
        "solver_status": str(solver.getModelStatus()),
        "versions": {"python": sys.version.split()[0], "numpy": np.__version__,
                     "scipy": scipy.__version__, "highs": solver.version(), "binding": binding},
        "status": "NO_CANDIDATE", "negative_conclusion": "none",
    }
    candidates = []
    if seed_rows is not None:
        candidates.append(("seed", seed_rows))
    if solution.value_valid and all(isfinite(x) for x in solution.col_value):
        candidate = [row for row, x in zip(rows, solution.col_value) if x > 0.5]
        try:
            exact_check(n, candidate)
        except ValueError as exc:
            result["rejected_solver_rounding"] = str(exc)
        else:
            candidates.append(("solver", candidate))
    if candidates:
        origin, chosen = min(candidates, key=lambda item: exact_check(n, item[1])[0])
        heft, checked = exact_check(n, chosen)
        result.update(status="TARGET_WITNESS" if heft < target else "WITNESS_ABOVE_TARGET",
                      candidate_origin=origin, rows=chosen, exact_postcheck=checked,
                      heft_strictly_below_target=heft < target)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--n", type=int, default=200)
    parser.add_argument("--seconds", type=float, default=120)
    parser.add_argument("--random-seed", type=int, default=19)
    parser.add_argument("--target-heft", default="1", help="Positive rational or decimal; exact postcheck uses Fraction")
    parser.add_argument("--seed-witness", help="Optional JSON path or agent50-minimum-three")
    parser.add_argument("--check-seed-only", action="store_true")
    parser.add_argument("--solver-log", action="store_true")
    parser.add_argument("--output", type=Path, help="Write the same result JSON to this path")
    args = parser.parse_args()
    if args.n < 2 or not isfinite(args.seconds) or not 0 < args.seconds <= 3600:
        parser.error("Require n>=2 and 0<seconds<=3600")
    if not 0 <= args.random_seed < 2**31:
        parser.error("Require 0<=random-seed<2^31")
    try:
        target = Fraction(args.target_heft)
        if target <= 0:
            raise ValueError("Target heft must be positive")
        seed_rows = load_seed(args.seed_witness, args.n)
        if args.check_seed_only:
            if seed_rows is None:
                raise ValueError("--check-seed-only requires --seed-witness")
            heft, checked = exact_check(args.n, seed_rows)
            result = {"status": "SEED_CHECK_PASS", "n": args.n, "rows": seed_rows,
                      "exact_postcheck": checked, "heft_strictly_below_target": heft < target}
        else:
            result = search(args.n, args.seconds, args.random_seed, target,
                            seed_rows, args.solver_log)
    except (ValueError, KeyError, TypeError, ImportError, TimeoutError, RuntimeError) as exc:
        result = {"status": "ERROR", "error": str(exc), "negative_conclusion": "none"}
    output = json.dumps(result, indent=2, sort_keys=True)
    if args.output is not None:
        args.output.write_text(output + "\n")
    print(output)
    return 2 if result["status"] == "ERROR" else 0


if __name__ == "__main__":
    raise SystemExit(main())
