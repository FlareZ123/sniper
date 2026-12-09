#!/usr/bin/env python3
"""Regenerate and check the two-double-row exclusion; no supplied data files."""
import argparse
import pathlib
import subprocess
import tempfile
from collections import Counter

p = argparse.ArgumentParser()
p.add_argument("--extra", action="store_true")
args = p.parse_args()
here = pathlib.Path(__file__).resolve().parent
def run(exe, opts, data=None):
    r = subprocess.run([str(exe), *opts], input=data, text=True,
                       stdout=subprocess.PIPE, stderr=subprocess.PIPE, check=True)
    print(r.stderr.splitlines()[-1], flush=True)
    return r.stdout, r.stderr
def rows(s):
    out = {}
    for line in s.splitlines():
        p = line.split()
        assert len(p) == 6 and p[0] == "S" and p[2] == "T" and p[4] == "L"
        y = tuple(map(int, p[1].strip(",").split(",")))
        assert len(y) == 12
        out.setdefault(y, []).append(line)
    return out
def unique(rs):
    return "".join(rs[y][0]+"\n" for y in sorted(rs))
def summary(err, prefix, head, visits):
    line = err.splitlines()[-1]
    assert line.startswith(prefix + " FINAL "), line
    a, b = line.split(" visits ")
    assert list(map(int,a.split()[2:])) == head, line
    assert list(map(int,b.rstrip(",").split(","))) == visits, line
with tempfile.TemporaryDirectory() as d:
    exe = pathlib.Path(d)/"two_double29"
    subprocess.run(["g++","-O3","-std=c++17",str(here/"two_double29.cpp"),"-o",str(exe)],check=True)
    s4,e4 = run(exe, [])
    s31,e31 = run(exe, ["rank3","1"])
    s32,e32 = run(exe, ["rank3","2"])
    assert "FINAL 190966 149389 8002325 2552 6392 4900 4868 4868" in e4
    assert "R3 FINAL 1 48 29568 14823 34772075 215592 196988 191772 63326" in e31
    assert "R3 FINAL 2 48 334368 0 0 0 0 0 0" in e32 and not s32
    r4,r3=rows(s4),rows(s31)
    assert (len(r4),sum(map(len,r4.values())))==(357,781)
    assert (len(r3),sum(map(len,r3.values())))==(134,63326)
    _,err=run(exe,["relax"],unique(r4))
    summary(err,"RELAX",[357,27361,10148,20296,0],[357,8132,101720,865856,5318408,23317630,70838840,139579668,139727448,77405930,25125418,2706204,0,0])
    _,err=run(exe,["relax"],unique(r3))
    summary(err,"RELAX",[134,12176,3678,7269,0],[134,2925,39098,375757,2751970,15305897,56837613,124090013,137109321,84975858,33132043,5163254,0,0])
    if args.extra:
        _,err=run(exe,["domain"],s4)
        summary(err,"DOMAIN",[781,61433,20472,40944,0],[781,16160,192284,1593976,9667464,42221982,128054192,253977732,258401116,144730198,47302430,5186616,0,0])
        big={y:q for y,q in r3.items() if len(q)==15625}
        assert len(big)==4
        _,err=run(exe,["endpoint"],unique(big))
        summary(err,"RELAX",[4,1993,133,266,0],[4,108,1575,14914,103210,497437,1483618,2662302,2723779,1611836,559109,68438,0,0])
print("PASS: both full-span exactly-two-double strata excluded")
