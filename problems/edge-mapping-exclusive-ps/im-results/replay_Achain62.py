#!/usr/bin/env python3
import argparse,subprocess,tempfile,hashlib
from pathlib import Path
from concurrent.futures import ProcessPoolExecutor
from oddstar_Achain_agent62 import tasks,make

def run(args):
 (g,same,a,c,i,j,pat),solver,checker=args
 name=f'{g}_{int(same)}_{a}_{c}_{i}_{j}';C=make(g,same,a,c,pat)
 with tempfile.TemporaryDirectory() as d:
  f=Path(d)/'a.cnf';p=Path(d)/'a.lrat';C.write(f)
  s=subprocess.run([solver,'--lrat','--quiet',str(f),str(p)],capture_output=True,text=True)
  assert s.returncode==20,(name,s.returncode,s.stdout,s.stderr)
  ck=subprocess.run([checker,str(f),str(p)],capture_output=True,text=True)
  assert ck.returncode==0 and 'LRAT=true' in ck.stdout,(name,ck.stdout,ck.stderr)
  print(name,len(C.names),len(C.cl),hashlib.sha256(f.read_bytes()).hexdigest(),ck.stdout.strip(),flush=True)
 return name
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--solver',default='cadical');p.add_argument('--checker',required=True);p.add_argument('--workers',type=int,default=4);a=p.parse_args()
 ts=list(tasks());assert len(ts)==11
 with ProcessPoolExecutor(max_workers=a.workers) as E:r=list(E.map(run,[(t,a.solver,str(Path(a.checker).resolve())) for t in ts]))
 print('VERIFIED',len(r))
