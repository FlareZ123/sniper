#!/usr/bin/env python3
"""Exact rational search for a common signed growth separator in Agent83 logs."""
from __future__ import annotations
from fractions import Fraction
from pathlib import Path
import re
import sys

CAP = 32760
ROW = re.compile(r"h (\d+) div (\d+) min (-?\d+) max (-?\d+) empty (-?\d+) rate (\d+)/(\d+)(?: approx .*|$)")

def read(path: Path, n: int, t: int, width: int, sign: int, threshold: int):
    lines = path.read_text().splitlines()
    prefix = f"n={n} t={t} L={width} K=5 B=0 K1=0 board=2, young=0, count=1 sign={sign} A={threshold} D=1 cap={CAP} "
    config = next((x for x in lines if x.startswith("n=")), "")
    assert config.startswith(prefix), (path, config, prefix)
    rows = {}
    product = 1
    for line in lines:
        if not line.startswith("h "):
            continue
        m = ROW.fullmatch(line)
        assert m, (path, line)
        h, d, lo, hi, empty, rn, rd = map(int, m.groups())
        assert h == len(rows) and rd > 0 and -CAP <= lo <= empty <= hi <= CAP
        assert (lo > 0 and hi > 0) if sign > 0 else (lo < 0 and hi < 0)
        if h == 0:
            assert (d, lo, hi, empty, rn, rd) == (0, sign*CAP, sign*CAP, sign*CAP, 0, 1)
        else:
            assert d > 0
            product *= d
        rows[h] = (Fraction(product * sign * empty, CAP), Fraction(rn, rd))
    assert len(rows) == 71, (path, len(rows))
    return rows

def seek(lower, upper):
    best = None
    rates_l = [(h, r) for h, (_, r) in lower.items() if r > 0]
    rates_u = [(h, r) for h, (_, r) in upper.items() if r > 0]
    for hl, (_, rl) in rates_l:
        for hu, (_, ru) in rates_u:
            if rl <= ru:
                continue
            gap = rl - ru
            a, b = hl - 1, hu - 1
            M = max(a, b)
            if a not in lower or b not in upper:
                continue
            la, ub = lower[a][0], upper[b][0]
            for k in range(1, 32):
                lam = ru + (rl - ru) * Fraction(k, 32)
                if best is None or gap > best[0]:
                    best = (gap, hl, hu, rl, ru, lam, "candidate-not-yet-gated")
                if not (la * lam**(M-a) > ub * lam**(M-b)):
                    continue
                weakest = None
                valid = True
                failed_at = None
                for m in range(12, M + 1):
                    lows, highs = [], []
                    if m in lower:
                        lows.append(lower[m][0])
                    if m >= a:
                        lows.append(la * lam**(m-a))
                    if m in upper:
                        highs.append(upper[m][0])
                    if m >= b:
                        highs.append(ub * lam**(m-b))
                    if not lows or not highs:
                        valid, failed_at = False, m
                        break
                    ratio = max(lows) / min(highs)
                    if ratio <= 1:
                        valid, failed_at = False, m
                        break
                    weakest = ratio if weakest is None else min(weakest, ratio)
                if valid:
                    return {"lower_row": hl, "upper_row": hu,
                            "lower_anchor": a, "upper_anchor": b,
                            "lambda": lam,
                            "permanent_ratio": la * lam**(M-a) / (ub * lam**(M-b)),
                            "weakest_finite_ratio": weakest}
    return best

def main():
    root = Path(sys.argv[1])
    any_pass = False
    for n in (19, 20):
        lo = read(root / f"{n}-lower.log", n, 10, n-9, 1, 1000000)
        hi = read(root / f"{n}-upper.log", n, 11, n-10, -1, 0)
        result = seek(lo, hi)
        if isinstance(result, dict):
            any_pass = True
            print(f"PASS n={n}: exact common separator {result['lambda']} using raw rows "
                  f"{result['lower_row']}/{result['upper_row']}; anchors "
                  f"{result['lower_anchor']}/{result['upper_anchor']}; "
                  f"permanent ratio {result['permanent_ratio']}; "
                  f"weakest finite ratio {result['weakest_finite_ratio']}")
        elif result is None:
            print(f"PARTIAL n={n}: no lower raw rate exceeds an upper raw rate in sampled rows")
        else:
            gap, hl, hu, rl, ru, lam, _ = result
            print(f"PARTIAL n={n}: best raw-rate gap {gap} at rows {hl}/{hu}: "
                  f"{rl} vs {ru}; tested separator {lam} did not pass the exact finite/permanent gate")
    if not any_pass:
        print("No all-length closure certified by this exploratory run; exact logs remain useful rate evidence.")

if __name__ == "__main__":
    main()
