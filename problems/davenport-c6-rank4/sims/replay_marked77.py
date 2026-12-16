#!/usr/bin/env python3
"""Reproduce one-outlier marked residual searches without dirtying the checkout.

The wrapper copies the pinned problem-local sims directory into SNIPER_REPLAY_OUT,
regenerates the canonical inputs, validates marked_census77.tsv, and runs an exact
C++17 affine-constraint search on one selected residual profile slice.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys

EXPECTED = {
    "marked_222": 53,
    "general_1_32": 94,
    "general_1_22": 19,
    "general_1_3": 6,
    "general_1_2": 2,
    "general_2_22": 55,
    "general_2_3": 16,
    "general_2_2": 6,
    "general_2_none": 1,
    "general_3_32": 19,
    "general_3_3": 2,
}
assert sum(EXPECTED.values()) == 273


def digest(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def tail(path: Path, count: int = 24) -> str:
    if not path.exists():
        return ""
    return "\n".join(path.read_text(errors="replace").splitlines()[-count:])


def run_step(name: str, command: list[str], cwd: Path, log: Path,
             timeout: int = 180) -> None:
    with log.open("wb") as out:
        result = subprocess.run(command, cwd=cwd, stdout=out,
                                stderr=subprocess.STDOUT, timeout=timeout)
    if result.returncode:
        print(f"STEP_FAILED {name} returncode={result.returncode}")
        print(tail(log, 80))
        raise SystemExit(result.returncode)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--profile", required=True,
                        help="e.g. marked_222 or general_1_32")
    parser.add_argument("--first", type=int, default=1,
                        help="1-based index in the residual profile")
    parser.add_argument("--last", type=int, default=0,
                        help="inclusive residual index; 0 means the final row")
    parser.add_argument("--timeout", type=int, default=870)
    parser.add_argument("--revision", required=True)
    args = parser.parse_args()

    if args.profile not in EXPECTED:
        parser.error(f"unknown residual profile {args.profile!r}")
    if args.first < 1 or args.last < 0 or args.timeout < 1:
        parser.error("invalid slice or timeout")
    out = Path(os.environ["SNIPER_REPLAY_OUT"]).resolve()
    out.mkdir(parents=True, exist_ok=True)
    source_dir = Path(__file__).resolve().parent
    work = out / "work"
    if work.exists():
        shutil.rmtree(work)
    shutil.copytree(source_dir, work,
                    ignore=shutil.ignore_patterns("__pycache__", "*.pyc"))

    run_step("marked_patterns77",
             [sys.executable, "-B", "marked_patterns77.py"], work,
             out / "01-marked-patterns.log")
    run_step("marked_general77",
             [sys.executable, "-B", "marked_general77.py"], work,
             out / "02-marked-general.log")
    run_step("punctured_profiles77",
             [sys.executable, "-B", "punctured_profiles77.py", "--write"],
             work, out / "03-punctured-profiles.log")
    run_step("resume_marked77",
             [sys.executable, "-B", "resume_marked77.py", "marked_census77.tsv"],
             work, out / "04-resume-manifest.log")

    residual = work / f"remaining_{args.profile}.txt"
    if not residual.is_file():
        raise SystemExit(f"missing residual input: {residual.name}")
    rows = residual.read_text().splitlines()
    expected = EXPECTED[args.profile]
    if len(rows) != expected:
        raise SystemExit(
            f"residual-count mismatch for {args.profile}: "
            f"expected {expected}, generated {len(rows)}"
        )
    last = args.last or len(rows)
    if not (1 <= args.first <= last <= len(rows)):
        parser.error(f"slice must lie in 1..{len(rows)}")
    selected = rows[args.first - 1:last]
    selected_path = out / "selected.txt"
    selected_path.write_text("\n".join(selected) + "\n")
    if any(len(row.split()) != 2 for row in selected):
        raise SystemExit("malformed selected pattern row")

    binary = out / "one_outlier_affine77"
    compile_log = out / "05-compile.log"
    run_step("compile-affine77",
             ["g++", "-O3", "-std=c++17", "one_outlier_affine77.cpp",
              "-o", str(binary)], work, compile_log, timeout=300)

    stdout_path, stderr_path = out / "06-search.stdout", out / "06-search.stderr"
    try:
        with stdout_path.open("wb") as stdout, stderr_path.open("wb") as stderr:
            result = subprocess.run(
                [str(binary), str(selected_path),
                 str(work / "punctured_profiles77.txt")],
                cwd=work, stdout=stdout, stderr=stderr, timeout=args.timeout
            )
        returncode = result.returncode
    except subprocess.TimeoutExpired:
        summary = {
            "status": "timeout",
            "revision": args.revision,
            "profile": args.profile,
            "first": args.first,
            "last": last,
            "selected": len(selected),
            "input_sha256": digest(selected_path),
            "source_sha256": digest(work / "one_outlier_affine77.cpp"),
            "timeout_seconds": args.timeout,
        }
        (out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
        print(json.dumps(summary, sort_keys=True))
        print(tail(stderr_path, 40))
        return 124

    err = stderr_path.read_text(errors="replace")
    stdout = stdout_path.read_text(errors="replace")
    started = len(re.findall(r"^PATTERN ", err, flags=re.MULTILINE))
    match = re.search(
        r"TOTAL bases (\d+) covers (\d+) pass (\d+) solutions (\d+)", err
    )
    solutions = len(re.findall(r"^SOLUTION ", stdout, flags=re.MULTILINE))
    if returncode:
        status = "search-error"
    elif match is None or started != len(selected):
        status = "incomplete"
    elif solutions or int(match.group(4)):
        status = "candidate-found"
    else:
        status = "complete-no-solution"
    summary = {
        "status": status,
        "revision": args.revision,
        "profile": args.profile,
        "first": args.first,
        "last": last,
        "selected": len(selected),
        "patterns_started": started,
        "bases": int(match.group(1)) if match else None,
        "active_covers": int(match.group(2)) if match else None,
        "known_class_passes": int(match.group(3)) if match else None,
        "solutions": int(match.group(4)) if match else solutions,
        "returncode": returncode,
        "input_sha256": digest(selected_path),
        "source_sha256": digest(work / "one_outlier_affine77.cpp"),
    }
    (out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps(summary, sort_keys=True))
    print("SEARCH_STDERR_TAIL\n" + tail(stderr_path))
    if stdout.strip():
        print("SEARCH_STDOUT\n" + tail(stdout_path, 80))
    return 0 if status in ("complete-no-solution", "candidate-found") else 2


if __name__ == "__main__":
    raise SystemExit(main())
