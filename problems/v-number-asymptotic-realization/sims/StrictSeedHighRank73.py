"""Close residual plain-C6 intervals using the independently established
low-neighbor exclusion: each link color has degree >=7. Reuses all earlier
valid certificates and only examines unresolved root intervals. Exact replay
checks both support-interval coverage and integer Farkas certificates.
"""
import os
os.environ['OPENBLAS_NUM_THREADS']='1';os.environ['OMP_NUM_THREADS']='1';os.environ['MKL_NUM_THREADS']='1'
from pathlib import Path
import subprocess,json,time,argparse
from collections import defaultdict,Counter
from multiprocessing import Pool
import numpy as np
from scipy.sparse import csr_matrix,vstack
from scipy.optimize import linprog
import StrictSeedSixRank25 as base
import StrictSeedComponentRank73 as core
import StrictSeedComponentExtra73 as extra

def intervals(S,A):
 p=subprocess.run([str(Path('./sixrank73high').resolve()),'0',format(S,'x'),format(A,'x')],capture_output=True,text=True,check=True)
 if 'status COMPLETE' not in p.stderr:raise RuntimeError(p.stderr)
 return p.stdout.splitlines()

def matrix(line,level):
 v,M,b,names=extra.matrix(line,level);ix={x:i for i,x in enumerate(v)};rr=[];cc=[];dd=[]
 S,A,*_=base.parse_line(line)
 for a in range(6):
  for s in range(63):
   if A>>s&1 and s>>a&1:rr.append(a);cc.append(ix['n',s]);dd.append(-1)
 K=csr_matrix((dd,(rr,cc)),shape=(6,len(v)))
 return v,vstack([M,K],format='csr'),np.r_[b,np.full(6,-4.)]

def prove_tree(line,records,counts,limit):
 S,A,adj,caps,forb=base.parse_line(line)
 if counts['nodes']>=limit:
  records.append(['open',S,A,'node limit']);counts['open']+=1;return
 counts['nodes']+=1
 for l in (1,2,4):
  v,M,b=matrix(line,l);c,status=core.cert_matrix(M,b)
  if c is not None:
   records.append(['cert',S,A,l,c]);counts[f'L{l}']+=1;return
 if A==S:
  records.append(['open',S,A,'exact support']);counts['open']+=1;return
 r=linprog(np.array([1. if x[0]=='n' else 0. for x in v]),A_ub=M,b_ub=b,bounds=(0,None),method='highs')
 C=[s for s in range(63) if A>>s&1 and not S>>s&1]
 if r.success:
  n={x[1]:r.x[i] for i,x in enumerate(v) if x[0]=='n'};inc=defaultdict(float)
  for i,x in enumerate(v):
   if x[0]=='e':
    for t in x[1:]:inc[t]+=r.x[i]
  m=max(C,key=lambda t:(inc[t]>1e-8 and n.get(t,0)<1-1e-8,inc[t]/max(0.1,n.get(t,0)),inc[t],n.get(t,0),-t))
 else:m=max(C,key=lambda t:(adj[t].bit_count(),-t))
 records.append(['split',S,A,m]);counts['split']+=1
 for s,a in ((S,A&~(1<<m)),(S|(1<<m),A)):
  for sub in intervals(s,a):prove_tree(sub,records,counts,limit)

def replay_tree(line,records,k,counts):
 S,A,*_=base.parse_line(line);rec=records[k];k+=1;kind,s,a,*d=rec
 if (s,a)!=(S,A):raise RuntimeError('support mismatch')
 if kind=='cert':
  l,c=d;_,M,b=matrix(line,l)
  if not core.check_matrix(M,b,c):raise RuntimeError('certificate failure')
  counts[f'L{l}']+=1
 elif kind=='split':
  m=d[0]
  if not (A>>m&1 and not S>>m&1):raise RuntimeError('invalid split')
  counts['split']+=1
  for s,a in ((S,A&~(1<<m)),(S|(1<<m),A)):
   for sub in intervals(s,a):k=replay_tree(sub,records,k,counts)
 elif kind=='open':counts['open']+=1
 else:raise RuntimeError('unknown record')
 return k

def worker(arg):
 i,line,limit=arg;rec=[];c=defaultdict(int);S,A,*_=base.parse_line(line)
 ls=intervals(S,A)
 for l in ls:prove_tree(l,rec,c,limit)
 d=defaultdict(int);k=0
 for l in ls:k=replay_tree(l,rec,k,d)
 if k!=len(rec) or any(c[x]!=d[x] for x in d):raise RuntimeError('replay failure')
 return i,len(ls),dict(c),rec

def read_jsonl(path):
 return [json.loads(x) for x in path.read_text().splitlines()] if path.exists() else []

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--root',type=Path,default=Path('component-root.jsonl'));p.add_argument('--old-refine',type=Path,default=Path('component-refined.jsonl'));p.add_argument('--census',type=Path,default=Path('cycle.intervals'));p.add_argument('--out',type=Path,default=Path('component-high.jsonl'));p.add_argument('--jobs',type=int,default=4);p.add_argument('--limit',type=int,default=1000);p.add_argument('--verify',action='store_true');a=p.parse_args();st=time.monotonic();lines=a.census.read_text().splitlines()
 root=read_jsonl(a.root);assert len(root)==len(lines) and {i for i,l,c in root}==set(range(len(lines)))
 opened={i for i,l,c in root if l is None};old=read_jsonl(a.old_refine);oldclosed={i for i,c,r in old if not c.get('open',0)}
 assert oldclosed<=opened
 todo=sorted(opened-oldclosed);done={};tot=Counter()
 for i,nn,c,rec in read_jsonl(a.out):
  assert i not in done and i in todo;done[i]=(nn,c,rec);tot.update(c)
 if a.verify:
  for i,(nn,c,rec) in done.items():
   S,A,*_=base.parse_line(lines[i]);ls=intervals(S,A);assert len(ls)==nn;d=defaultdict(int);k=0
   for l in ls:k=replay_tree(l,rec,k,d)
   assert k==len(rec) and all(c.get(t,0)==d[t] for t in d)
  assert set(done)==set(todo);print('EXACT REPLAY',len(done),dict(tot),flush=True);return
 print('remaining',len(todo),'already',len(done),'prior closed',len(oldclosed),flush=True)
 with Pool(a.jobs) as pool,a.out.open('a',buffering=1) as out:
  for i,nn,c,rec in pool.imap_unordered(worker,[(i,lines[i],a.limit) for i in todo if i not in done],chunksize=1):
   out.write(json.dumps([i,nn,c,rec],separators=(',',':'))+'\n');tot.update(c);done[i]=(nn,c,rec);print('root',i,'intervals',nn,'counts',c,'total',len(done),dict(tot),'seconds',round(time.monotonic()-st),flush=True)
 print('FINISHED',len(done),dict(tot),flush=True)
if __name__=='__main__':main()
