#!/usr/bin/env python3
"""Compare any two sets of signed disk-Ferrers count traces exactly.
Raw rate in row h is a one-step witness on the vector at h-1.
This postprocessor assumes the native projected-row theorem; it does not
independently recompute the full state arrays.
"""
import argparse
from fractions import Fraction as F
from pathlib import Path
import re

ROW = re.compile(r"h (\d+) div (\d+) min (-?\d+) max (-?\d+) empty (-?\d+) rate (\d+)/(\d+)(?: approx .*|$)")
CONFIG = re.compile(r"n=(\d+) t=(\d+) .* count=1 sign=(-?\d+) .* cap=(\d+) full=(\d+) total=(\d+)$")

def read(path, n, meter, sign):
    lines = Path(path).read_text().splitlines()
    cfg = next((CONFIG.fullmatch(s) for s in lines if s.startswith("n=")), None)
    assert cfg, (path, "missing or malformed configuration")
    nn, tt, ss, cap, full, total = map(int, cfg.groups())
    assert (nn, tt, ss) == (n, meter, sign)
    assert 0 < full <= total and cap > 0
    dots, rates = [], []
    product = 1
    for line in lines:
        if not line.startswith("h "):
            continue
        row = ROW.fullmatch(line)
        assert row, line
        h, d, lo, hi, empty, rn, rd = map(int, row.groups())
        assert h == len(dots) and rd > 0
        assert -cap <= lo <= empty <= hi <= cap
        assert lo > 0 if sign > 0 else hi < 0
        if not h:
            assert (d, lo, hi, empty, rn, rd) == (0, sign*cap, sign*cap, sign*cap, 0, 1)
        else:
            assert d > 0
            product *= d
            if rn:
                rate = F(rn, rd)
                assert rate <= n, (path, h, "rate exceeds alphabet size")
                rates.append((h-1, dots[-1], rate, str(path)))
        dots.append(F(product*sign*empty, cap))
    assert dots
    return dots, rates

def compare(n, t, lower_paths, upper_paths, limit):
    lo = [read(p,n,t,1) for p in lower_paths]
    hi = [read(p,n,t+1,-1) for p in upper_paths]
    # At any fixed m, combine arbitrary finite dots and propagated rate anchors.
    # Their directions are known from the signed projected-row theorem.
    def bounds(traces,m):
        for dots,rates in traces:
            if m < len(dots):
                yield dots[m]
            for a,x,r,_ in rates:
                if a <= m:
                    yield x*r**(m-a)
    lower_rates = [r for _,rr in lo for r in rr]
    upper_rates = [r for _,rr in hi for r in rr]
    lbest = max(lower_rates,key=lambda a:a[2],default=None)
    ubest = min(upper_rates,key=lambda a:a[2],default=None)
    print("best lower witness:", (lbest[0],str(lbest[2]),lbest[3]) if lbest else None)
    print("best upper witness:", (ubest[0],str(ubest[2]),ubest[3]) if ubest else None)
    # A *specific* lower/upper pair with rate lower>=upper and strict
    # value inequality at m certifies all later lengths. We allow all
    # pairs, since an earlier anchor can beat the pair of best rates.
    eventual = None
    comparisons = []
    first = t+2  # park-then-depart: equality through t+1
    for m in range(first,limit+1):
        a,b = max(bounds(lo,m),default=None), min(bounds(hi,m),default=None)
        comparisons.append((m,a/b if a is not None and b is not None else None))
        lr = [(x*r**(m-j),j,r,p) for j,x,r,p in lower_rates if j<=m]
        ur = [(x*r**(m-j),j,r,p) for j,x,r,p in upper_rates if j<=m]
        cert = next(((aa,bb) for aa in lr for bb in ur if aa[2]>=bb[2] and aa[0]>bb[0]),None)
        if cert:
            eventual = (m,cert)
            break
    strict = [m for m,x in comparisons if x is not None and x>1]
    fail = [m for m,x in comparisons if x is None or x<=1]
    print("strict finite lengths:",strict)
    print("unseparated lengths:",fail)
    if strict:
        ratio,m = min((x,m) for m,x in comparisons if x is not None and x>1)
        print(f"weakest finite strict ratio: m={m}, >={ratio.numerator*10**6//ratio.denominator}/1000000")
    if eventual:
        m,(aa,bb) = eventual
        print(f"PERMANENT from m={m}: lower anchor {aa[1]} rate {aa[2]} ({aa[3]}); upper anchor {bb[1]} rate {bb[2]} ({bb[3]})")
        print(f"permanent initial ratio >={(aa[0]/bb[0]).numerator*10**6//(aa[0]/bb[0]).denominator}/1000000")
    if eventual and not fail:
        print(f"PASS all lengths: A_{t}(m,{n}) >= A_{t+1}(m,{n}), equality iff m<={t+1}")
        return True
    print("PARTIAL: no complete all-length certificate; no counterexample implied.")
    return False

if __name__ == "__main__":
    p=argparse.ArgumentParser()
    p.add_argument("n",type=int)
    p.add_argument("t",type=int)
    p.add_argument("--lower",nargs="+",required=True)
    p.add_argument("--upper",nargs="+",required=True)
    p.add_argument("--limit",type=int,default=300)
    a=p.parse_args()
    raise SystemExit(0 if compare(a.n,a.t,a.lower,a.upper,a.limit) else 2)
