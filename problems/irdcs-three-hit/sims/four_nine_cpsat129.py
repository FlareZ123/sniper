#!/usr/bin/env python3
"""Exact CP-SAT feasibility test for IRDCS #5461 (n=2000, exactly four 9-hit rows).

The model is a direct encoding of the literal full-row problem, with only the
published necessary domain reductions: four 9-hit rows lie in d=201..222;
every d=223..374 is selected; d=630..666 is excluded. It additionally uses
the published H in {93,94} cut for selected 4-hit rows with d>500.
A SAT witness is independently rechecked using Python integers below.
An INFEASIBLE status is solver evidence only, not a proof certificate.
"""
from __future__ import annotations
import argparse
import hashlib
import json
import platform
import time
from collections import defaultdict
from pathlib import Path

from ortools.sat.python import cp_model

N = 2000
D_MIN, D_MAX = 201, 629
FORCED = range(223, 375)
HIGH = range(501, 630)


def make_rows():
    rows = []
    by_point = [[] for _ in range(N + 1)]
    by_modulus = defaultdict(list)
    nine = []
    high_four = []
    for d in range(D_MIN, D_MAX + 1):
        for a in range(1, d + 1):
            k = 1 + (N - a) // d
            if not 4 <= k <= 9:
                continue
            if (d <= 222) != (k == 9):
                continue
            pts = tuple(a + j * d for j in range(k))
            idx = len(rows)
            rows.append((d, a, k, pts))
            by_modulus[d].append(idx)
            for x in pts:
                by_point[x].append(idx)
            if k == 9:
                nine.append(idx)
            if d >= 501 and k == 4:
                high_four.append(idx)
    assert len(rows) == 139348, len(rows)  # 630..666 already excluded (A61 correction)
    assert len(nine) > 0 and len(high_four) > 0
    assert all(by_modulus[d] for d in FORCED)
    return rows, by_point, by_modulus, nine, high_four


def verify(rows, selected, h):
    seen_points = [0] * (N + 1)
    seen_moduli = set()
    sizes = defaultdict(int)
    high_count = 0
    nine_count = 0
    chosen = []
    for i in selected:
        d, a, k, pts = rows[i]
        if d in seen_moduli:
            raise AssertionError(("reused modulus", d))
        seen_moduli.add(d)
        if len(pts) != k or pts[0] != a or pts[-1] > N:
            raise AssertionError(("bad literal row", d, a))
        for x in pts:
            seen_points[x] += 1
            if seen_points[x] > 1:
                raise AssertionError(("overlap", x, d, a))
        sizes[k] += 1
        nine_count += (k == 9)
        high_count += (d >= 501 and k == 4)
        chosen.append({"a": a, "d": d, "k": k})
    missing = [x for x in range(1, N + 1) if seen_points[x] != 1]
    if missing:
        raise AssertionError(("not a partition", missing[:20], len(missing)))
    if any(d not in seen_moduli for d in FORCED):
        raise AssertionError("mandatory modulus omitted")
    if nine_count != 4 or high_count != h or h not in (93, 94):
        raise AssertionError(("wrong special counts", nine_count, high_count, h))
    assert all(4 <= k <= 9 for k in sizes)
    chosen.sort(key=lambda z: (z["d"], z["a"]))
    return {"selected_rows": len(chosen), "row_size_counts": dict(sorted(sizes.items())),
            "nine_hit_rows": nine_count, "high_four_hit_rows": high_count,
            "selected_moduli": len(seen_moduli), "rows": chosen}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--time-limit", type=float, default=1200)
    ap.add_argument("--workers", type=int, default=8)
    ap.add_argument("--output", default="irdcs_four_nine_2000_result.json")
    args = ap.parse_args()
    start = time.monotonic()
    rows, by_point, by_modulus, nine, high_four = make_rows()
    model = cp_model.CpModel()
    x = [model.NewBoolVar(f"r{i}") for i in range(len(rows))]
    # Each point occurs in exactly one selected complete residue row.
    for p in range(1, N + 1):
        model.AddExactlyOne(x[i] for i in by_point[p])
    # Each mandatory modulus 223..374 is used exactly once. All other
    # candidate moduli are optional but cannot be reused.
    for d, ids in by_modulus.items():
        if d in FORCED:
            model.AddExactlyOne(x[i] for i in ids)
        else:
            model.AddAtMostOne(x[i] for i in ids)
    model.Add(sum(x[i] for i in nine) == 4)
    model.Add(sum(x[i] for i in high_four) >= 93)
    model.Add(sum(x[i] for i in high_four) <= 94)

    solver = cp_model.CpSolver()
    solver.parameters.max_time_in_seconds = args.time_limit
    solver.parameters.num_search_workers = args.workers
    solver.parameters.random_seed = 129
    solver.parameters.log_search_progress = True
    solver.parameters.cp_model_presolve = True
    solver.parameters.symmetry_level = 2
    status = solver.Solve(model)
    result = {
        "status": solver.StatusName(status),
        "status_code": int(status),
        "n": N,
        "candidate_rows": len(rows),
        "point_constraints": N,
        "mandatory_moduli": len(list(FORCED)),
        "exact_nine_count": 4,
        "high_four_count_range": [93, 94],
        "workers": args.workers,
        "time_limit_seconds": args.time_limit,
        "wall_time_seconds": solver.WallTime(),
        "conflicts": solver.NumConflicts(),
        "branches": solver.NumBranches(),
        "model_sha256": hashlib.sha256(model.Proto().SerializeToString()).hexdigest(),
        "python": platform.python_version(),
        "ortools": __import__("ortools").__version__,
        "elapsed_seconds": time.monotonic() - start,
    }
    if status in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        selected = [i for i in range(len(rows)) if solver.Value(x[i])]
        h = sum(rows[i][0] >= 501 and rows[i][2] == 4 for i in selected)
        result["witness"] = verify(rows, selected, h)
        result["witness_sha256"] = hashlib.sha256(
            json.dumps(result["witness"]["rows"], sort_keys=True, separators=(",", ":")).encode()
        ).hexdigest()
    Path(args.output).write_text(json.dumps(result, indent=2, sort_keys=True) + "\n")
    print(json.dumps({k: v for k, v in result.items() if k != "witness"}, sort_keys=True))
    if "witness" in result:
        print("WITNESS_ROWS=" + json.dumps(result["witness"]["rows"], separators=(",", ":")))
    else:
        print("NO_WITNESS_CERTIFIED")


if __name__ == "__main__":
    main()
