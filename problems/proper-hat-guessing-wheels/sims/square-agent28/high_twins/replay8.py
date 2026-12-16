#!/usr/bin/env python3
"""Replay the complete eight-twin exclusion. Requires CaDiCaL and Lean on PATH.
Run from this directory: python replay8.py [output-directory].
The parent directory contains the existing CheckLRAT.lean.
"""
from pathlib import Path
from subprocess import run
from collections import Counter
import hashlib, re, sys
from shapes import shapes
from twohole import check
from high_twin_sat import gen
from exact_twins import gen_exact
from component_cegar import gen as gen_cut

BASE={9,11,12,15,20,25,27,31,32,33,36,40,43,44,45,50,51,52,54,56,60,62,63,64,65,66,67,69,70,72,74,75,76,77,78,79,81,82,84,87,89,90,91,93,99,100,101,102,103,105,106,107,108,110,112,113,116,117,118,120,121,122,123,124,127,131,132,133,134}
EXACT={4,21,37,61,71,73,88,96,126,130}
CUTS={
 3:[126254,128709,127955,46065,89324,127705,19646,10878,40461,89518,47955,128977,77630,23727,10871,68911,39479],
 19:[110366,130093,127939,20979,79593,68570,52668,44668,44653,52661,72659,79843,60446,22935,12878,70599,35895],
 97:[84798,85309,25275,40023,46799,49095,118712,129396,38627,85365,82810,13035,92600,71860,104135,82424,63171],
 114:[53226,102265,48120,130071,105390,95447,29351,93557,95895,91479,37803,28831,3452,35820,35817,91167,33722],
 129:[59342,116661,71803,7541,47982,118430,95901,129379,83611,15731,47979,18108,50908,83665,14819,70835,41446],
}
out=Path(sys.argv[1] if len(sys.argv)>1 else "/tmp/q25-eight-twins")
out.mkdir(parents=True,exist_ok=True)
ss=shapes(8)
assert len(ss)==135
status=[check(8,i,s)[0] for i,s in enumerate(ss)]
assert Counter(status)=={"empty-domain":44,"two-hole":7,"survive":84}
assert BASE|EXACT|set(CUTS)=={i for i,st in enumerate(status)if st=="survive"}
assert len(BASE)==69 and len(EXACT)==10 and len(CUTS)==5
for A in CUTS.values():
 assert len(A)==17
 assert all(0<=a<2**17 and not(a>>i&1) for i,a in enumerate(A))
 assert all(bool(A[i]>>j&1)==bool(A[j]>>i&1) for i in range(17)for j in range(17))
steps=0;count=0
for i,st in enumerate(status):
 if st!="survive":continue
 if i in BASE:s=gen(8,i,True,True,True)[0]
 elif i in EXACT:s=gen_exact(8,i,True)[0]
 else:s=gen_cut(8,i,[CUTS[i]],True)[0]
 cnf=out/(str(i)+".cnf");lrat=out/(str(i)+".lrat")
 s.dump(cnf)
 with (out/(str(i)+".solver.log")).open("w")as log:
  p=run(["cadical","--lrat","--no-binary",str(cnf),str(lrat)],stdout=log)
 assert p.returncode==20,(i,p.returncode)
 p=run(["lean","--run",str(Path(__file__).resolve().parent.parent/"CheckLRAT.lean"),str(cnf),str(lrat)],capture_output=True,text=True)
 assert p.returncode==0,(i,p.stdout,p.stderr)
 m=re.search(r"LRAT ACCEPT: (\d+) clauses, (\d+) steps",p.stdout)
 assert m,(i,p.stdout)
 n=int(m[2]);steps+=n;count+=1
 print(i,m[1],n,hashlib.sha256(cnf.read_bytes()).hexdigest(),hashlib.sha256(lrat.read_bytes()).hexdigest(),flush=True)
 lrat.unlink()
assert count==84
print("complete:",count,"accepted proofs;",steps,"LRAT steps")
