#!/usr/bin/env python3
"""Generate and independently RUP-check one entire numerical frontier.
Usage: python certify.py STAGE MINM MAXM [MASK_FILE]
Set CADICAL, WORKERS, LIMIT in the environment. Non-verified solver answers
are never counted as exclusions. Output TSV: mask/status/n/c/hash/hash/check/time.
"""
import os,sys,subprocess,tempfile,time,hashlib
from multiprocessing import Pool
from cnf import make
from pathlib import Path
BASE=Path(__file__).parent
CADICAL=os.environ.get('CADICAL','cadical');CHECK=str(BASE/'check_rup')
LIMIT=int(os.environ.get('LIMIT','120'));STAGE,MINM,MAXM=map(int,sys.argv[1:4])
def sha(p):
 h=hashlib.sha256()
 with open(p,'rb') as f:
  for z in iter(lambda:f.read(1<<20),b''):h.update(z)
 return h.hexdigest()
def task(mask):
 start=time.monotonic();c=make(mask,MAXM,'twins',True,MINM,STAGE)
 if c is None:return (mask,'trivial',0,0,'-','-','-',round(time.monotonic()-start,3))
 with tempfile.TemporaryDirectory(prefix=f'flat10-{mask}-') as d:
  p=d+'/in.cnf';proof=d+'/out.lrat';log=d+'/out.log';c.write(p)
  with open(log,'w') as f:r=subprocess.run([CADICAL,'--lrat','--no-binary','-t',str(LIMIT),p,proof],stdout=f,stderr=subprocess.STDOUT)
  if r.returncode==10:
   (BASE/f'SAT-{MAXM}-{mask}.log').write_text(Path(log).read_text());return (mask,'SAT',c.n,len(c.clauses),sha(p),'-','-',round(time.monotonic()-start,3))
  if r.returncode!=20:return (mask,'unknown',c.n,len(c.clauses),sha(p),'-','-',round(time.monotonic()-start,3))
  v=subprocess.run([CHECK,p,proof],capture_output=True,text=True)
  return (mask,'verified' if v.returncode==0 else 'CHECK-FAIL',c.n,len(c.clauses),sha(p),sha(proof),(v.stdout if v.returncode==0 else v.stderr).strip().replace('\n',' '),round(time.monotonic()-start,3))
if __name__=='__main__':
 source=sys.argv[4] if len(sys.argv)>4 else str(BASE/'links.txt')
 masks=[int(l.split('\t')[0]) for l in open(source) if l.strip() and (len(l.split('\t'))==1 or '\tunknown\t' in l or '\tCHECK-FAIL\t' in l)]
 with Pool(int(os.environ.get('WORKERS','4'))) as p:
  for r in p.imap_unordered(task,masks):print(*r,sep='\t',flush=True)
