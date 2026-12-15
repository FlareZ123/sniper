#!/usr/bin/env python3
"""Exact cross-board finite comparisons for A_10(m,18) vs A_11(m,18).
The logs must come from the corresponding proved directed transfers.
Optional extra logs have the folded hierarchical upper format.
"""
import re
from fractions import Fraction
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1] / "im-results/count18-agent6"
def hierarchical(path, sign):
    rows = Path(path).read_text().splitlines()
    param = dict(re.findall(r"(\w+)=(-?\d+)", rows[0]))
    assert int(param["n"]) == 18 and int(param["sign"]) == sign
    assert int(param["t"]) == (10 if sign == 1 else 11)
    cap = int(param["cap"])
    t = int(param["t"])
    h, scale, maximum = 0, 1, cap
    dots = {}
    pending = {}
    for row in rows[1:]:
        p = dict(re.findall(r"(\w+)=(-?\d+)", row))
        if row.startswith("dot "):
            m, value, sc, den = (int(p[k]) for k in ("m", "value", "scale", "denom"))
            assert t+h <= m < t+h+4 and sc == scale and den == cap
            assert value > 0 and m not in dots and m not in pending
            pending[m] = Fraction(value*sc, den)
        elif row.startswith("h="):
            hh,b,dv,mn,mx = (int(p[k]) for k in ("h","b","div","min","max"))
            assert hh == h+b and 1 <= b <= 4
            assert dv == (maximum*18**b + cap-1)//cap
            assert 0 < mn <= mx <= cap
            assert not pending or sorted(pending) == list(range(t+h,t+hh))
            dots.update(pending)
            pending.clear()
            h, scale, maximum = hh, scale*dv, mx
    # Ignore any incomplete trailing step.
    return dots

def prior(path):
    cap = 429424640
    scale = 1
    prev = -cap
    res = {}
    for row in Path(path).read_text().splitlines():
        p = re.fullmatch(r"h (\d+) div (\d+) min (-?\d+) max (-?\d+) empty (-?\d+) rate (\d+)/(\d+) approx \S+", row)
        if not p:
            assert row.startswith("#") or not row
            continue
        h,dv,mn,mx,empty,_,_ = map(int,p.groups())
        assert h == len(res)
        assert -cap <= mn <= empty <= mx < 0
        if h == 0:
            assert dv == 0 and mn == mx == empty == -cap
        else:
            assert dv == (18*(-prev)+cap-1)//cap
            scale *= dv
        res[h] = Fraction(-empty*scale,cap)
        prev = mn
    return res

def main():
    lower = hierarchical(ROOT / "lower-packed-partial.log",1)
    uppers = [prior(ROOT / "a25-wide-upper-raw.log"),prior(ROOT / "a25-phase-upper-raw.log")]
    uppers += [hierarchical(p,-1) for p in sys.argv[1:]]
    yes,no = [],[]
    for m in sorted(lower):
        if m < 24:
            continue
        candidates = [u[m] for u in uppers if m in u]
        if not candidates:
            continue
        ratio = lower[m]/min(candidates)
        good = ratio > 1
        (yes if good else no).append(m)
        print(m, ratio, "strict" if good else "unresolved", float(ratio))
    assert set(range(24,30)) | {31,32,34,35} <= set(yes)
    print("STRICT",yes)
    print("UNRESOLVED",no)

if __name__ == "__main__":
    main()
