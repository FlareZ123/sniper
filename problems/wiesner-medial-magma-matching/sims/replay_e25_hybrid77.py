#!/usr/bin/env python3
"""Replay the literal hard cases and the remaining E25 population duals.
Use an empty working directory; pass absolute sims path. No missing case is accepted
unless it belongs to the independently exhausted five-profile set.
"""
import argparse, pathlib, subprocess, sys, re, json, os
from itertools import combinations_with_replacement
ap=argparse.ArgumentParser()
ap.add_argument("sims",type=pathlib.Path)
ap.add_argument("--workers",type=int,default=3)
ap.add_argument("--direct-only",action="store_true")
a=ap.parse_args(); sims=a.sims.resolve()
hard={613:(7,1,4,4,4,5),618:(6,1,4,4,5,5),805:(7,2,4,4,4,4),806:(6,2,4,4,4,5),811:(5,2,4,4,5,5)}
expected={613:1681,618:13515,805:3298,806:55323,811:103088}
C=lambda n:n*(n-1)//2
ps=[]
for non in combinations_with_replacement(range(10),5):
 e=(25-sum(non),*non)
 if 0<=e[0]<=9 and sum(C(13-x)+max(0,x-5) for x in e)<=(347 if e[0]>=6 else 350):ps.append(e)
assert len(ps)==938 and all(ps[i]==e for i,e in hard.items())
subprocess.run(["g++","-O3","-std=c++17",str(sims/"e25_residual_census77.cpp"),"-o","census77"],check=True)
subprocess.run(["g++","-O3","-march=native","-std=c++17",str(sims/"e25_residual_pack77.cpp"),"-o","pack77"],check=True)
for i,e in hard.items():
 arr=pathlib.Path(str(i)+".arr")
 with arr.open("w") as out:
  c=subprocess.run(["./census77",*map(str,e)],stdout=out,stderr=subprocess.PIPE,text=True,check=True)
 print(i,c.stderr.strip(),flush=True)
 assert int(re.search(r"CAN (\d+)",c.stderr)[1])==expected[i]
 with arr.open() as f:assert sum(1 for line in f)==expected[i]
 p=subprocess.run(["./pack77",str(5 if e[0]>=6 else 7),str(arr),"1000000"],stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True,check=True)
 print(i,p.stderr.splitlines()[-1],flush=True)
 m=re.search(r"TOTAL (\d+) ex (\d+) remain (\d+) root (\d+) hits (\d+) nodes (\d+) limits (\d+)",p.stderr)
 assert m and list(map(int,(m[1],m[2],m[3],m[7])))==[expected[i],expected[i],0,0] and not p.stdout.strip()
 print("DIRECT PASS",i,flush=True)
print("DIRECT TOTAL",sum(expected.values()),flush=True)
if a.direct_only:sys.exit(0)
# Reuse the frozen population driver, but skip the five already closed profiles.
# Its stage() writes one disjoint ledger per model and independently verifies them.
src=(sims/"replay_orbit77.py").read_text()
needle="seen=set();ledgers={}"
assert src.count(needle)==1
# Initial seen is used solely to omit the hard indices; exact direct checks above are mandatory.
src=src.replace(needle,"seen={613,618,805,806,811};ledgers={}")
tmp=pathlib.Path("population_replay77.py");tmp.write_text(src)
r=subprocess.run([sys.executable,str(tmp),str(sims),"25","--workers",str(a.workers)],check=False)
assert r.returncode==0
# Explicitly check that actual replay ledger index sets partition the complementary universe.
files=list(pathlib.Path(".").glob("25_*.certified.jsonl"));seen=set()
for f in files:
 for line in f.read_text().splitlines():
  if not line.strip():continue
  x=json.loads(line);i=x["index"]
  assert x["certificate"] and i not in hard and i not in seen and tuple(x["e"])==ps[i]
  seen.add(i)
assert seen==set(range(938))-set(hard)
print("HYBRID FINAL",len(seen),"dual profiles +",len(hard),"direct profiles = 938/938",flush=True)
