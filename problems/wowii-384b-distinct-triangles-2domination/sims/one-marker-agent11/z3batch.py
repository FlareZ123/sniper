#!/usr/bin/env python3
import concurrent.futures, subprocess, sys, os, time, hashlib
from pathlib import Path
from anchor_model import Model,records
HERE=Path(__file__).resolve().parent

def run(j):
 i,an,seconds,near,depth,exact,glob,work=j;d=work/f'{i}-{an}';d.mkdir(parents=True,exist_ok=True)
 cnf=d/'in.cnf';p=d/'out.drat';rpf=d/'repaired.rup'
 M=Model(records()[i],an,near,depth,glob,exact);M.F.dimacs(cnf);nv=M.F.n;nc=len(M.F.cs)+nv-1;del M;Model.outside_count.cache_clear();start=time.monotonic()
 try:
  env=dict(os.environ,NOMIN='1');env.pop('SEED',None)
  r=subprocess.run([sys.executable,str(HERE/'z3sat.py'),str(cnf),str(p),str(1000*seconds)],capture_output=True,text=True,timeout=seconds+30,env=env)
  (d/'solver.txt').write_text(r.stdout+'\n'+r.stderr)
  if ' unsat ' not in r.stdout:return i,an,'OPEN',nv,nc,round(time.monotonic()-start,1),r.stdout[:150],r.stderr[:100]
  r=subprocess.run([str(HERE/'repair_rup'),str(cnf),str(p),str(rpf)],capture_output=True,text=True,timeout=seconds*3+60)
  (d/'repair.txt').write_text(r.stdout+'\n'+r.stderr)
  if r.returncode:return i,an,'UNREPAIRED',nv,nc,round(time.monotonic()-start,1),r.stdout[:150],r.stderr[-200:]
  r=subprocess.run([str(HERE/'rup'),str(cnf),str(rpf)],capture_output=True,text=True,timeout=seconds*3+60)
  if r.returncode==0 and 'PASS' in r.stdout:
   return i,an,'PASS',nv,nc,hashlib.sha256(cnf.read_bytes()).hexdigest(),hashlib.sha256(rpf.read_bytes()).hexdigest(),r.stdout.strip(),round(time.monotonic()-start,1)
  return i,an,'REJECTED',r.stdout,r.stderr
 except subprocess.TimeoutExpired:return i,an,'TIMEOUT',nv,nc
if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--pairs',required=True);ap.add_argument('--seconds',type=int,default=60);ap.add_argument('--near',type=int,default=1);ap.add_argument('--depth',type=int,default=2);ap.add_argument('--exact',action='store_true');ap.add_argument('--global-tri',action='store_true');ap.add_argument('--jobs',type=int,default=2);ap.add_argument('--work',type=Path,required=True);a=ap.parse_args()
 pairs=[tuple(map(int,x.split('-'))) for x in a.pairs.split(',')];jobs=[(i,j,a.seconds,a.near,a.depth,a.exact,a.global_tri,a.work) for i,j in pairs]
 with concurrent.futures.ProcessPoolExecutor(a.jobs) as ex:
  for f in concurrent.futures.as_completed([ex.submit(run,j) for j in jobs]):print(*f.result(),flush=True)
