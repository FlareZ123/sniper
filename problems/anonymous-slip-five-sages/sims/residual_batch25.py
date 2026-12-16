#!/usr/bin/env python3
"""Check disjoint slices of the frozen inherited/translation residual."""
from residual25 import formula,ordered
from pathlib import Path
import numpy as np
import subprocess,hashlib,time,json,os,argparse
from concurrent.futures import ThreadPoolExecutor,as_completed
L=Path('/tmp/lean/lean-4.36.0-rc2-linux/bin')
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def run(D,mask,o,a,b,d,seconds):
 q,ids,nodes=formula(D,mask,o,a,b);stem=d/f'{o}-{a}-{b}';f=stem.with_suffix('.cnf');l=stem.with_suffix('.lrat');log=stem.with_suffix('.log');r=stem.with_suffix('.json')
 if r.exists():return True
 q.write(f);start=time.monotonic();print('START',o,a,b,nodes,flush=True)
 try:
  with log.open('wb') as g:ret=subprocess.run([str(L/'cadical'),'--lrat','--binary',str(f),str(l)],stdout=g,stderr=subprocess.STDOUT,timeout=seconds)
 except subprocess.TimeoutExpired:ret=None
 if ret is not None and ret.returncode==20:
  c=subprocess.run(['./check',str(f),str(l)],capture_output=True,text=True);assert c.returncode==0 and 'PASS' in c.stdout,c.stdout
  act=int(c.stdout.split('actions=')[1].splitlines()[0]);rec={'orbit':o,'a':a,'b':b,'nodes':nodes,'actions':act,'cnf_sha256':sha(f),'lrat_sha256':sha(l),'ids_sha256':hashlib.sha256(np.asarray(ids,dtype='<u4').tobytes()).hexdigest()};tmp=r.with_suffix('.tmp');tmp.write_text(json.dumps(rec)+'\n');os.replace(tmp,r);print('PASS',o,a,b,act,'seconds',round(time.monotonic()-start,1),flush=True);f.unlink();l.unlink();return True
 if ret is not None and ret.returncode==10:raise RuntimeError(('SAT',o,a,b,log))
 f.unlink(missing_ok=True);l.unlink(missing_ok=True);print('UNKNOWN',o,a,b,flush=True);return False
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--seconds',type=int,default=80);p.add_argument('--chunk',type=int,default=500);p.add_argument('--workers',type=int,default=4);p.add_argument('--dir',default='residual25-out');p.add_argument('--only',nargs='*',type=int);a=p.parse_args();D0=np.load('anchor.npz');D={k:D0[k] for k in D0.files};F=np.load('frozen25.npz');mask,C1=F['mask'],F['C1'];d=Path(a.dir);d.mkdir(exist_ok=True,parents=True)
 tasks=[]
 for n,o in sorted((int(((C1==o)&mask).sum()),int(o)) for o in np.unique(C1) if ((C1==o)&mask).any()):
  if a.only and o not in a.only:continue
  for i in range(0,n,a.chunk):tasks.append((o,i,min(n,i+a.chunk)))
 def prove(o,i,j):
  if run(D,mask,o,i,j,d,a.seconds):return
  if j-i>1:k=(i+j)//2;prove(o,i,k);prove(o,k,j)
 with ThreadPoolExecutor(a.workers) as pool:
  fs=[pool.submit(prove,*t) for t in tasks]
  for f in as_completed(fs):f.result()
