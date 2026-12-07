#!/usr/bin/env python3
"""Replay exact20; needs g++ with AVX2 and sufficient RAM (~215 MB per process)."""
from itertools import combinations
from pathlib import Path
import subprocess, tempfile
f=[14,15,0,12,11,8,7,19,4,5,16,9,13,18,17,2,1,6,10,3]
assert sorted(f)==list(range(20))
triples=[(a,b,c) for a,b,c in combinations(range(20),3)
         if ((b-a)*(f[c]-f[a])-(c-a)*(f[b]-f[a]))%20==0]
assert len(triples)==12
counts=[85545960,172352550,53305883,25151239,9133905,2231819,1,715361,135061,265396,49865,103017,11046,19933,15035,7600,1,9404]
with tempfile.TemporaryDirectory() as d:
    exe=Path(d)/"exact20"
    subprocess.run(["g++","-O3","-mavx2","-std=c++17",str(Path(__file__).with_name("cyclic_exact20_agent52.cpp")),"-o",str(exe)],check=True)
    for r,n in enumerate(counts,2):
        p=subprocess.run([str(exe),"11",str(r)],capture_output=True,text=True,check=True)
        assert p.stdout.startswith(f"UNSAT cap=11 roots={r},-1,-1 nodes={n} "),p.stdout
        assert p.stderr=="F10 1\nmasks 42\n",p.stderr
        print(p.stdout.strip(),flush=True)
print("PASS: 18 UNSAT branches,",sum(counts),"nodes; witness",triples)
