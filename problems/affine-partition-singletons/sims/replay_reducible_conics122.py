#!/usr/bin/env python3
"""Replay the reducible-conic exclusion, with exact finite search and explicit cutoff checks.
Run: python3 replay_reducible_conics122.py
All scratch files are confined to a temporary directory.
"""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
from collections import Counter

SRC = Path(__file__).resolve().parent
def run(args, data=None, cwd=None):
    p = subprocess.run([str(x) for x in args], input=data, text=True,
                       stdout=subprocess.PIPE, stderr=subprocess.PIPE, cwd=cwd,
                       check=True)
    print(" ".join(map(str, args)), flush=True)
    print(p.stderr, end="", flush=True)
    return p.stdout, p.stderr

def counts(s):
    c = Counter(int(x.split()[0]) for x in s.splitlines())
    return c[3], c[4]

def csp(exe, lo, hi, bound, b, rows, expected, cwd, *extra):
    out, err = run([exe, lo, hi, bound, b, *extra], "\n".join(rows)+"\n", cwd)
    for k in range(3,5):
        row = next(x for x in err.splitlines() if x.startswith(f"{k} "))
        _, n, trivial, excluded, cutoff, survivors = map(int,row.split())
        assert n == sum(int(x.split()[0]) == k and lo <= k < hi for x in rows)
        assert cutoff == 0 and n == excluded+survivors
        assert survivors == expected[k-3]
    assert counts(out) == expected
    return out.splitlines(), err

with TemporaryDirectory(prefix="conic122-") as tmp:
    cwd = Path(tmp)
    for name in ("conic_masks122","coupled_crossing122","conic_geometry122",
                 "multisecant_csp122","multisecant_csp_fast122"):
        subprocess.run(["g++","-O3","-std=c++17",str(SRC/(name+".cpp")),
                        "-o",str(cwd/name)], check=True)
    run(["python3",SRC/"conic_orbits32.py"],cwd=cwd)
    s=(cwd/"conic-orbits32.txt").read_text().splitlines()
    s=[x for x in s if int(x.split()[0]) in (3,4)]
    assert counts("\n".join(s)) == (649,6786)
    a,_=run([cwd/"conic_masks122"],"\n".join(s)+"\n",cwd)
    assert counts(a)==(114999,142513)
    run([cwd/"coupled_crossing122",9,10,6],cwd=cwd)
    a,_=run([cwd/"conic_geometry122"],a,cwd)
    assert counts(a)==(71343,34128)
    a,_=run(["python3",SRC/"conic_stabilizer122.py"],a,cwd)
    assert counts(a)==(51148,9793)
    exe=cwd/"multisecant_csp122"
    a,_=csp(exe,3,5,1000000,9,a.splitlines(),(3199,754),cwd)
    a,_=csp(exe,3,5,1000000,8,a,(81,76),cwd)
    parallel=[x for x in a if x.startswith("3 ")]
    cross=[x for x in a if x.startswith("4 ")]
    for lo,hi in ((0,10),(10,40),(40,81)):
        csp(exe,3,4,1000000,7,parallel[lo:hi],(0,0),cwd)
    exception="4 1 4 13 16 17 68 221 272 57324 1"
    assert len(cross)==76 and " ".join(cross[49].split()[:11])==exception
    assert sum(" ".join(x.split()[:11])==exception for x in cross)==1
    for lo,hi in ((0,10),(10,20),(20,30),(30,40),(40,49),
                  (50,58),(58,66),(66,76)):
        csp(exe,4,5,100000,6,cross[lo:hi],(0,0),cwd)
    fast=cwd/"multisecant_csp_fast122"
    bounds=[0,1000,2000,3000,4000,4900,5100,5480]
    for lo,hi in zip(bounds,bounds[1:]):
        _,err=csp(fast,4,5,100000,6,[cross[49]],(0,0),cwd,lo,hi)
        assert f"root line=8 size=5480 range={lo}:{hi}" in err
        assert f"completed range={lo}:{hi} tested={hi-lo} arc_pruned=0" in err
    print("PASS: all reducible-conic masks excluded, all root ranges complete, zero cutoffs")
