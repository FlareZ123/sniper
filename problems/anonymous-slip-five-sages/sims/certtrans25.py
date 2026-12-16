#!/usr/bin/env python3
"""Certify discovered translation-core cover with inductive checked blockers."""
from pathlib import Path
import subprocess,sys,csv,hashlib,time,argparse

def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read_cores(p):
 out=[]
 for l in Path(p).read_text().splitlines():
  a=list(map(int,l.split()));assert a and a[-1]==0 and all(a[:-1]);out.append(tuple(a[:-1]))
 return out

def write_formula(lines,cores,blocked,out):
 _,_,n,m=lines[0].split();n=int(n);m=int(m);clauses=[' '.join(map(str,[-x for x in c]+[0])) for c in blocked];sel=[]
 for c in cores:
  n+=1;sel.append(n);clauses.extend(f'{-n} {x} 0' for x in c)
 assert sel;clauses.append(' '.join(map(str,sel+[0])));Path(out).write_text(f'p cnf {n} {m+len(clauses)}\n'+'\n'.join(lines[1:]+clauses)+'\n')

def main():
 p=argparse.ArgumentParser();p.add_argument('base');p.add_argument('cores');p.add_argument('out');p.add_argument('--batch',type=int,default=10);p.add_argument('--timeout',type=int,default=35);p.add_argument('--cadical',default='cadical');p.add_argument('--checker',default='./check');a=p.parse_args();d=Path(a.out);d.mkdir(exist_ok=True,parents=True);lines=Path(a.base).read_text().splitlines();cores=read_cores(a.cores);rows=[{i,j} for i in range(313,323) for j in range(323,333)];print('candidate coverage',sum(any(set(c)<=r for c in cores) for r in rows),flush=True)
 blocked=[];receipts=d/'receipts.csv'
 if receipts.exists():
  old=list(csv.DictReader(receipts.open()));n=0
  for r in old:
   assert int(r['start'])==n;n+=int(r['n']);assert n<=len(cores)
  blocked=cores[:n]
 else:receipts.write_text('start,n,actions,cnf_sha256,lrat_sha256\n')
 def prove(B):
  i=len(blocked);stem=d/f'{i}-{len(B)}';cnf=stem.with_suffix('.cnf');lrat=stem.with_suffix('.lrat');log=stem.with_suffix('.log');write_formula(lines,B,blocked,cnf)
  try:
   with log.open('wb') as f:r=subprocess.run([a.cadical,'--lrat','--binary',str(cnf),str(lrat)],stdout=f,stderr=subprocess.STDOUT,timeout=a.timeout if len(B)>1 else max(a.timeout,120))
  except subprocess.TimeoutExpired:r=None
  if r is not None and r.returncode==20:
   ret=subprocess.run([a.checker,str(cnf),str(lrat)],capture_output=True,text=True);assert ret.returncode==0 and 'PASS' in ret.stdout,ret.stdout
   act=int(ret.stdout.split('actions=')[1].splitlines()[0]);rec=f'{i},{len(B)},{act},{sha(cnf)},{sha(lrat)}\n'
   with receipts.open('a') as f:f.write(rec)
   blocked.extend(B);print('PASS',i,len(B),act,'covered',sum(any(set(c)<=r for c in blocked) for r in rows),flush=True);cnf.unlink();lrat.unlink();return
  if len(B)==1:raise RuntimeError(('singleton unresolved',i,B,r.returncode if r else None))
  cnf.unlink(missing_ok=True);lrat.unlink(missing_ok=True);print('SPLIT',i,len(B),flush=True);k=len(B)//2;prove(B[:k]);prove(B[k:])
 while len(blocked)<len(cores):i=len(blocked);prove(cores[i:i+a.batch])
 cov=sum(any(set(c)<=r for c in blocked) for r in rows);print('CERTIFIED',len(blocked),'translation pairs',cov,'/100',flush=True)
if __name__=='__main__':main()
