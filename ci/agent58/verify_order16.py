#!/usr/bin/env python3
"""Reproduce the exact order-16 rank-eight macro census and a bounded UNSAT slice."""
from __future__ import annotations
import argparse
import pathlib
import subprocess

def run(argv, *, timeout=300):
    return subprocess.run(argv, check=True, text=True, capture_output=True, timeout=timeout)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--source", required=True, type=pathlib.Path)
    ap.add_argument("--lean", required=True, type=pathlib.Path)
    ap.add_argument("--expected-revision", required=True)
    ap.add_argument("--out", required=True, type=pathlib.Path)
    ap.add_argument("--slice", type=int, default=32)
    args = ap.parse_args()
    src = args.source / "problems/wang-yang-lu-even-blowup-inversion/sims"
    args.out.mkdir(parents=True, exist_ok=True)
    actual = run(["git", "-C", str(args.source), "rev-parse", "HEAD"]).stdout.strip()
    if actual != args.expected_revision:
        raise SystemExit(f"source revision mismatch: {actual} != {args.expected_revision}")
    lean = args.lean
    shapes_bin = args.out / "shapes16"
    cover_bin = args.out / "cover16"
    shapes_txt = args.out / "shapes16.txt"
    gxx = ["g++", "-O3", "-std=c++20"]
    run(gxx + [str(src / "sharp_core_shapes58.cpp"), "-o", str(shapes_bin)], timeout=180)
    run(gxx + [str(src / "sharp_core_cover58.cpp"),
               str(lean / "lib/lean/libcadical.a"),
               str(lean / "lib/libc++.a"),
               str(lean / "lib/libc++abi.a"), "-lpthread", "-o", str(cover_bin)],
        timeout=180)
    gen = run([str(shapes_bin), "16"], timeout=180)
    shapes_txt.write_text(gen.stdout)
    rows = gen.stdout.splitlines()
    ids = [int(row.split()[0]) for row in rows]
    if len(rows) != 2841 or ids != list(range(2841)):
        raise SystemExit(f"macro census mismatch: rows={len(rows)}, first/last={ids[:2]}/{ids[-2:]}")
    if "quick pass=26070 rank=12540 density=77670 unique=2841" not in gen.stderr:
        raise SystemExit("macro prefilter census did not match the recorded exact counts")
    result = run([str(cover_bin), str(shapes_txt), "0", "1", str(args.slice),
                  "30", "10000000"], timeout=900)
    out = result.stdout.splitlines()
    if len(out) != args.slice:
        raise SystemExit(f"coefficient solver returned {len(out)} rows, expected {args.slice}")
    for expected, line in enumerate(out):
        fields = line.split()
        if len(fields) < 6 or int(fields[0]) != expected:
            raise SystemExit(f"malformed/missing shape result: {line}")
        status = int(fields[1])
        metrics = dict(x.split("=", 1) for x in fields[2:] if "=" in x)
        if status != 20:
            raise SystemExit(f"shape {expected}: CaDiCaL status {status}, not UNSAT: {line}")
        if metrics.get("stopped") != "0":
            raise SystemExit(f"shape {expected}: order enumeration hit its cap: {line}")
        if metrics.get("full") != "0":
            raise SystemExit(f"shape {expected}: direct full-quotient exclusion, unexpected in this slice: {line}")
        if int(metrics.get("states", "0")) <= 0:
            raise SystemExit(f"shape {expected}: no chronological states checked")
    (args.out / "order16-slice.txt").write_text(result.stdout)
    print(f"PASS: exact 2,841-shape order-16 census; first {args.slice} shapes have exhaustive-order CaDiCaL UNSAT certificates.")
    print(result.stdout)

if __name__ == "__main__":
    main()
