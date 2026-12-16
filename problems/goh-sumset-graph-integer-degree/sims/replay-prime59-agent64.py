#!/usr/bin/env python3
"""Reproducible one-group replay of the pinned ordinary-prime closure search.

The source is pinned separately as a replay dependency. Outputs are written only
under SNIPER_REPLAY_OUT so the replay controller can verify a clean checkout.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import time


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--q", type=int, required=True)
    parser.add_argument("--num", type=int, required=True)
    parser.add_argument("--den", type=int, required=True)
    parser.add_argument("--mode", choices=("list", "C", "B"), required=True)
    parser.add_argument("--size", type=int, default=0)
    parser.add_argument("--degree", type=int, default=0)
    args = parser.parse_args()

    root = Path(__file__).resolve().parents[3]
    source = root / "problems/goh-sumset-graph-integer-degree/sims/ordinary-prime-closure-agent41-v4.cpp"
    if not source.is_file() or source.is_symlink():
        raise SystemExit("missing or symlinked pinned C++ source")
    compiler = shutil.which("g++")
    if compiler is None:
        raise SystemExit("g++ is unavailable")
    out = Path(os.environ["SNIPER_REPLAY_OUT"]).resolve()
    out.mkdir(parents=True, exist_ok=True)
    binary = out / "ambient-v4"
    compile_log = out / "compile.log"
    compile_cmd = [compiler, "-O3", "-march=native", "-std=c++17", str(source), "-o", str(binary)]
    start = time.monotonic()
    with compile_log.open("wb") as stream:
        built = subprocess.run(compile_cmd, cwd=root, stdout=stream, stderr=subprocess.STDOUT)
    if built.returncode:
        raise SystemExit(f"C++ compilation failed with exit {built.returncode}; see compile.log")

    command = [str(binary), str(args.q), str(args.num), str(args.den), args.mode]
    if args.mode != "list":
        if args.size < 2:
            raise SystemExit("C/B mode requires --size >= 2")
        command.extend((str(args.size), str(args.degree)))
    ran = subprocess.run(command, cwd=root, text=True, stdout=subprocess.PIPE,
                         stderr=subprocess.STDOUT, check=False)
    elapsed = round(time.monotonic() - start, 3)
    output = ran.stdout
    (out / "run.log").write_text(output, encoding="utf-8")
    summary = next((line for line in output.splitlines() if line.startswith("DONE ")), None)
    strict = "strict=1" in summary if summary else False
    report = {
        "q": args.q, "threshold": f"{args.num}/{args.den}",
        "mode": args.mode, "size": args.size, "degree": args.degree,
        "source": str(source.relative_to(root)),
        "source_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
        "compiler": subprocess.check_output([compiler, "--version"], text=True).splitlines()[0],
        "compile_exit": built.returncode, "search_exit": ran.returncode,
        "seconds_including_compile": elapsed, "strict_counterexample": strict,
        "summary": summary,
    }
    (out / "result.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(output, end="")
    print("REPLAY_REPORT " + json.dumps(report, sort_keys=True), flush=True)
    if ran.returncode not in (0, 1):
        raise SystemExit(f"search exited unexpectedly with {ran.returncode}")
    if ran.returncode == 1 and not strict:
        raise SystemExit("search returned 1 without its strict=1 certificate marker")
    if ran.returncode == 0 and args.mode != "list" and summary is None:
        raise SystemExit("search returned success without a DONE summary")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
