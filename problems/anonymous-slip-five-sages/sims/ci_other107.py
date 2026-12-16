#!/usr/bin/env python3
"""Deterministic disjoint shard runner, emits checked receipts only on proof success."""
import argparse,hashlib,json,math,os,re,subprocess,sys
from pathlib import Path
import numpy as np
from other_masks107 import census
from countcut107 import validate

def sha(path):
 h=hashlib.sha256()
 with open(path,'rb') as f:
  for b in iter(lambda:f.read(2**20),b''):h.update(b)
 return h.hexdigest()

def jobs_for(D,cap):
 O=D['orbits'];jobs=[]
 for o in sorted(set(map(int,O))):
  count=int((O==o).sum());k=max(1,(count+cap-1)//cap)
  for i in range(k):jobs.append((o,i,k))
 return jobs

def run():
 p=argparse.ArgumentParser();p.add_argument('mask',type=int);p.add_argument('shard',type=int);p.add_argument('shards',type=int);p.add_argument('out');p.add_argument('--cap',type=int,default=1200);p.add_argument('--limit',type=int,default=120);p.add_argument('--checker',required=True);p.add_argument('--solver',default='cadical');p.add_argument('--mode',choices=['match','hist'],default='match');p.add_argument('--manifest-only',action='store_true');p.add_argument('--keep-proofs',action='store_true');a=p.parse_args();assert 0<=a.shard<a.shards and a.cap>0 and a.limit>0
 out=Path(a.out);out.mkdir(parents=True,exist_ok=True);summary=census(a.mask,out);D=np.load(out/'partition.npz');O=D['orbits'];ids=D['ids'];jobs=jobs_for(D,a.cap);selected=jobs[a.shard::a.shards];print('PARTITION107',json.dumps({k:v for k,v in summary.items() if k!='cases'},sort_keys=True),flush=True)
 manifest=[]
 for o,i,k in selected:
  sel=ids[O==o][i::k];digest=hashlib.sha256(''.join(f'{j}\n' for j in sel).encode()).hexdigest();manifest.append({'mask':a.mask,'orbit':o,'part':f'{i}/{k}','nrows':len(sel),'ids_sha256':digest})
 print('SHARD107',a.mask,a.shard,a.shards,'cases',len(selected),'rows',sum(x['nrows'] for x in manifest),flush=True)
 (out/'manifest.json').write_text(json.dumps(manifest,sort_keys=True)+'\n')
 if a.manifest_only:return
 checked=[];unknown=[]
 for r in manifest:
  orbit=r['orbit'];part=r['part'];tag=f'{orbit}-{part.replace("/","_")}';cnf=out/(tag+'.cnf');lrat=out/(tag+'.lrat');log=out/(tag+'.solver.log');clog=out/(tag+'.checker.log')
  g=subprocess.run([sys.executable,'mask_case107.py',str(out/'partition.npz'),str(orbit),str(cnf),'--mode',a.mode,'--slice',part],check=True,capture_output=True,text=True)
  assert sha(str(cnf)+'.ids')==r['ids_sha256'];r.update({'mode':a.mode,'vars':int(g.stdout.split()[-2]),'clauses':int(g.stdout.split()[-1]),'cnf_sha256':sha(cnf),'word_sha256':sha(str(cnf)+'.words')});print('START107',tag,r['nrows'],flush=True)
  with open(log,'w') as f:s=subprocess.run([a.solver,'--lrat','--binary','-t',str(a.limit),str(cnf),str(lrat)],stdout=f,stderr=subprocess.STDOUT)
  r['status']=s.returncode
  if s.returncode==20:
   r['lrat_sha256']=sha(lrat)
   with open(clog,'w') as f:c=subprocess.run([a.checker,str(cnf),str(lrat)],stdout=f,stderr=subprocess.STDOUT)
   text=clog.read_text()
   if c.returncode==0 and 'PASS:' in text:
    r['actions']=int(re.search(r'actions=(\d+)',text).group(1));checked.append(r);print('CERT107',json.dumps(r,sort_keys=True),flush=True)
   else:unknown.append(r);print('CHECKFAIL107',json.dumps(r,sort_keys=True),flush=True)
  elif s.returncode==10:
   x={int(i) for line in log.read_text().splitlines() if line.startswith('v ') for i in line.split()[1:]};w=''.join(str(next(c for c in range(3) if 3*v+c+1 in x)) for v in range(100));validate(a.mask,w);r['witness']=w;unknown.append(r);print('WITNESS107',json.dumps(r,sort_keys=True),flush=True)
  else:unknown.append(r);print('UNKNOWN107',json.dumps(r,sort_keys=True),flush=True)
  if not a.keep_proofs:
   if lrat.exists():lrat.unlink()
   cnf.unlink();Path(str(cnf)+'.ids').unlink();Path(str(cnf)+'.words').unlink()
  (out/'receipts.json').write_text(json.dumps(checked,sort_keys=True)+'\n');(out/'unknown.json').write_text(json.dumps(unknown,sort_keys=True)+'\n')
 print('END107',a.mask,a.shard,len(checked),sum(r['nrows'] for r in checked),'unknown',len(unknown),flush=True)
 for r in checked:print('FINAL107',json.dumps(r,sort_keys=True),flush=True)
 for r in unknown:print('REMAIN107',json.dumps(r,sort_keys=True),flush=True)
if __name__=='__main__':run()
