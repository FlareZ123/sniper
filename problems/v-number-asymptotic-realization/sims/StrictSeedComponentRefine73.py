"""Support-refinement certificate trees for residual C6 intervals.
Run from the directory containing sixrank25 and the initial root census.
Each tree records exact support partitioning; a solver status is never proof.
"""
import os
os.environ['OPENBLAS_NUM_THREADS']='1';os.environ['OMP_NUM_THREADS']='1';os.environ['MKL_NUM_THREADS']='1'
import json,time,subprocess,argparse
from pathlib import Path
from collections import defaultdict
from multiprocessing import Pool
import numpy as np
from scipy.optimize import linprog
import StrictSeedSixRank25 as base
import StrictSeedComponentRank73 as core
import StrictSeedComponentExtra73 as extra
from StrictSeedComponentRankRun73 import intervals

def get_census(S,A):
 return intervals(S,A)

def check_leaf(line,l,c):
 _,M,b,_=extra.matrix(line,l)
 if not core.check_matrix(M,b,c):raise RuntimeError(('invalid certificate',line,l))

def build_tree(line,records,counts,limit,depth=0,large=False):
 S,A,adj,caps,forb=base.parse_line(line)
 if counts['nodes']>=limit:
  records.append(['open',S,A,'node limit']);counts['open']+=1;return
 counts['nodes']+=1;counts['depth']=max(counts['depth'],depth)
 levels=(1,2,4) if not large else (1,2,4,5)
 for l in levels:
  v,M,b,names=extra.matrix(line,l);c,status=core.cert_matrix(M,b)
  if c is not None:
   records.append(['cert',S,A,l,c]);counts[f'L{l}']+=1;return
 if A==S:
  records.append(['open',S,A,'exact support']);counts['open']+=1;return
 # Choose a type with ghost incidences (positive edges but n < 1).  The
 # relaxation is only a heuristic for selecting a sound exhaustive split.
 # Use level 4 for speed even when level 5 was tried.
 if l!=4:v,M,b,names=extra.matrix(line,4)
 obj=np.array([1. if x[0]=='n' else 0. for x in v]);r=linprog(obj,A_ub=M,b_ub=b,bounds=(0,None),method='highs')
 candidates=[m for m in range(63) if A>>m&1 and not S>>m&1]
 if r.success:
  n={x[1]:r.x[i] for i,x in enumerate(v) if x[0]=='n'};inc=defaultdict(float)
  for i,x in enumerate(v):
   if x[0]=='e':
    for t in x[1:]:inc[t]+=r.x[i]
  # Prefer a ghost type used by the current feasible solution.  If none,
  # choose a positive population in a high-incidence type.
  m=max(candidates,key=lambda t:(inc[t]>1e-8 and n.get(t,0)<1-1e-8,inc[t]/max(0.1,n.get(t,0)),inc[t],n.get(t,0),-t))
 else:m=max(candidates,key=lambda t:(adj[t].bit_count(),-t))
 records.append(['split',S,A,m]);counts['split']+=1
 for s,a in ((S,A&~(1<<m)),(S|(1<<m),A)):
  for sub in get_census(s,a):build_tree(sub,records,counts,limit,depth+1,large)

def verify_tree(line,records,k,counts):
 S,A,*_=base.parse_line(line);rec=records[k];k+=1;kind,s,a,*data=rec
 if (s,a)!=(S,A):raise RuntimeError(('support mismatch',rec[:3],S,A))
 if kind=='cert':
  check_leaf(line,*data);counts[f'L{data[0]}']+=1
 elif kind=='split':
  m=data[0]
  if not (A>>m&1 and not S>>m&1):raise RuntimeError(('invalid split',rec))
  counts['split']+=1
  for s,a in ((S,A&~(1<<m)),(S|(1<<m),A)):
   for sub in get_census(s,a):k=verify_tree(sub,records,k,counts)
 elif kind=='open':counts['open']+=1
 else:raise RuntimeError(('unknown record',rec))
 return k

def worker(arg):
 i,line,limit,large=arg;rec=[];counts=defaultdict(int);build_tree(line,rec,counts,limit,large=large)
 checked=defaultdict(int);k=verify_tree(line,rec,0,checked)
 if k!=len(rec) or any(checked[t]!=counts[t] for t in checked):raise RuntimeError(('tree replay failed',i))
 return i,dict(counts),rec

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--root',type=Path,default=Path('component-root.jsonl'));p.add_argument('--census',type=Path,default=Path('cycle.intervals'));p.add_argument('--out',type=Path,default=Path('component-refined.jsonl'));p.add_argument('--jobs',type=int,default=1);p.add_argument('--limit',type=int,default=1000);p.add_argument('--verify',action='store_true');p.add_argument('--large',action='store_true');p.add_argument('--watch',action='store_true');p.add_argument('--only',type=int,nargs='*');a=p.parse_args();lines=a.census.read_text().splitlines();st=time.monotonic();done={};totals=defaultdict(int)
 if a.out.exists():
  for ln in a.out.read_text().splitlines():
   i,c,rec=json.loads(ln)
   if i in done:raise RuntimeError(('duplicate',i))
   done[i]=(c,rec)
   for k,v in c.items():totals[k]+=v
 if a.verify:
  for i,(c,rec) in done.items():
   check=defaultdict(int);k=verify_tree(lines[i],rec,0,check)
   if k!=len(rec) or any(c.get(t,0)!=check[t] for t in check):raise RuntimeError(('invalid tree',i))
  print('EXACT TREE REPLAY',len(done),dict(totals),flush=True);return
 print('resume',len(done),dict(totals),flush=True)
 with Pool(a.jobs) as pool,a.out.open('a',buffering=1) as out:
  while True:
   roots={}
   for ln in a.root.read_text().splitlines():
    try:i,l,c=json.loads(ln)
    except json.JSONDecodeError:continue # a concurrent final partial line
    roots[i]=l
   todo=sorted(i for i,l in roots.items() if l is None and i not in done and (a.only is None or i in a.only))
   if not todo:
    if not a.watch or len(roots)==len(lines):break
    time.sleep(2);continue
   for i,c,rec in pool.imap_unordered(worker,[(i,lines[i],a.limit,a.large) for i in todo],chunksize=1):
    out.write(json.dumps([i,c,rec],separators=(',',':'))+'\n');done[i]=(c,rec)
    for k,v in c.items():totals[k]+=v
    print('root',i,'tree',c,'total roots',len(done),'totals',dict(totals),'seconds',round(time.monotonic()-st),flush=True)
 print('FINISHED',len(done),dict(totals),flush=True)
if __name__=='__main__':main()
