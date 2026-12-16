#!/usr/bin/env python3
"""Exact finite-window verifier for the n=20 meter-10/11 count-potential runs."""
import argparse
import re
from fractions import Fraction
from functools import lru_cache

CAP = 65520

@lru_cache(None)
def state_count(t, caps):
    if t == 0:
        return 1
    return sum(state_count(t - 1, caps[:i] + (v - 1,) + caps[i + 1:])
               for i, v in enumerate(caps) if v)

def read_run(path, meter, caps, sign, lam, first_cert):
    text = open(path, encoding="utf-8").read()
    meta = re.search(r"n=(\\d+) t=(\\d+) groups=(\\d+) state=(\\d+) tails=(\\d+) cap=(\\d+)", text)
    assert meta, f"{path}: missing state metadata"
    n, t, groups, states, tails, cap = map(int, meta.groups())
    assert n == sum(caps) == 20 and t == meter and groups == len(caps)
    assert states == state_count(meter, tuple(caps)), (states, state_count(meter, tuple(caps)))
    assert cap == CAP
    rows = []
    for line in text.splitlines():
        if line.startswith("h="):
            row = {k: int(v) for k, v in re.findall(r"(\\w+)=(-?\\d+)", line)}
            rows.append(row)
    assert rows and rows[0]["h"] == 0
    assert rows[0]["min"] == rows[0]["max"] == rows[0]["empty"] == CAP
    assert rows[0]["divisor"] == 1
    assert all(r["min"] > 0 and r["max"] > 0 and r["empty"] > 0 for r in rows)
    certs = [r for r in rows if r.get("cert") == 1]
    assert len(certs) == 1, f"{path}: expected exactly one terminal invariant certificate"
    cert = certs[0]
    anchor = cert["h"] - 1
    assert anchor >= first_cert
    rate = cert["divisor"] * Fraction(cert["ratio_num"], cert["ratio_den"])
    assert (rate >= lam) if sign > 0 else (rate <= lam), (rate, lam, sign)
    by_h = {r["h"]: r for r in rows}
    assert set(by_h) == set(range(rows[-1]["h"] + 1))
    product = 1
    bounds = {}
    for h in range(anchor + 1):
        if h:
            product *= by_h[h]["divisor"]
        bounds[h] = Fraction(product * by_h[h]["empty"], CAP)
    print(f"meter={meter} states={states} anchor={anchor} certified_rate={rate} lambda={lam}")
    return anchor, bounds

def main():
    p = argparse.ArgumentParser()
    p.add_argument("lower_log")
    p.add_argument("upper_log")
    p.add_argument("--lambda-ratio", required=True, help="exact numerator/denominator")
    p.add_argument("--first-cert", type=int, default=23)
    a = p.parse_args()
    num, den = map(int, a.lambda_ratio.split("/"))
    lam = Fraction(num, den)
    assert lam > 0
    lower_caps = (1, 1, 1, 1, 1, 1, 1, 2, 11)
    upper_caps = (1, 1, 1, 1, 1, 1, 2, 12)
    hl, lb = read_run(a.lower_log, 10, lower_caps, +1, lam, a.first_cert)
    hu, ub = read_run(a.upper_log, 11, upper_caps, -1, lam, a.first_cert)
    M = max(hl, hu)
    def bound(anchor, table, m):
        if m <= anchor:
            return table[m]
        return table[anchor] * lam ** (m - anchor)
    ratios = [(bound(hl, lb, m) / bound(hu, ub, m), m)
              for m in range(24, M + 1)]
    assert all(r > 1 for r, _ in ratios), [(m, r) for r, m in ratios if r <= 1][:10]
    if ratios:
        worst, at = min(ratios)
        finite = f"finite window 24..{M}; minimum lower/upper ratio {worst} at m={at} (about {float(worst):.12f})"
    else:
        finite = "no extra finite window needed beyond the A34 prefix at m=23"
    print(f"PASS: n=20, A_10(m) > A_11(m) for every m>=24 from the exact envelopes; "
          f"A34 covers m<=23. Anchors {hl}/{hu}; {finite}.")

if __name__ == "__main__":
    main()
