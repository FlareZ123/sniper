#!/usr/bin/env python3
"""Exact LP separation by 3-way Sardinas-Patterson obstructions.

A triple of candidates that is pairwise compatible with the current fixed
base but whose union is not uniquely decipherable must satisfy
x_i + x_j + x_k <= 2 in every feasible Boolean extension.  The base
finite-dictionary relaxation has pairwise conflict rows only.  This wrapper
separates violated 3-way rows using the same exact bitset SP implementation
as rank5_fast_pressure_agent26.py; floating LP values select candidates only.
"""
import argparse
import json
import multiprocessing as mp
import os
import pathlib

import rank5_finite_dictionary_agent26 as exact
import rank5_fast_pressure_agent26 as fast

MAX_TRIPLE_CUTS = 500
EPS = 1e-8


def separate_triples(R, base, adj, frac, checked, limit):
    """Add violated exact SP triple cuts; return (new cuts, tested triples)."""
    order = sorted(
        (i for i, value in enumerate(frac) if float(value) > EPS),
        key=lambda i: (-float(frac[i]), i),
    )
    if len(order) < 3:
        return 0, 0

    initial = exact.sp(base)
    if initial is None:
        raise AssertionError("fixed base unexpectedly fails Sardinas-Patterson")
    one = {}
    for i in order:
        state = exact.sp_add(base, initial, R.words[i])
        if state is None:
            raise AssertionError("candidate pool contains a non-UD extension")
        one[i] = state

    added = tested = 0
    n = R.n
    for p, i in enumerate(order):
        xi = float(frac[i])
        if p + 2 >= len(order):
            break
        if xi + float(frac[order[p + 1]]) + float(frac[order[p + 2]]) <= 2 + EPS:
            break
        for q in range(p + 1, len(order) - 1):
            j = order[q]
            xij = xi + float(frac[j])
            if q + 1 >= len(order) or xij + float(frac[order[q + 1]]) <= 2 + EPS:
                break
            if j not in adj[i]:
                continue
            pair = (i, j) if i < j else (j, i)
            pair_state = exact.sp_add(base + [R.words[i]], one[i], R.words[j])
            if pair_state is None:
                raise AssertionError("compatibility graph missed a pair obstruction")
            for k in order[q + 1:]:
                if xij + float(frac[k]) <= 2 + EPS:
                    break
                if k not in adj[i] or k not in adj[j]:
                    continue
                triple = tuple(sorted((i, j, k)))
                if triple in checked:
                    continue
                checked.add(triple)
                tested += 1
                state = exact.sp_add(
                    base + [R.words[i], R.words[j]],
                    pair_state,
                    R.words[k],
                )
                if state is not None:
                    continue
                row = [0] * n
                row[i] = row[j] = row[k] = 1
                before = len(R.rows)
                R.add(row, 2, "triple-sp")
                if len(R.rows) > before:
                    added += 1
                    if added >= limit:
                        return added, tested
    return added, tested


def install():
    global MAX_TRIPLE_CUTS
    fast.install()
    if getattr(exact.build, "_agent56_triple_sp", False):
        return
    original_build = exact.build

    def triple_build(root, excluded=(), selected=(), verbose=True):
        R, adj, result, bound, multipliers, reduced = original_build(
            root, excluded, selected, verbose
        )
        if not R.words or result is None or not result.success:
            return R, adj, result, bound, multipliers, reduced

        base = list(map(exact.decode, exact.ROOTS[root][0])) + list(selected)
        checked = set()
        for round_number in range(10):
            if bound is not None and bound < (R.B + 1) * exact.D:
                break
            added, tested = separate_triples(
                R, base, adj, result.x, checked, MAX_TRIPLE_CUTS
            )
            if verbose:
                print(
                    "  triple-sp",
                    "round", round_number,
                    "tested", tested,
                    "added", added,
                    "rows", len(R.rows),
                    flush=True,
                )
            if not added:
                break
            result, bound, multipliers, reduced = R.lp()
            if not result.success:
                break
            if bound is not None and bound < (R.B + 1) * exact.D:
                break
            if exact.cut(R, adj, result.x):
                result, bound, multipliers, reduced = R.lp()
                if not result.success:
                    break
        return R, adj, result, bound, multipliers, reduced

    triple_build._agent56_triple_sp = True
    exact.build = triple_build


def self_test():
    install()
    base = list(map(exact.decode, exact.ROOTS[1][0]))
    triple = ["abbb", "aabb", "aabbab"]
    assert exact.sp(base) is not None
    for i in range(3):
        pair = [triple[j] for j in range(3) if j != i]
        assert exact.sp(base + pair) is not None, (base, pair)
    assert exact.sp(base + triple) is None, (base, triple)
    print("PASS: exact three-way SP obstruction; all three pairs remain UD")


def worker(task):
    install()
    return exact.worker(task)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--roots", default="1,2,3,4,7,10")
    parser.add_argument("--start", type=int, default=20)
    parser.add_argument("--stop", type=int, default=10000)
    parser.add_argument("--workers", type=int, default=2)
    parser.add_argument("--nodes", type=int, default=2000)
    parser.add_argument("--max-triple-cuts", type=int, default=500)
    parser.add_argument("--shards", type=int, default=1)
    parser.add_argument("--shard", type=int, default=0)
    parser.add_argument("--skip-finished", action="store_true")
    parser.add_argument("--self-test", action="store_true")
    args = parser.parse_args()
    if args.self_test:
        self_test()
        return
    if not (1 <= args.workers and 1 <= args.nodes and 1 <= args.max_triple_cuts):
        raise SystemExit("workers, nodes and max-triple-cuts must be positive")
    if not (1 <= args.shards and 0 <= args.shard < args.shards):
        raise SystemExit("invalid shard selection")

    global MAX_TRIPLE_CUTS
    MAX_TRIPLE_CUTS = args.max_triple_cuts
    install()
    output = pathlib.Path(
        os.environ.get("H5_REPLAY_DIR", "rank5_triple_sp_agent56_logs")
    )
    output.mkdir(exist_ok=True, parents=True)
    tasks = []
    for root in map(int, args.roots.split(",")):
        for task in exact.tasks(root):
            _, name, _, _ = task
            index = -1 if name == "none" else int(name[3:])
            if not (args.start <= index < args.stop):
                continue
            if index % args.shards != args.shard:
                continue
            result_path = output / f"r{root}-{name}.result.json"
            if args.skip_finished and result_path.exists():
                try:
                    if json.loads(result_path.read_text())["ok"]:
                        continue
                except (OSError, ValueError, KeyError):
                    pass
            tasks.append((*task, args.nodes))

    print("TASKS", len(tasks), flush=True)
    tasks.sort(
        key=lambda task: (
            -1 if task[1] == "none" else int(task[1][3:]),
            task[0],
        )
    )
    failed = []
    completed = []
    with mp.Pool(args.workers) as pool:
        for result in pool.imap_unordered(worker, tasks, chunksize=1):
            print(json.dumps(result, sort_keys=True), flush=True)
            completed.append((result["root"], result["name"]))
            if not result["ok"]:
                failed.append((result["root"], result["name"]))
    expected = sorted((task[0], task[1]) for task in tasks)
    assert sorted(completed) == expected
    print(
        "COMPLETE", len(completed),
        "FAILED", json.dumps(failed),
        flush=True,
    )
    if failed:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
