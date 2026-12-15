#!/usr/bin/env python3
"""Reproduce the order-16 rank-eight candidate and its exact rho certificate."""
from __future__ import annotations
import argparse
import pathlib
import subprocess

def run(argv, timeout=300):
    return subprocess.run(argv, check=True, text=True, capture_output=True, timeout=timeout)

def metrics(line):
    return dict(x.split("=", 1) for x in line.split()[2:] if "=" in x)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--source", required=True, type=pathlib.Path)
    ap.add_argument("--lean", required=True, type=pathlib.Path)
    ap.add_argument("--expected-revision", required=True)
    ap.add_argument("--out", required=True, type=pathlib.Path)
    args = ap.parse_args()
    src = args.source / "problems/wang-yang-lu-even-blowup-inversion/sims"
    args.out.mkdir(parents=True, exist_ok=True)
    actual = run(["git", "-C", str(args.source), "rev-parse", "HEAD"]).stdout.strip()
    if actual != args.expected_revision:
        raise SystemExit(f"source revision mismatch: {actual} != {args.expected_revision}")
    lean = args.lean
    lean_bin = lean / "bin/lean"
    version = run([str(lean_bin), "--version"]).stdout.strip()
    if "4.36.0-rc2" not in version:
        raise SystemExit(f"unexpected Lean toolchain: {version}")
    lean_proof = args.source / "problems/wang-yang-lu-even-blowup-inversion/im-results/order16-diagonal-count58.lean"
    lean_result = run([str(lean_bin), str(lean_proof)], timeout=180)
    (args.out / "lean-proof.log").write_text(lean_result.stdout + lean_result.stderr)
    shapes_bin, cover_bin = args.out / "shapes16", args.out / "cover16"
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
        raise SystemExit(f"macro census mismatch: rows={len(rows)}, ids={ids[:2]}..{ids[-2:]}")
    if "quick pass=26070 rank=12540 density=77670 unique=2841" not in gen.stderr:
        raise SystemExit("macro prefilter census did not match the recorded exact counts")
    prefix = run([str(cover_bin), str(shapes_txt), "0", "1", "5", "30", "10000000"], timeout=300)
    prefix_rows = prefix.stdout.splitlines()
    if len(prefix_rows) != 5:
        raise SystemExit(f"UNSAT prefix returned {len(prefix_rows)} rows")
    for i, line in enumerate(prefix_rows):
        m = metrics(line)
        if int(line.split()[0]) != i or int(line.split()[1]) != 20 or m.get("stopped") != "0":
            raise SystemExit(f"shape {i} is not a completed UNSAT exclusion: {line}")
    (args.out / "order16-prefix.txt").write_text(prefix.stdout)
    candidate = run([str(cover_bin), str(shapes_txt), "288", "1", "289", "30", "10000000"], timeout=300)
    cand_rows = candidate.stdout.splitlines()
    if len(cand_rows) != 1:
        raise SystemExit(f"candidate search returned {len(cand_rows)} rows")
    line = cand_rows[0]
    m = metrics(line)
    if int(line.split()[0]) != 288 or int(line.split()[1]) != 10 or m.get("stopped") != "0":
        raise SystemExit(f"shape 288 was not a completed SAT candidate: {line}")
    if m.get("full") != "0" or m.get("states") != "291840":
        raise SystemExit(f"shape 288 enumeration changed: {line}")
    if m.get("U") != "1005,378,3067,36,1,":
        raise SystemExit(f"shape 288 SAT assignment changed: {line}")
    (args.out / "candidate-shape.txt").write_text(rows[288] + "\n")
    (args.out / "candidate-sat.txt").write_text(line + "\n")
    verifier = args.out / "verify-rho"
    run(gxx + [str(src / "verify_rank8_tournament58.cpp"), "-o", str(verifier)], timeout=180)
    check = run([str(verifier), str(args.out / "candidate-shape.txt"), str(args.out / "candidate-sat.txt")], timeout=300)
    (args.out / "rho-certificate.txt").write_text(check.stdout)
    print("PASS: Lean formalization; 2,841 exact macro shapes; five completed UNSAT exclusions; shape 288 yields a rank-eight isotropic completion with rho=8.")
    print(prefix.stdout)
    print(line)
    print(check.stdout)

if __name__ == "__main__":
    main()
