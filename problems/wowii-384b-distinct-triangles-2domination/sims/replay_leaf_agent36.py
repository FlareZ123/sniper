#!/usr/bin/env python3
"""Replay listed leaf-aware exclusions; only a passing independent RUP check counts."""
import argparse,hashlib,os,re,subprocess as sp,sys,tempfile
from pathlib import Path
from math import comb
from leaf_model_agent36 import LeafModel
HERE=Path(__file__).resolve().parent
def sha(f):
 h=hashlib.sha256()
 with open(f,'rb') as s:
  for b in iter(lambda:s.read(1<<20),b''):h.update(b)
 return h.hexdigest()
def records(path):
 h=m=None
 for l in path.read_text().splitlines():
  if not l.strip() or l.startswith('#'):continue
  if re.fullmatch(r'\d+ \d+',l):h,m=map(int,l.split());continue
  for x in l.split():
   mo=re.fullmatch(r'([0-9,]+)([zc])(\d+)',x)
   assert mo and h is not None,x
   ps,mode,n=mo.groups();p=tuple(map(int,ps.split(','))) if ',' in ps else tuple(map(int,ps))
   assert len(p)==6
   yield h,m,p,mode,int(n)
def main():
 ap=argparse.ArgumentParser()
 ap.add_argument('--manifest',type=Path,default=HERE.parent/'im-results'/'leaf-matching-agent36.txt')
 ap.add_argument('--seconds',type=int,default=180)
 ap.add_argument('--h',type=int)
 ap.add_argument('--m',type=int)
 ap.add_argument('--profile')
 args=ap.parse_args()
 rows=list(records(args.manifest));assert len({r[:3] for r in rows})==len(rows)
 selected=[r for r in rows if (args.h is None or r[0]==args.h) and (args.m is None or r[1]==args.m) and (args.profile is None or r[2]==tuple(map(int,args.profile.split(','))))]
 assert selected
 with tempfile.TemporaryDirectory() as d:
  D=Path(d);rup=D/'rup';cdcl=D/'cdcl'
  sp.run(['g++','-O3','-std=c++17',str(HERE/'strict-cut-direct-agent18'/'rup.cpp'),'-o',str(rup)],check=True)
  sp.run(['g++','-O3','-std=c++17',str(HERE/'odd-matching-graph-agent3'/'cdcl_min.cpp'),'-o',str(cdcl)],check=True)
  env=dict(os.environ,NOMIN='1');env.pop('SEED',None)
  for h,m,p,solver,count in selected:
   M=LeafModel(h,m,p,None if h<=15 else 2,0,True,None)
   cnf=D/'in.cnf';proof=D/'proof.drat';M.F.dimacs(cnf)
   if (h,m,p)==(13,2,(0,0,0,1,4,0)):
    assert sha(cnf)=='d291862c13ac4ab8f0194ec4b8860accb79335dd09abc2d49a247c2598daaec1'
   del M
   accepted=False
   for mode in [solver, 'c' if solver=='z' else 'z']:
    proof.unlink(missing_ok=True)
    cmd=([sys.executable,str(HERE/'z3sat_producer_agent36.py'),str(cnf),str(proof),str(args.seconds*1000)] if mode=='z' else [str(cdcl),str(cnf),str(proof),str(args.seconds),str(2+comb(h,2)+h)])
    try:
     r=sp.run(cmd,env=env,capture_output=True,text=True,timeout=args.seconds+30)
     if not (' unsat ' in r.stdout or 'RESULT -1' in r.stdout):continue
     r=sp.run([str(rup),str(cnf),str(proof)],capture_output=True,text=True,timeout=2*args.seconds+30)
     if r.returncode==0 and 'PASS RUP' in r.stdout:
      print('PASS',h,m,p,mode,'CNF',sha(cnf),'proof',sha(proof),'original learned count',count,r.stdout.strip(),flush=True)
      accepted=True;break
    except (OSError,sp.TimeoutExpired):continue
   assert accepted,(h,m,p,'no checked refutation')
 print('PASS all requested',len(selected),'profiles')
if __name__=='__main__':main()
