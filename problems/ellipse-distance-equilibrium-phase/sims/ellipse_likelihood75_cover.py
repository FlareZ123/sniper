#!/usr/bin/env python3
"""Adaptive deterministic dyadic cover for ellipse_likelihood75_centered.cpp.

Usage: python3 ellipse_likelihood75_cover.py 1/16 1/8 3 out ./lr75
Each result JSON includes exact integer endpoints, command and exit status.
Only zero-exit leaves count; verify union by integer endpoint comparisons.
"""
import concurrent.futures as cf
import subprocess as sp
from fractions import Fraction as F
import math
import sys
import json
import time
from pathlib import Path

D = 2**20
lo, hi = map(F, sys.argv[1:3])
workers = int(sys.argv[3])
out = Path(sys.argv[4])
exe = sys.argv[5] if len(sys.argv) > 5 else "./lr75"
assert 0 < lo < hi <= 1
assert lo*D == int(lo*D) and hi*D == int(hi*D)
assert 1 <= workers <= 64
lo, hi = int(lo*D), int(hi*D)
jobs = []
i = hi
while i > lo:
    j = max(lo, i-max(1, i//256))
    jobs.append((j, i))
    i = j
out.mkdir(exist_ok=True, parents=True)

def check(a, b, n, attempt):
    l = F(a, b)
    x = float(l)
    if F.from_float(x) > l:
        x = math.nextafter(x, -math.inf)
    assert F.from_float(x)*b <= a
    # b/D is exactly binary64; hex arguments remove decimal parse ambiguity.
    cmd = [exe, float(b/D).hex(), str(n), x.hex(), "1", "4", "2"]
    start = time.time()
    p = sp.run(cmd, stdout=sp.PIPE, stderr=sp.STDOUT, text=True, timeout=300)
    d = dict(a=a, b=b, D=D, n=n, lambda_lo=x, returncode=p.returncode,
             elapsed=time.time()-start, cmd=cmd, output=p.stdout)
    (out/f"{a}-{b}-{n}-{attempt}.json").write_text(json.dumps(d)+"\n")
    return d

def solve(a, b, depth=0):
    d = check(a, b, 256, depth)
    if d["returncode"] == 0:
        return [d]
    if b-a > 1 and depth < 2:
        m = (a+b)//2
        return solve(a, m, depth+1) + solve(m, b, depth+1)
    return [check(a, b, 512, depth)]

print(f"cover {lo}/{D} to {hi}/{D}: {len(jobs)} initial slabs; workers={workers}",
      flush=True)
accepted = []
with cf.ThreadPoolExecutor(max_workers=workers) as pool:
    fut = {pool.submit(solve, *ab): ab for ab in jobs}
    for i, f in enumerate(cf.as_completed(fut), 1):
        try:
            ds = f.result()
            accepted.extend(d for d in ds if d["returncode"] == 0)
            p = sum(d["returncode"] == 0 for d in ds)
            elapsed = sum(d["elapsed"] for d in ds)
            print(f"{i}/{len(jobs)} {fut[f]} accepted {p}/{len(ds)} {elapsed:.2f}s",
                  flush=True)
        except Exception as e:
            print(f"ERROR {fut[f]} {e!r}", flush=True)

right = lo
for d in sorted(accepted, key=lambda x: (x["a"], x["b"])):
    if d["a"] > right:
        break
    right = max(right, d["b"])
print(f"CONTIGUOUS_FROM_LO {lo}/{D} to {right}/{D}; requested {hi}/{D}",
      flush=True)
sys.exit(0 if right == hi else 1)
