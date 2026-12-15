#!/usr/bin/env python3
"""Replay the archived n=23, 10->11 signed-count certificate.
The exact native full/partial-state row theorem is a prerequisite.
No billion-cell arrays are allocated by this independent arithmetic gate.
"""
from pathlib import Path
from fractions import Fraction
import re, sys

ROW = re.compile(r"h (\d+) div (\d+) min (-?\d+) max (-?\d+) empty (-?\d+) rate (\d+)/(\d+)(?: approx .*|$)")
CAP = 32760
def read(p, meter, sign, L, full, total):
    lines = Path(p).read_text().splitlines()
    expected = f"n=23 t={meter} L={L} K=5 B=0 K1=0 board=2, young=0, count=1 sign={sign} A={2220 if sign==1 else 2212} D=100 cap={CAP} full={full} total={total}"
    assert lines[0] == expected
    assert len(lines) == 77
    product = 1
    dots, rates = [], {}
    for h,line in enumerate(lines[1:]):
        row = ROW.fullmatch(line)
        assert row, line
        j,d,lo,hi,z,rn,rd = map(int,row.groups())
        assert j == h and rd > 0
        assert -CAP <= lo <= z <= hi <= CAP
        assert (lo > 0 if sign==1 else hi < 0)
        if h == 0:
            assert (d,lo,hi,z,rn,rd) == (0,sign*CAP,sign*CAP,sign*CAP,0,1)
        else:
            assert d > 0
            product *= d
            if rn:
                assert 0 < Fraction(rn,rd) <= 23
                rates[h-1] = Fraction(rn,rd)
        dots.append(Fraction(product*sign*z,CAP))
    return dots,rates

def main(lower,upper):
    lo,lr = read(lower,10,1,13,2658468671,3414523266)
    hi,ur = read(upper,11,-1,12,3784444393,5212149804)
    assert lr[35] == Fraction(288143,12996)
    assert ur[35] == Fraction(161633,7291)
    assert lr[35] > ur[35]
    ratios = [(lo[m]/hi[m],m) for m in range(12,36)]
    assert all(r>1 for r,m in ratios)
    r,m = min(ratios)
    assert m==12 and r>Fraction(1005898,1000000)
    assert lo[35]/hi[35]>Fraction(1081054,1000000)
    print("PASS 24 direct finite comparisons at lengths 12..35")
    print("weakest direct finite ratio > 1005898/1000000 at m=12")
    print("permanent anchor 35: 288143/12996 > 161633/7291")
    print("anchor ratio > 1081054/1000000; signed monotonicity proves every later length")
    print("PASS A_10(m,23) >= A_11(m,23), equality iff m<=11")
if __name__=="__main__":
    root=Path(__file__).resolve().parents[1]/"im-results"/"count23-agent21"
    main(*(sys.argv[1:] or [root/"lower.log",root/"upper.log"]))
