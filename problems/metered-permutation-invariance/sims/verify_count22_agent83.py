#!/usr/bin/env python3
"""Exact postprocessor for n=22 all-length adjacent meter comparison.
The input records are frozen raw integer rows from the native disk Ferrers
solver, not a reconstruction of its billion-state arithmetic.
"""
from fractions import Fraction as F
from pathlib import Path
import re
import sys

CAP = 32760
SEP = F(4217, 200)
ROW = re.compile(r"h (\d+) div (\d+) min (-?\d+) max (-?\d+) empty (-?\d+) rate (\d+)/(\d+)(?: approx .*|$)")

def read(path, meter, sign, last):
    text = Path(path).read_text()
    config = next(line for line in text.splitlines() if line.startswith("n=22 t="))
    L = 13 if meter == 10 else 12
    assert config.startswith(f"n=22 t={meter} L={L} K=5 B=0 K1=0 board=2, young=0, count=1 sign={sign} A=2108 D=100 cap={CAP} "), config
    rows = {}
    product = 1
    for line in text.splitlines():
        if not line.startswith("h "):
            continue
        match = ROW.fullmatch(line)
        assert match, line
        h, d, lo, hi, empty, rn, rd = map(int, match.groups())
        assert h == len(rows) and rd > 0
        assert -CAP <= lo <= empty <= hi <= CAP
        assert (lo > 0 if sign > 0 else hi < 0)
        if h == 0:
            assert (d, lo, hi, empty, rn, rd) == (0, sign*CAP, sign*CAP, sign*CAP, 0, 1)
        else:
            assert d > 0
            product *= d
        rows[h] = (F(product*sign*empty, CAP), F(rn, rd))
    assert len(rows) == last+1
    return rows

def compare(lower, upper):
    assert lower[36][1] == F(560266, 26570) > SEP
    assert upper[70][1] == F(41029, 1946) < SEP
    # Rate printed at iteration h is a raw one-step witness on f_(h-1).
    def envelope(rows, anchor, m, fn):
        candidates = []
        if m in rows:
            candidates.append(rows[m][0])
        if m >= anchor:
            candidates.append(rows[anchor][0]*SEP**(m-anchor))
        return fn(candidates)
    ratios = []
    for m in range(12, 70):
        lo = envelope(lower, 35, m, max)
        hi = envelope(upper, 69, m, min)
        assert lo > hi, (m, lo, hi)
        ratios.append((lo/hi, m))
    # Explicit common-separator anchors, independent of any finite-dot max/min:
    lo69 = lower[35][0]*SEP**34
    hi69 = upper[69][0]
    assert lo69 > hi69
    weakest, m = min(ratios)
    assert weakest > F(1006999, 1000000)
    print(f"PASS 58 exact strict comparisons m=12..69; weakest m={m}, ratio>{weakest.numerator*10**6//weakest.denominator}/1000000")
    print(f"PASS permanent anchor at m=69; ratio>{(lo69/hi69).numerator*10**6//(lo69/hi69).denominator}/1000000")
    print("PASS 560266/26570 > 4217/200 > 41029/1946")
    print("Conditional on the exact native row certificate, strict all m>=12; equality m<=11.")

if __name__ == "__main__":
    base = Path(__file__).resolve().parents[1]/"im-results"/"count22-agent83"
    compare(read(sys.argv[1] if len(sys.argv)>1 else base/"lower.log",10,1,36),
            read(sys.argv[2] if len(sys.argv)>2 else base/"upper.log",11,-1,70))
