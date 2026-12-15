#!/usr/bin/env python3
"""CP-SAT search for the H93 exact-cover branch.

This is an exact finite model, not a proof engine: FEASIBLE returns a candidate
partition that must be independently checked; INFEASIBLE is recorded as solver
evidence, not promoted to a mathematical impossibility proof.
"""
from __future__ import annotations

import argparse
import json
from collections import Counter
from pathlib import Path

N = 2000
LOW = range(201, 223)
MIDDLE = range(223, 501)
HIGH = range(501, 630)
# Derive the quota rather than duplicating a hand-counted floor histogram.
LONG_MIDDLE_QUOTA = N - (4 * 9 + sum(N // d for d in MIDDLE) + 93 * 4)


def row_length(a: int, d: int) -> int:
    return (N - a) // d + 1


def build_candidates():
    rows = []
    for d in LOW:
        for a in range(1, d + 1):
            k = row_length(a, d)
            if k == 9:
                rows.append((a, d, k, "low", False))
    for d in MIDDLE:
        floor_k = N // d
        for a in range(1, d + 1):
            k = row_length(a, d)
            # H93 fixes four low nine-hit rows; middle rows have 4--8 terms.
            if 4 <= k <= 8:
                rows.append((a, d, k, "middle", k > floor_k))
    for d in HIGH:
        for a in range(1, d + 1):
            k = row_length(a, d)
            if k == 4:
                rows.append((a, d, k, "high", False))
    return rows


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--time-limit", type=float, default=900.0)
    parser.add_argument("--workers", type=int, default=2)
    parser.add_argument("--seed", type=int, default=20261215)
    parser.add_argument("--output", default="h93_solution.json")
    parser.add_argument("--check-domain-only", action="store_true",
                        help="verify the candidate universe and length budget without OR-Tools")
    args = parser.parse_args()

    rows = build_candidates()
    if len(rows) != 139348:
        raise SystemExit(f"candidate-domain mismatch: expected 139348, got {len(rows)}")

    counts = Counter(group for a, d, k, group, is_long in rows)
    if (LONG_MIDDLE_QUOTA != 100 or counts != {"low": 2530, "middle": 97473, "high": 39345}
            or sum(is_long for a, d, k, group, is_long in rows) != 42059):
        raise SystemExit("H93 candidate counts or length budget mismatch")
    print(f"PASS domain: {len(rows)} candidates; long_middle={LONG_MIDDLE_QUOTA}", flush=True)
    if args.check_domain_only:
        return 0

    from ortools.sat.python import cp_model

    model = cp_model.CpModel()
    variables = []
    by_modulus: dict[int, list] = {}
    by_point = [[] for _ in range(N + 1)]
    starts = [[] for _ in range(N + 1)]
    seconds = [[] for _ in range(N + 1)]
    long_middle = []
    low_vars, high_vars, middle_second = [], [], []

    for i, (a, d, k, group, is_long) in enumerate(rows):
        v = model.NewBoolVar(f"x_{d}_{a}")
        variables.append(v)
        by_modulus.setdefault(d, []).append(v)
        for j in range(k):
            p = a + j * d
            by_point[p].append(v)
            if j == 0:
                starts[p].append(v)
            elif j == 1:
                seconds[p].append(v)
        if group == "low":
            low_vars.append(v)
        elif group == "high":
            high_vars.append(v)
        else:
            if is_long:
                long_middle.append(v)
            if 223 <= d <= 445 and 224 <= a + d <= 446:
                middle_second.append(v)

    # Modulus selection and exact row counts.
    for d in MIDDLE:
        model.Add(sum(by_modulus[d]) == 1)
    for d in LOW:
        model.Add(sum(by_modulus.get(d, [])) <= 1)
    for d in HIGH:
        model.Add(sum(by_modulus.get(d, [])) <= 1)
    model.Add(sum(low_vars) == 4)
    model.Add(sum(high_vars) == 93)
    model.Add(sum(long_middle) == LONG_MIDDLE_QUOTA)

    # Exact partition of [1,2000].
    for p in range(1, N + 1):
        if not by_point[p]:
            raise SystemExit(f"point {p} has no candidate row")
        model.Add(sum(by_point[p]) == 1)

    # Explicitly expose the first-term and second-term layers to propagation.
    for p in range(1, 224):
        model.Add(sum(starts[p]) == 1)
    for p in range(224, 447):
        model.Add(sum(starts[p]) + sum(seconds[p]) == 1)

    # Consequences of the exact term-layer reduction.
    second_band = [
        variables[i]
        for i, (a, d, k, group, is_long) in enumerate(rows)
        if 224 <= a + d <= 446
    ]
    model.Add(sum(second_band) >= 71)
    model.Add(sum(second_band) <= 125)
    model.Add(sum(middle_second) >= 67)
    model.Add(sum(middle_second) <= 121)

    solver = cp_model.CpSolver()
    solver.parameters.max_time_in_seconds = args.time_limit
    solver.parameters.num_search_workers = args.workers
    solver.parameters.random_seed = args.seed
    solver.parameters.log_search_progress = True
    solver.parameters.log_to_stdout = True

    print(
        f"Candidates={len(rows)}; rows=375; low=4; middle=278; high=93; "
        f"long_middle={LONG_MIDDLE_QUOTA}; second_band=71..125",
        flush=True,
    )
    status = solver.Solve(model)
    status_name = solver.StatusName(status)
    print(
        f"STATUS={status_name}; wall_time={solver.WallTime():.3f}; "
        f"branches={solver.NumBranches()}; conflicts={solver.NumConflicts()}",
        flush=True,
    )

    if status in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        chosen = [
            rows[i]
            for i, v in enumerate(variables)
            if solver.Value(v)
        ]
        counts = Counter(group for a, d, k, group, long in chosen)
        coverage = [0] * (N + 1)
        for a, d, k, group, is_long in chosen:
            for j in range(k):
                coverage[a + j * d] += 1
        assert len(chosen) == 375
        assert counts == Counter({"middle": 278, "high": 93, "low": 4})
        assert all(x == 1 for x in coverage[1:])
        assert sum(is_long for a, d, k, group, is_long in chosen) == LONG_MIDDLE_QUOTA
        assert all(a <= 500 for a, d, k, group, is_long in chosen)
        assert all(
            sum(1 for a, d, k, group, is_long in chosen if a == p) == 1
            for p in range(1, 224)
        )
        t = sum(1 for a, d, k, group, is_long in chosen if 224 <= a + d <= 446)
        assert 71 <= t <= 125
        payload = {
            "status": status_name,
            "seed": args.seed,
            "wall_time": solver.WallTime(),
            "rows": [
                {"a": a, "d": d, "k": k, "group": group, "long": is_long}
                for a, d, k, group, is_long in sorted(chosen, key=lambda x: (x[1], x[0]))
            ],
        }
        Path(args.output).write_text(json.dumps(payload, indent=2) + "\n")
        print(f"VERIFIED_CANDIDATE={args.output}; second_terms_224_446={t}", flush=True)
    else:
        print("No candidate partition was produced; this is not a proof of impossibility.", flush=True)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
