#!/usr/bin/env python3
"""Seven-image profile replay. All positive exact certificates are rechecked
on rebuilt integer matrices. Missing profiles are explicitly retained."""
import argparse, json, os, pathlib, subprocess, sys
from itertools import combinations_with_replacement
ap=argparse.ArgumentParser()
ap.add_argument("sims",type=pathlib.Path);ap.add_argument("E",type=int)
ap.add_argument("--workers",type=int,default=2)
ap.add_argument("--cuts",default="0,4,3,5,2,6")
args=ap.parse_args();sims=args.sims.resolve();E=args.E
os.environ["OPENBLAS_NUM_THREADS"]="1";os.environ["OMP_NUM_THREADS"]="1"
def run(cmd,**kw):return subprocess.run([str(x) for x in cmd],check=True,**kw)
def py(name,*a,**kw):return run([sys.executable,sims/name,*a],**kw)
def C(n):return n*(n-1)//2
es=[]
for non in combinations_with_replacement(range(10),6):
 e=(E-sum(non),*non)
 if not 0<=e[0]<=9:continue
 if sum(C(12-x)+max(0,x-6) for x in e)>347:continue
 if E>=27 and max(e)>5 or E>=26 and max(e)>7:continue
 if E==28 and e!=(4,)*7:continue
 es.append(e)
assert E!=13 or len(es)==220
print("PROFILE UNIVERSE",len(es),flush=True)
for exe,src in (("orbits","orbits77.cpp"),("balls","balls77.cpp")):
 run(["g++","-O3","-std=c++17",sims/src,"-o",exe])
py("anticodes77.py",7)
seen=set()
for cut in args.cuts.split(","):
 cut="" if cut=="0" else cut
 todo=sorted(set(range(len(es)))-seen)
 if not todo:break
 # Regenerate all orbit coefficients and independently validate each type anticode.
 for s in range(11):run(["./orbits",7,cut,s])
 for p in ((12,14,16,18,20,22,24,26,28) if not cut else (12,16,18,24,28)):
  run(["./balls",7,cut,p])
 for full in (False,True):
  todo=sorted(set(range(len(es)))-seen)
  if not todo:break
  tag=f"{E}_{cut or 'root'}_{int(full)}"
  raw=pathlib.Path(tag+".jsonl")
  with raw.open("w") as f:py("orbit_ball_model77.py",7,E,*todo,"--cuts",cut,"--workers",args.workers,*(["--fullcap"] if full else []),stdout=f)
  rows=[json.loads(l)for l in raw.read_text().splitlines()if l.strip()]
  assert {r["index"] for r in rows}==set(todo) and len(rows)==len(todo)
  certs=[r for r in rows if r["certificate"]]
  for r in certs:
   assert tuple(r["e"])==es[r["index"]] and r["index"] not in seen
  ledger=pathlib.Path(tag+".certified.jsonl")
  ledger.write_text("".join(json.dumps(r,separators=(",",":"))+"\n" for r in certs))
  if certs:py("orbit_ball_model77.py",7,E,"--verify",ledger,"--workers",args.workers)
  seen.update(r["index"] for r in certs)
  missing=sorted(set(range(len(es)))-seen)
  pathlib.Path(f"{E}_residual.txt").write_text("\n".join(f"{i} "+" ".join(map(str,es[i])) for i in missing)+("\n" if missing else ""))
  print("STAGE",tag,"certified",len(certs),"total",len(seen),"of",len(es),"missing",missing,flush=True)
 # Matrices are cut-local and are deterministically reproducible, not proof artifacts.
 for p in pathlib.Path(".").glob("orb*.idx"):p.unlink()
 for pattern in ("orb*.ptr","orb*.rhs","orb*.val"):
  for p in pathlib.Path(".").glob(pattern):p.unlink()
print("FINAL",len(seen),"of",len(es),"missing",sorted(set(range(len(es)))-seen),flush=True)
# A partial run has useful exact ledgers but is not a full exclusion.
