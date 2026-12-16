#!/usr/bin/env python3
"""Independent literal-PLRS finite diagnostic and optional exact Lean replay.
The analytic classification in analytic-bounded-sum-agent104.md does NOT
depend on these finite tests. Run with --lean for strict exact-source replay.
"""
from collections import Counter
import argparse
import hashlib
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile


def direct_prefix(m, cap, ell=None):
    c, h, b = [0, 1], [1, 2], [0, 0]
    def rec(j, Q, T, charge):
        if j > m:
            yield tuple(c), tuple(h), tuple(b), Q
            return
        base = 1 + sum(c[i] * h[j-i] for i in range(1, j))
        A = T - base
        lo, hi = max(0, A-cap(j)), min(A, m+1-Q)
        if ell is not None:
            if j < ell:
                hi = min(hi, 0)
            elif j == ell:
                lo = max(lo, 1)
        for cj in range(lo, hi+1):
            hj = base + cj
            bj = T - hj
            if 2*j < m:
                charge1 = charge
            elif 2*j == m:
                charge1 = charge + cj*bj
            else:
                charge1 = charge + cj*b[m-j] + c[m-j]*bj
            if charge1 > 1:
                continue
            c.append(cj); h.append(hj); b.append(bj)
            yield from rec(j+1, Q+cj, T+hj, charge1)
            c.pop(); h.pop(); b.pop()
    yield from rec(2, 1, 4, 0)


def direct_tail(m, c, h, N):
    h = list(h)
    T, L, x = 1+sum(h), m+1, []
    for n in range(L, 2*m+2):
        hj = sum(c[i]*h[n-i] for i in range(1, m+1)) + N*h[n-L]
        x.append(T-hj)
        h.append(hj)
        T += hj
    return x


def classified(m, b):
    nz = [(j, x) for j, x in enumerate(b) if x]
    if not nz:
        return True
    k = nz[0][0]
    return (nz == [(k, 1)] and k < m <= 2*k or
            len(nz) == 2 and nz[0][1] == 1 and (
                nz[1][1] == 1 and (m == 2*k or m == 3*k and nz[1][0] == 2*k+1)
                or nz[1] == (k+1, 2) and m == 2*k+1))


def diagnostics(max_m):
    totals = Counter()
    for m in range(2, 15):
        row = Counter()
        for ell in range(2, min(m, 4)+1):
            for c, h, b, Q in direct_prefix(m, lambda j: min(ell, m-j), ell):
                assert b[m] == 0 and Q in [m, m+1]
                row["prefix"] += 1
                Nmax = 1 + sum(h) - sum(c[i]*h[m+1-i] for i in range(1,m+1))
                for N in range(1, Nmax+1):
                    row["terminal"] += 1
                    x = direct_tail(m, c, h, N)
                    if min(x[:-1]) >= 0:
                        row["passed"] += 1
                        assert x[-1] >= 0, (m,c,N,x)
        totals += row
        print("literal",m,dict(row))
    assert totals == Counter(prefix=90,terminal=278,passed=193), totals
    print("literal finite replay PASS",dict(totals))
    counts = []
    for m in range(2, max_m+1):
        n = 0
        for c,h,b,Q in direct_prefix(m, lambda j: 0 if j == m else 2):
            n += 1
            assert classified(m,b), (m,c,b)
        counts.append(n)
    print("small-gap profile diagnostic PASS",max_m,sum(counts),counts)


PINS = [
    ("PLRSSignedSource120", "55a63d5cbcc0a41f87b22c28ec169e624679a92f", 3),
    ("PLRSSignedBound120", "88617fbb20a5ae697d89a083bb279dfd65bb07b2", 11),
    ("PLRSSignedFinite120", "48cb91c3729855079d5d6d6a01a887c3f7dc601e", 6),
    ("PLRSSignedBridge120", "b81c40a6bc604b25a7a41963d1aaca9d242852e5", 9),
]
ALLOWED = {"propext", "Quot.sound", "Classical.choice"}


def lean_replay():
    src = Path(__file__).resolve().parent
    lean = shutil.which("lean")
    if lean is None:
        raise RuntimeError("Lean 4.36.0-rc2 required")
    version = subprocess.check_output([lean, "--version"], text=True).strip()
    print(version)
    assert "4.36.0-rc2" in version and "b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a" in version
    with tempfile.TemporaryDirectory(prefix="signed104-") as tmp:
        tmp = Path(tmp)
        for module, expected, _ in PINS:
            filename = module + ".lean"
            data = (src/filename).read_bytes()
            blob = hashlib.sha1(("blob %d\0" % len(data)).encode()+data).hexdigest()
            assert blob == expected, (filename,blob,expected)
            (tmp/filename).write_bytes(data)
        env = dict(os.environ, LEAN_PATH=str(tmp))
        total = 0
        for module, _, expected_count in PINS:
            p = subprocess.run([lean,"-j1","--error=hasSorry","-o",module+".olean",module+".lean"],
                               cwd=tmp,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,
                               text=True,timeout=180)
            print(p.stdout, end="")
            assert p.returncode == 0, (module,p.returncode)
            reports = [l for l in p.stdout.splitlines()
                       if "depends on axioms:" in l or "does not depend on any axioms" in l]
            assert len(reports)==expected_count, (module,len(reports),expected_count)
            for report in reports:
                if "depends on axioms:" in report:
                    found = re.search(r"depends on axioms: \[(.*?)\]",report)
                    assert found, report
                    deps = {a.strip() for a in found.group(1).split(",")}
                    assert deps <= ALLOWED, (report,deps-ALLOWED)
            total += len(reports)
            print("strict pinned module PASS",module,len(reports))
        assert total == 29
        print("STRICT EXACT LEAN REPLAY PASS 29 named axiom reports, standard-only")


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--max-m",type=int,default=19)
    ap.add_argument("--lean",action="store_true")
    args = ap.parse_args()
    diagnostics(args.max_m)
    if args.lean:
        lean_replay()
