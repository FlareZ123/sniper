#!/usr/bin/env python3
"""Independent exact scalar audit and complete native replay of the frozen n=19 proof.
Native replay is of the author's implementation, not a second exhaustive algorithm.
"""
import argparse
import hashlib
import itertools
import json
import math
import os
import pathlib
import re
import subprocess
from fractions import Fraction

CAP = 65520
HERE = pathlib.Path(__file__).resolve().parent
DATA = HERE.parent / "im-results/agent91-pair-logs/n19-grouped-cycle.json"
LEAN = HERE / "MeteredN19Review145.lean"
EXPECTED_DATA = "719794f2f06e0f16cb82508ac4958026b3d0542d"
EXPECTED_CPP = "dbdaa949421509b301dbe42da8d8ea9354d916f3"
EXPECTED_LEAN = "2ff2df526c3640d40f6c0b14474a4ae6f66f7023"

def gitblob(path):
    raw = path.read_bytes()
    return hashlib.sha1(("blob %d\0" % len(raw)).encode() + raw).hexdigest()

def census(cap, t):
    # Independent multinomial census, not the C[k][s] recurrence.
    counts = [0] * (t + 1)
    for occ in itertools.product(*(range(c+1) for c in cap)):
        k = sum(occ)
        if k <= t:
            counts[k] += math.factorial(k) // math.prod(math.factorial(x) for x in occ)
    return counts

def scalar(data):
    assert gitblob(DATA) == EXPECTED_DATA
    assert gitblob(HERE / "grouped_cycle_agent91.cpp") == EXPECTED_CPP
    assert gitblob(LEAN) == EXPECTED_LEAN
    assert data["street"] == 19 and data["separator"] == [3603,200]
    lam = Fraction(3603,200)
    lean = LEAN.read_text()
    bounds = {}
    for side, sign, t, h in [("lower",1,9,45),("upper",-1,10,40)]:
        d = data[side]
        assert d["meter"] == t and d["anchor"] == h
        assert sum(d["capacities"]) == 19
        assert d["capacities"] == ([1]*9+[2,8] if sign==1 else [1]*10+[9])
        cnt = census(d["capacities"],t)
        assert cnt[-1] == d["states"] and cnt[0] == 1
        print(side, "all layer counts", cnt, "total", sum(cnt), flush=True)
        for field,suffix in [("divisors","Div"),("empty","Empty"),("minimum","Min")]:
            val = d[field]
            assert len(val)==h+2
            match = re.search(r"def "+side+suffix+r" : List Nat := (\[[0-9,]+\])", lean)
            assert match and json.loads(match.group(1))==val
        assert d["divisors"][0]==1
        assert d["minimum"][0]==d["empty"][0]==CAP
        assert all(1<=x<=19 for x in d["divisors"])
        assert all(0<a<=b<=CAP for a,b in zip(d["minimum"],d["empty"]))
        rate = d["divisors"][-1]*Fraction(*d["ratio"])
        assert sign*(rate-lam)>0
        print(side, "rate",rate,"separator",lam,flush=True)
        def bound(m,d=d,h=h):
            q=min(m,h)
            return Fraction(math.prod(d["divisors"][:q+1])*d["empty"][q],CAP)*lam**(m-q)
        bounds[side]=bound
    r=[(bounds["lower"](m)/bounds["upper"](m),m) for m in range(22,46)]
    assert all(x>1 for x,m in r)
    v,m=min(r)
    print("PASS exact finite window 22..45; weakest ratio",v,"at",m,flush=True)
    print("Both envelopes multiply by 3603/200 after 45. Lean arrays exactly match archive.",flush=True)

def replay(data, side, exe):
    d=data[side]; sign=1 if side=="lower" else -1
    h=d["anchor"]
    cmd=[str(exe),str(d["meter"]),str(h+1),str(sign),"3603","200",str(h),*map(str,d["capacities"])]
    rows=[]; seen_header=False
    with subprocess.Popen(cmd,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,
                          env={**os.environ,"OMP_NUM_THREADS":os.environ.get("OMP_NUM_THREADS","4")}) as proc:
        for line in proc.stdout:
            print(line,end="",flush=True)
            if line.startswith("n="):
                header={k:int(v) for k,v in re.findall(r"(\w+)=(\d+)",line)}
                assert header["state"]==d["states"] and header["n"]==19
                assert header["t"]==d["meter"] and header["cap"]==CAP
                seen_header=True
            elif line.startswith("h="):
                row={k:int(v) for k,v in re.findall(r"(\w+)=(\d+)",line)}
                i=len(rows)
                assert i<=h+1 and row["h"]==i
                assert row["divisor"]==d["divisors"][i]
                assert row["empty"]==d["empty"][i] and row["min"]==d["minimum"][i]
                assert 0<row["min"]<=row["empty"]<=row["max"]<=CAP
                if i:
                    assert row["divisor"]==max(1,(19*rows[-1]["max"]+CAP-1)//CAP)
                assert row["cert"]==int(i==h+1)
                rows.append(row)
        assert proc.wait()==0
    assert seen_header and len(rows)==h+2
    assert Fraction(rows[-1]["ratio_num"],rows[-1]["ratio_den"])==Fraction(*d["ratio"])
    print("PASS complete native replay",side,"all",h+2,"archived rows and terminal ratio",flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--half",choices=["lower","upper"])
    p.add_argument("--exe",type=pathlib.Path)
    a=p.parse_args()
    data=json.loads(DATA.read_text())
    scalar(data)
    if a.half:
        assert a.exe
        replay(data,a.half,a.exe)
