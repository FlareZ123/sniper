#!/usr/bin/env python3
"""Regenerate the exact necessary CNFs and check fresh LRAT proofs.
The saved models only compress the witness lists; no claim that they solve
the base CNFs is required. GCC 14.2.0/libstdc++ (shuffle), Python 3,
CaDiCaL 2.1.2 and Lean 4.36.0-rc2 were used for the recorded hashes.
"""
import argparse, hashlib, subprocess, sys, tempfile, json
from pathlib import Path
ROOT=Path(__file__).resolve().parent
P=argparse.ArgumentParser();P.add_argument('--checker',required=True,type=Path);P.add_argument('--case',action='append');P.add_argument('--cxx',default='g++');args=P.parse_args();checker=args.checker.resolve()
def run(*a,stdout=None):
 return subprocess.run(a,check=True,stdout=stdout)
with tempfile.TemporaryDirectory() as work:
 W=Path(work);masks=W/'masks81'
 run(args.cxx,'-O3','-std=c++17',str(ROOT/'masks81.cpp'),'-o',str(masks))
 cases=json.loads((ROOT/'cases81.json').read_text())
 for name,case in cases.items():
  if args.case and name not in args.case:continue
  d=case['d'];shape=case['shape'];base=W/'base.cnf';final=W/'final.cnf';wit=W/'witness';proof=W/'proof.lratb'
  if shape=='high':run(sys.executable,str(ROOT/'high_gamma81.py'),str(base))
  else:
   shapes=shape.split(',');prof=W/'profiles.json'
   with prof.open('w') as f:run(sys.executable,str(ROOT/'trace_profiles81.py'),str(d),*shapes,stdout=f)
   run(sys.executable,str(ROOT/'trace_tree81.py'),str(d),str(base),*shapes,'--profiles',str(prof))
  with wit.open('w') as f:
   for model in case['models']:
    p=W/'model.txt';p.write_text(''.join(f'{e} {t}\n' for e,t in model))
    run(str(masks),str(d),str(case['batch']),str(p),stdout=f)
  run(sys.executable,str(ROOT/'rebuild_tree81.py'),str(d),str(base),str(wit),str(final))
  actual=hashlib.sha256(final.read_bytes()).hexdigest();assert actual==case['cnf_sha256'],(name,actual,case['cnf_sha256'])
  r=subprocess.run(['cadical','--lrat','--binary',str(final),str(proof)],stdout=subprocess.DEVNULL);assert r.returncode==20,(name,r.returncode)
  run('lean','--run',str(checker),str(final),str(proof));print('PASS',name,actual,flush=True)
