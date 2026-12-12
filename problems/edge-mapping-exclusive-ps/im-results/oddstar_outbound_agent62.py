#!/usr/bin/env python3
"""Weakened local models and exact LRAT replay of outbound lower bounds.
Uses the two published encoders. Unknown ambient edges/endpoints relaxed.
"""
from itertools import combinations
from pathlib import Path
from tempfile import TemporaryDirectory
from concurrent.futures import ProcessPoolExecutor
import argparse, subprocess, hashlib, time
from oddstar_tight2_agent62 import make as make2,cases
from oddstar_pairpatterns_agent62 import patterns,instantiate
from oddstar_tight3_relax_agent62 import make as make3

# Exactly the three satisfiable patterns of the relaxed base model.
SURV={(1,'R',1,2,0),(1,'B',0,1,1),(1,'B',0,1,2)}

def fixed2(g,bt,a,c,pi):
 C=make2(g,bt,a,c,relax=True,strong=True);n=8+5*g;b=0 if bt=='R' else 8
 E=instantiate(g,bt,a,c,list(patterns(g,bt,a,c))[pi])
 for ij in combinations([i for i in range(n) if i!=b],2):
  x=C.names[('pair',*ij)];C.add(x if ij in E else -x)
 return C,n,b

def charge_terms(C,n,j):
 # Only unsaturated-target charge needed. Each known residual-source
 # hit is an inbound unit, with one additional unit if residual at i
 # and no such known hit from i. Unknown sources are ignored.
 V=range(n+1);F=lambda a,b,w:C.v('hit',*sorted((a,b)),w);R=lambda i,j:C.v('res',i,j)
 ts=[]
 for i in V:
  if i==j:continue
  qs=[]
  for k in V:
   if k in (i,j):continue
   x=C.v('in',i,k,j);C.iffand(x,[R(i,k),F(i,k,j)]);qs.append(x)
  u=C.v('baseunit',i,j);C.add(-R(i,j),*qs,u);ts+=qs+[u]
 return ts

def udcap2(C,n,j,cap=2):
 U=C.v('unsat',j);C.atmost(charge_terms(C,n,j),cap,guard=(U,),key=('udcap',j))

def outbound2(C,n,i):
 V=range(n+1);U=lambda j:C.v('unsat',j);F=lambda a,b,w:C.v('hit',*sorted((a,b)),w);R=lambda a,b:C.v('res',a,b)
 ts=[]
 for j in V:
  if j==i:continue
  for k in V:
   if k in (i,j):continue
   x=C.v('out',i,k,j);C.iffand(x,[R(i,k),F(i,k,j),U(j)]);ts.append(x)
 return ts

def outbound3(C,n):
 ts=[];U=lambda j:C.v('unsat',j);F=lambda a,b,w:C.v('hit',*sorted((a,b)),w)
 for j in range(n):
  for k in range(n):
   if k==j:continue
   x=C.v('out',n,k,j);C.iffand(x,[F(n,k,j),U(j)]);ts.append(x)
 return ts

def tasks():
 for g in (1,3):
  for bt in ('R','B'):
   for a,c in cases(g,bt):
    for pi,_ in enumerate(patterns(g,bt,a,c)):
     t=(g,bt,a,c,pi)
     if t not in SURV:yield ('2base',t)
     else:
      yield ('2out',t)
      yield ('2cap',t)
 for lens in [(12,),(5,7),(6,6)]:
  yield ('3out',lens)
  yield ('3cap',lens)

def build(task):
 mode,t=task
 if mode[0]=='2':
  C,n,b=fixed2(*t)
  if mode=='2out':C.atmost(outbound2(C,n,n)+outbound2(C,n,b),9,key=('outcap',))
  if mode=='2cap':
   for j in sorted(set(range(8))|{b}):udcap2(C,n,j)
 else:
  C=make3(t,tight=(mode=='3cap'),degree=False,sat_charge=False)
  if mode=='3out':C.atmost(outbound3(C,sum(t)),12,key=('outcap',))
 return C

def run(args):
 task,solver,checker=args;name=task[0]+'_'+'_'.join(map(str,task[1]));C=build(task)
 with TemporaryDirectory(prefix='outbound62-') as d:
  f=Path(d)/'case.cnf';pr=Path(d)/'case.lrat';C.write(f);sha=hashlib.sha256(f.read_bytes()).hexdigest()
  start=time.time();s=subprocess.run([solver,'--lrat','--quiet',str(f),str(pr)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
  if s.returncode!=20:raise RuntimeError((name,s.returncode,s.stdout))
  ck=subprocess.run([checker,str(f),str(pr)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
  if ck.returncode or 'LRAT=true' not in ck.stdout:raise RuntimeError((name,ck.returncode,ck.stdout))
  print(name,len(C.names),len(C.cl),sha,ck.stdout.strip(),round(time.time()-start,2),flush=True)
 return task[0]

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--solver',default='cadical');p.add_argument('--checker',required=True);p.add_argument('--workers',type=int,default=4);p.add_argument('--only',default='');a=p.parse_args();ts=list(tasks());assert len(ts)==130
 if a.only:ts=[t for t in ts if t[0]==a.only];assert ts
 with ProcessPoolExecutor(max_workers=a.workers) as E:r=list(E.map(run,[(t,a.solver,str(Path(a.checker).resolve())) for t in ts]))
 print('VERIFIED',len(r),{m:r.count(m) for m in set(r)},flush=True)
