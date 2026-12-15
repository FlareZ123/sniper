#!/usr/bin/env python3
"""Exact-rational gate for the n=20, t=11 upper spatial-product experiment.

The lower comparison is the published A68 n=20, t=10 product witness.
A non-separating result is a valid experiment outcome, not a proof failure.
"""
from fractions import Fraction
import re
import sys

LOWER_ANCHOR = Fraction(328058954916659311625118142, 53400814475085)
LOWER_RATE = Fraction(46418726332055, 2453949120512)
ROW = re.compile(
    r"iter=(\d+) rate=(\d+)/(\d+) approx=([0-9.eE+-]+) "
    r"prefix_lo=(\d+) prefix_hi=(\d+) min=(\d+) max=(\d+) "
    r"scale=(\d+)/(\d+)"
)

def main(path: str) -> None:
    data = open(path, encoding="utf-8").read()
    assert "classical_prefix=" in data and "PASS" in data, "missing exact prefix-mass check"
    rows = []
    for line in data.splitlines():
        match = ROW.search(line)
        if match:
            i, rn, rd, approx, plo, phi, mn, mx, sn, sd = match.groups()
            row = {
                "i": int(i), "rate": Fraction(int(rn), int(rd)),
                "approx": float(approx), "prefix_lo": int(plo),
                "prefix_hi": int(phi), "min": int(mn), "max": int(mx),
                "scale_num": int(sn), "scale_den": int(sd),
            }
            assert row["rate"] > 0
            assert row["prefix_lo"] > 0 and row["prefix_hi"] >= row["prefix_lo"]
            assert 0 < row["min"] <= row["max"]
            assert abs(float(row["rate"]) - row["approx"]) <= 2e-8 * max(1.0, abs(row["approx"]))
            rows.append(row)
    assert [r["i"] for r in rows] == list(range(36)), f"expected iterations 0..35, got {[r['i'] for r in rows]}"
    last = rows[-1]
    upper_rate = last["rate"]
    upper_anchor = Fraction(last["prefix_hi"], last["min"])
    print(f"final upper rate = {upper_rate} = {float(upper_rate):.12f}")
    print(f"final upper anchor at m=11 = {upper_anchor}")
    print(f"lower rate = {LOWER_RATE} = {float(LOWER_RATE):.12f}")
    print(f"lower anchor at m=10 = {LOWER_ANCHOR}")
    if upper_rate >= LOWER_RATE:
        print("NO RATE SEPARATION: this upper product does not beat the existing lower product.")
        return
    print("RATE SEPARATION: upper rate is strictly below the lower rate.")
    ratio26 = LOWER_ANCHOR * LOWER_RATE**16 / (upper_anchor * upper_rate**15)
    print(f"lower/upper bound ratio at m=26 = {ratio26} ({float(ratio26):.12f})")
    crossover = next((m for m in range(26, 10001)
                      if LOWER_ANCHOR * LOWER_RATE**(m-10) >
                         upper_anchor * upper_rate**(m-11)), None)
    if crossover == 26:
        print("ALL-LENGTH TAIL GATE: strict separation begins at m=26; existing exact bridge covers m=12..25.")
    elif crossover is not None:
        print(f"FINITE BRIDGE REQUIRED: rate separation begins at m={crossover}; lengths 12..{crossover-1} still need certified bounds.")
    else:
        print("No crossover found through m=10000; retain as a partial bound only.")

if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: verify_n20_upper.py <adapter-log>")
    main(sys.argv[1])
