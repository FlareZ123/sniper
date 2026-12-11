#!/usr/bin/env python3
"""Exhaustively enumerate bridgeless cubic two-pole closures by 2-factors.

For each bridgeless cubic closure H and each edge e lying in every
power-of-two cycle of H, delete e and record the full terminal-path
length spectrum of H-e.  Such a deletion is a connected two-terminal
network with no internal power-of-two cycle.  Pairing two recorded poles
gives the exact 2-edge-sum cross-cycle count.
"""
from __future__ import annotations

import argparse
import concurrent.futures
import itertools
import pathlib
import subprocess
import tempfile
import time


def partitions(n: int, least: int = 3):
    if n == 0:
        yield ()
        return
    for part in range(least, n + 1):
        for rest in partitions(n - part, part):
            yield (part,) + rest


def is_power_cycle_length(n: int) -> bool:
    return n >= 4 and (n & (n - 1)) == 0


def parse_witness(line: str):
    fields = line.split()
    n, u, v = map(int, fields[:3])
    factor = tuple(int(x) for x in fields[3].rstrip(",").split(","))
    mate = tuple(int(x) for x in fields[4].rstrip(",").split(","))
    spectrum = tuple(int(x) for x in fields[5].rstrip(",").split(","))
    return spectrum, (n, u, v, factor, mate)


def cross_count(a: tuple[int, ...], b: tuple[int, ...], cap: int = 2):
    """Count crossing power cycles, saturating at cap."""
    total = 0
    witnesses = []
    for r, nr in enumerate(a):
        if not nr:
            continue
        for s, ns in enumerate(b):
            if ns and is_power_cycle_length(r + s):
                contribution = nr * ns
                total += contribution
                witnesses.append((r, s, contribution))
                if total >= cap:
                    return cap, witnesses
    return total, witnesses


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-order", type=int, default=18)
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--timeout", type=int, default=240,
                        help="per 2-factor partition, in seconds")
    parser.add_argument("--source", type=pathlib.Path,
                        default=pathlib.Path(__file__).with_name("pfree_two_poles.cpp"))
    args = parser.parse_args()

    if args.max_order < 4 or args.max_order > 20 or args.max_order % 2:
        parser.error("--max-order must be an even integer from 4 through 20")

    executable = pathlib.Path(tempfile.gettempdir()) / "sniper_pfree_two_poles"
    subprocess.run(
        ["g++", "-O3", "-std=c++17", str(args.source), "-o", str(executable)],
        check=True,
    )

    tasks = [(n, part) for n in range(4, args.max_order + 1, 2)
             for part in partitions(n)]
    spectra: dict[tuple[int, ...], tuple[int, int, int, tuple[int, ...], tuple[int, ...]]] = {}
    failed = []
    completed = 0

    def run(task):
        n, part = task
        start = time.monotonic()
        try:
            result = subprocess.run(
                [str(executable), *map(str, part)],
                capture_output=True, text=True, timeout=args.timeout, check=False,
            )
            return task, result.returncode, result.stdout, result.stderr, time.monotonic() - start
        except subprocess.TimeoutExpired as exc:
            return task, "TIMEOUT", exc.stdout or "", exc.stderr or "", time.monotonic() - start

    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for task, code, stdout, stderr, elapsed in pool.map(run, tasks):
            summary = stderr.strip().splitlines()[-1:] if stderr else []
            print(f"PART {task[1]} status={code} seconds={elapsed:.1f} {summary}", flush=True)
            if code != 0:
                failed.append((task, code))
                continue
            completed += 1
            for line in stdout.splitlines():
                spectrum, witness = parse_witness(line)
                spectra.setdefault(spectrum, witness)

    items = list(spectra.items())
    print(f"COMPLETE {completed}/{len(tasks)} FAILED {failed} UNIQUE_POLE_SPECTRA {len(items)}",
          flush=True)

    # A closure with zero power cycles is already an EG counterexample;
    # one with exactly one is already a solution to the target problem.
    for spectrum, witness in items:
        closure_power_cycles = sum(
            count for length, count in enumerate(spectrum)
            if is_power_cycle_length(length)
        )
        if closure_power_cycles <= 1:
            print("DIRECT_CLOSURE", witness, "spectrum", spectrum,
                  "power_cycles", closure_power_cycles, flush=True)

    # Every pole has zero internal power cycles.  A pair with exactly one
    # crossing power cycle is therefore a bridgeless cubic p=1 candidate.
    for i, (a, witness_a) in enumerate(items):
        for b, witness_b in items[i:]:
            count, path_pairs = cross_count(a, b)
            if count == 1:
                print("P1_TWO_EDGE_SUM", witness_a, witness_b,
                      "spectra", a, b, "path_pairs", path_pairs, flush=True)
                return

    if failed:
        print("INCOMPLETE: rerun failed partitions before treating absence as exhaustive.",
              flush=True)
    else:
        print("NO_P1_TWO_EDGE_SUM_FOUND", flush=True)


if __name__ == "__main__":
    main()
