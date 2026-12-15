#!/usr/bin/env python3
"""Replay the exact M=16 dyadic-center lower-bound search.

The search worker and its normalization proof are in check_dyadic_centers98.py.
This driver checks every normalized endpoint configuration at cutoff 5M+8=88.
"""
from __future__ import annotations

import argparse
from concurrent.futures import ProcessPoolExecutor
from time import perf_counter

from check_dyadic_centers98 import center, powers, task


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--jobs", type=int, default=4)
    args = parser.parse_args()
    M, k = 16, 8
    tasks = [
        (M, k, L, R)
        for L in range(M, (k + 2) * M)
        for R in range(L, (k + 2) * M)
        if L + R <= (k + 4) * M - 2
    ]
    tasks.sort(key=lambda t: (t[2] + t[3], t[2]))
    assert len(tasks) == 6280, len(tasks)

    started = perf_counter()
    total_nodes = 0
    completed = 0
    with ProcessPoolExecutor(max_workers=args.jobs) as executor:
        for L, R, nodes, middle in executor.map(task, tasks, chunksize=4):
            completed += 1
            total_nodes += nodes
            if middle is not None:
                candidate = (
                    set(range(-L - 2 * M + 1, -L + 1))
                    | set(range(R, R + 2 * M))
                    | set(middle)
                )
                assert len(candidate) <= 5 * M + k
                assert center(candidate) == powers(M) | {0}
                raise AssertionError(
                    f"counterexample to f(16)>=89: L={L}, R={R}, "
                    f"candidate={sorted(candidate)}"
                )
            if completed % 200 == 0:
                print(
                    f"progress {completed}/{len(tasks)} "
                    f"states={total_nodes}",
                    flush=True,
                )

    assert completed == 6280
    print(
        f"PASS: all {completed} normalized cases exclude |K|<=88; "
        f"states={total_nodes}; elapsed={perf_counter() - started:.2f}s",
        flush=True,
    )


if __name__ == "__main__":
    main()
