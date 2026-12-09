#!/usr/bin/env python3
"""Replay A44's finite scalar certificate and close its 1/16 exceptions.
Requires a C++17 compiler and the adjacent residual-prime-scalar44.cpp.
"""
from pathlib import Path
import subprocess
import tempfile
from fractions import Fraction

source = Path(__file__).with_name("residual-prime-scalar44.cpp")
with tempfile.TemporaryDirectory() as td:
    exe = str(Path(td) / "scalar")
    subprocess.run(["g++", "-O3", "-std=c++17", str(source), "-o", exe], check=True)
    out = subprocess.check_output([exe, "1999", "16"], text=True)
rows = [tuple(map(int, x.split()[1:])) for x in out.splitlines() if x.startswith("ROW ")]
assert len(rows) == len(set(rows)) == 754
assert min(r[0] for r in rows) == 137 and max(r[0] for r in rows) == 911
assert out.splitlines()[-1] == "total=439001818 survivors=754 last=911"
for q, b, c, s, t0, ell in rows:
    h0 = s - b - c - t0
    assert h0 >= 0
    assert t0 > 2*h0 and t0 + 3*h0 <= q
    assert b > max(2, 4*h0), (q, b, c, s, t0, ell)
print(out.splitlines()[-1])
print("terminal contradiction:", len(rows), "of", len(rows), "; remaining 0")
print("max h0/b =", max(Fraction(s-b-c-t0,b) for q,b,c,s,t0,ell in rows))
