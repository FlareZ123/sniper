#!/usr/bin/env python3
"""Replay the complete nine-twin exclusion. Requires CaDiCaL and Lean on PATH.
Run from this directory: python replay9.py [output-directory].
The parent directory contains the existing CheckLRAT.lean.
"""
from pathlib import Path
from subprocess import run
from collections import Counter
import hashlib, re, sys
from shapes import shapes
from twohole import check
from high_twin_sat import gen
from hard_norm import gen_hard, orbit_cases

HARD={1:2,10:4,36:5,79:8}
out=Path(sys.argv[1] if len(sys.argv)>1 else "/tmp/q25-nine-twins")
out.mkdir(parents=True,exist_ok=True)
ss=shapes(9)
assert len(ss)==144
status=[check(9,i,s)[0] for i,s in enumerate(ss)]
assert Counter(status)=={"empty-domain":66,"two-hole":22,"survive":56}
assert all(status[i]=="survive" for i in HARD)
steps=0;count=0
for i,st in enumerate(status):
 if st!="survive":continue
 if i in HARD:
  assert len(orbit_cases(9,i)[1])==HARD[i]
  jobs=[(f"{i}-{k}",gen_hard(9,i,k)) for k in range(HARD[i])]
 else:jobs=[(str(i),gen(9,i,True,True,True)[0])]
 for name,s in jobs:
  cnf=out/(name+".cnf");lrat=out/(name+".lrat")
  s.dump(cnf)
  with (out/(name+".solver.log")).open("w") as log:
   p=run(["cadical","--lrat","--no-binary",str(cnf),str(lrat)],stdout=log)
  assert p.returncode==20,(name,p.returncode)
  p=run(["lean","--run",str(Path(__file__).resolve().parent.parent/"CheckLRAT.lean"),str(cnf),str(lrat)],capture_output=True,text=True)
  assert p.returncode==0,(name,p.stdout,p.stderr)
  m=re.search(r"LRAT ACCEPT: (\d+) clauses, (\d+) steps",p.stdout)
  assert m,(name,p.stdout)
  n=int(m[2]);steps+=n;count+=1
  print(name,m[1],n,hashlib.sha256(cnf.read_bytes()).hexdigest(),hashlib.sha256(lrat.read_bytes()).hexdigest(),flush=True)
  lrat.unlink()
assert count==71
print("complete:",count,"accepted proofs;",steps,"LRAT steps")
