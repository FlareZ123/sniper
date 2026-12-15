#!/usr/bin/env python3
"""Exact p=29 branch replay for Isbell's Gordon-game conjecture.

This tests the stronger finite claim that Black's first response 3 after
White's normalized opening 1 defeats every legal White reply. It does not
prove the all-primes conjecture.
"""
import argparse
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import json
import subprocess
import sys
import time

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--source", required=True)
    ap.add_argument("--seconds", type=int, default=840)
    ap.add_argument("--tablebits", type=int, default=27)
    ap.add_argument("--canonical-depth", type=int, default=26)
    ap.add_argument("--out-dir", required=True)
    ap.add_argument("--replies", nargs="+", type=int, required=True)
    a = ap.parse_args()
    allowed = {2, *range(6, 29)}
    if a.seconds < 1 or a.seconds > 840 or a.tablebits < 10 or a.tablebits > 28:
        raise SystemExit("invalid solver budget")
    if a.canonical_depth < 0 or a.canonical_depth > 26:
        raise SystemExit("invalid canonicalization depth")
    if not 1 <= len(a.replies) <= 4 or len(set(a.replies)) != len(a.replies):
        raise SystemExit("supply 1-4 distinct White replies")
    if any(y not in allowed for y in a.replies):
        raise SystemExit("White reply outside the 24 legal branches")
    source = Path(a.source)
    if not source.is_file():
        raise SystemExit(f"missing tracked solver source: {source}")
    out = Path(a.out_dir)
    out.mkdir(parents=True, exist_ok=True)
    exe = out / "gordon-p29"
    build = subprocess.run(
        ["g++", "-O3", "-march=native", "-std=c++17", str(source), "-o", str(exe)],
        stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, check=False)
    (out / "build.log").write_text(build.stdout)
    if build.returncode:
        print(build.stdout, flush=True)
        return build.returncode
    def solve(y):
        cmd = [str(exe), "29", str(a.tablebits), str(a.seconds), "3", str(y), str(a.canonical_depth)]
        started = time.monotonic()
        try:
            r = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                               text=True, timeout=a.seconds + 90, check=False)
            return {"white_reply": y, "returncode": r.returncode,
                    "elapsed_seconds": round(time.monotonic() - started, 3), "log": r.stdout}
        except subprocess.TimeoutExpired as e:
            return {"white_reply": y, "returncode": 124,
                    "elapsed_seconds": round(time.monotonic() - started, 3),
                    "log": (e.stdout or "") + "\nHARNESS TIMEOUT\n"}
    with ThreadPoolExecutor(max_workers=len(a.replies)) as pool:
        results = list(pool.map(solve, a.replies))
    for result in results:
        y = result["white_reply"]
        log = result.pop("log")
        (out / f"white-reply-{y}.log").write_text(log)
        print(f"WHITE_REPLY {y} RETURN_CODE {result['returncode']} ELAPSED {result['elapsed_seconds']}", flush=True)
        print(log, flush=True)
    wins = [r["white_reply"] for r in results if r["returncode"] == 0]
    losses = [r["white_reply"] for r in results if r["returncode"] == 3]
    unknown = [r["white_reply"] for r in results if r["returncode"] not in (0, 3)]
    summary = {"p": 29, "white_opening": 1, "black_reply": 3,
               "tablebits": a.tablebits, "canonical_depth": a.canonical_depth,
               "seconds_per_branch": a.seconds, "results": results,
               "black_wins": wins, "black_losses": losses, "unknown": unknown}
    (out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    print("BLACK_WINS", wins, "BLACK_LOSSES", losses, "UNKNOWN", unknown, flush=True)
    return 0 if len(wins) == len(a.replies) else 1

if __name__ == "__main__":
    sys.exit(main())
