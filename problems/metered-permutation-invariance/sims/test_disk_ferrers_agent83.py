#!/usr/bin/env python3
"""Exhaustive literal-queue replay of Agent83's exact projected-row operator."""
from __future__ import annotations
import math
import re
import subprocess
import sys

PASS = re.compile(r"SELFTEST PASS literal_queues=(\d+) raw_rate=(\d+)/(\d+) disk=1")

def falling(n: int, k: int) -> int:
    out = 1
    for j in range(k):
        out *= n - j
    return out

CASES = [
    # n, meter, visible width, sign; no hidden-age quotient (all visible ages retained).
    (6, 3, 4, 1),
    (6, 3, 4, -1),
    (7, 4, 5, 1),
    (7, 4, 5, -1),
    (8, 5, 6, 1),
    (8, 5, 6, -1),
]

def main() -> None:
    exe = sys.argv[1]
    total = 0
    for n, t, width, sign in CASES:
        args = [exe, str(n), str(t), str(width), "0", "0", "0",
                str(t), str(t), str(sign), "1", "1", "0"]
        proc = subprocess.run(args, text=True, stdout=subprocess.PIPE,
                              stderr=subprocess.STDOUT, timeout=90)
        if proc.returncode:
            raise SystemExit(f"oracle failed for {(n,t,width,sign)}:\n{proc.stdout}")
        match = PASS.search(proc.stdout)
        if not match:
            raise SystemExit(f"missing PASS receipt for {(n,t,width,sign)}:\n{proc.stdout}")
        got, num, den = map(int, match.groups())
        expected = sum(falling(n, p) for p in range(t + 1))
        if got != expected or num <= 0 or den <= 0:
            raise SystemExit(f"bad exact receipt {(n,t,width,sign)}: {got}, expected {expected}, rate {num}/{den}")
        total += got
        print(f"PASS n={n} t={t} L={width} sign={sign}: {got} literal queues, exact raw rate {num}/{den}")
    print(f"PASS {len(CASES)} signed literal-oracle runs; {total} ordered queues total")

if __name__ == "__main__":
    main()
