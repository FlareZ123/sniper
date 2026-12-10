"""All-order rank closure of exact saturated low-neighbor mask covers.
The named low-touching mask classes have multiplicity one. Pure-high mask
classes remain unbounded. Every accepted LP certificate is integer exact.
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
import StrictSeedLowNeighbors73 as lowmod

def intervals(S,A):
 p=subprocess.run([str(Path('./sixrank73').resolve()),'0',format(S,'x'),format(A,'x')],capture_output=True,text=True,check=True)
 if 'status COMPLETE' not in p.stderr:raise RuntimeError(p.stderr)
 return p.stdout.splitlines()

def roots(low,ss):
 S=sum(1<<s for s in ss);hi=63^low;A=S|sum(1<<s for s in range(63) if s&~hi==0)
 return intervals(S,A)

def matrix(low,ss,line,level):
 v,M,b,names=extra.matrix(line,level);ix={x:i for i,x in enumerate(v)};rows=[];rhs=[];N=len(v)
 S,A,*_=base.parse_line(line)
 def add(d,bv=0):
  # A required edge absent from the allowed edge table implies contradiction.
  # For other constraints an absent variable denotes zero.
  rows.append({ix[k]:val for k,val in d.items() if k in ix and val});rhs.append(bv)
 a,u=lowmod.graph(low,ss);assert a is not None
 for s in ss:add({('n',s):1},1)
 for i,s in enumerate(ss,7):
  for j,t in enumerate(ss[:i-7],7):
   e=('e',*sorted((s,t)))
   if a[i]>>j&1:add({e:-1},-1)
   elif not u[i]>>j&1:add({e:1},0)
 # Low color has exactly three outside neighbors; every pure-high type
 # is by definition disjoint from low. Include explicit upper row.
 for a0 in lowmod.bits(low):
  add({('n',s):1 for s in range(63) if (A>>s&1) and (s>>a0&1)},3)
 rr=[];cc=[];dd=[]
 for i,d in enumerate(rows):
  for j,z in sorted(d.items()):rr.append(i);cc.append(j);dd.append(z)
 K=csr_matrix((dd,(rr,cc)),shape=(len(rows),N))
 return v,vstack([M,K],format='csr'),np.r_[b,np.array(rhs,dtype=float)]

def prove_tree(low,ss,line,records,counts,limit):
 S,A,adj,caps,forb=base.parse_line(line)
 if counts['nodes']>=limit:
  records.append(['open',S,A,'node limit']);counts['open']+=1;return
 counts['nodes']+=1
 for l in (1,2,4):
  v,M,b=matrix(low,ss,line,l);c,status=core.cert_matrix(M,b)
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
  for sub in intervals(s,a):prove_tree(low,ss,sub,records,counts,limit)

def replay_tree(low,ss,line,records,k,counts):
 S,A,*_=base.parse_line(line);rec=records[k];k+=1;kind,s,a,*d=rec
 if (s,a)!=(S,A):raise RuntimeError('support mismatch')
 if kind=='cert':
  l,c=d;_,M,b=matrix(low,ss,line,l)
  if not core.check_matrix(M,b,c):raise RuntimeError('certificate failure')
  counts[f'L{l}']+=1
 elif kind=='split':
  m=d[0]
  if not (A>>m&1 and not S>>m&1):raise RuntimeError('invalid split')
  counts['split']+=1
  for s,a in ((S,A&~(1<<m)),(S|(1<<m),A)):
   for sub in intervals(s,a):k=replay_tree(low,ss,sub,records,k,counts)
 elif kind=='open':counts['open']+=1
 else:raise RuntimeError('unknown record')
 return k

def worker(arg):
 low,ss,limit=arg;rec=[];c=defaultdict(int);ls=roots(low,ss)
 for l in ls:prove_tree(low,ss,l,rec,c,limit)
 d=defaultdict(int);k=0
 for l in ls:k=replay_tree(low,ss,l,rec,k,d)
 if k!=len(rec) or any(c[x]!=d[x] for x in d):raise RuntimeError('replay failure')
 return low,ss,len(ls),dict(c),rec

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--low',type=int,nargs='+',default=[5,9]);p.add_argument('--jobs',type=int,default=1);p.add_argument('--limit',type=int,default=1000);p.add_argument('--out',type=Path,default=Path('low-rank.jsonl'));p.add_argument('--verify',action='store_true');a=p.parse_args();st=time.monotonic()
 cases=[]
 for l in a.low:
  c,O=lowmod.run(l);print('low saturation',l,dict(c),flush=True);cases.extend((l,s) for s in O)
 if a.verify:
  seen=set();tot=Counter()
  for line in a.out.read_text().splitlines():
   l,ss,nn,c,rec=json.loads(line);ss=tuple(ss);assert (l,ss) not in seen;seen.add((l,ss));ls=roots(l,ss);assert len(ls)==nn;d=defaultdict(int);k=0
   for z in ls:k=replay_tree(l,ss,z,rec,k,d)
   assert k==len(rec) and all(c.get(t,0)==d[t] for t in d);tot.update(c)
  assert seen==set(cases);print('EXACT REPLAY',len(seen),dict(tot),flush=True);return
 tot=Counter()
 with Pool(a.jobs) as pool,a.out.open('w',buffering=1) as out:
  for l,ss,nn,c,rec in pool.imap_unordered(worker,[(l,ss,a.limit) for l,ss in cases],chunksize=1):
   out.write(json.dumps([l,ss,nn,c,rec],separators=(',',':'))+'\n');tot.update(c);print('case',l,ss,'roots',nn,'counts',c,'seconds',round(time.monotonic()-st),flush=True)
 print('FINISHED',len(cases),dict(tot),flush=True)
if __name__=='__main__':main()
