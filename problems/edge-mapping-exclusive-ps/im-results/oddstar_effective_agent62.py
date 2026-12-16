#!/usr/bin/env python3
"""Effective inbound charge lower bounds for tight k2/k3 paired patterns.
A selected k1 heavy source discounts exactly one inbound unit at its target.
Unrepresented vertices and hits are relaxed, not assumed absent.
"""
from oddstar_outbound_agent62 import fixed2,SURV
from oddstar_tight3_relax_agent62 import make as make3
from itertools import combinations
from pathlib import Path
import argparse,subprocess,tempfile,hashlib,time
from concurrent.futures import ProcessPoolExecutor

def add_effective(C,n,b,targets):
 h=n;V=range(n+1);F=lambda a,b,w:C.v('hit',*sorted((a,b)),w);R=lambda i,j:C.v('res',i,j);U=lambda i:C.v('unsat',i)
 markvars={i:[] for i in V}
 for j in targets:
  ts=[]
  for i in V:
   if i==j:continue
   qs=[]
   for k in V:
    if k in (i,j):continue
    z=C.v('effhit',i,k,j);C.iffand(z,[R(i,k),F(i,k,j)]);qs.append(z)
   u=C.v('effbase',i,j);C.add(-R(i,j),*qs,u);ts.append(u)
   if i in (b,h):ts+=qs;continue
   mark=C.v('effmark',i,j);markvars[i].append(mark);C.add(-mark,R(i,j));C.add(-mark,U(j));C.add(-mark,U(i))
   # A mark can discard one known hit only if >=2 hits are known.
   drop=[]
   for k,z in enumerate(qs):
    d=C.v('effdrop',i,j,k);C.add(-d,z);C.add(-d,mark);drop.append(d)
    t=C.v('effcount',i,j,k);C.iffand(t,[z,-d]);ts.append(t)
   C.add(-mark,*drop);C.atmost(drop,1,key=('drop',i,j))
   C.atmost([-z for z in qs],len(qs)-2,guard=(mark,),key=('markin',i,j))
  e1=C.v('exc1',j);e2=C.v('exc2',j);C.add(-e1,U(j));C.add(-e2,e1)
  C.atmost(ts,2,guard=(U(j),-e1),key=('effcap1',j));C.atmost(ts,3,guard=(U(j),-e2),key=('effcap2',j))
 for i,xs in markvars.items():C.atmost(xs,1,key=('markout',i))
 return C

def build(mode,t):
 if mode==2:
  C,n,b=fixed2(*t);targets=list(range(n))
 else:
  C=make3(t,tight=False,degree=False);n=sum(t);b=n;targets=list(range(n));C.add(C.v('unsat',n))
  for i in range(n):C.add(C.v('res',n,i))
 add_effective(C,n,b,targets);cost=[];F=lambda i,k,j:C.v('hit',*sorted((i,k)),j);R=lambda i,j:C.v('res',i,j)
 # Actual outbound slots from h and b to j != h, plus one recipient bonus
 # if j=b. Multiplicity two for exc1 and one for exc2 is intentional.
 for j in targets:
  e1=C.v('exc1',j);e2=C.v('exc2',j)
  for i in sorted(set((n,b))):
   if i==j:continue
   for k in range(n+1):
    if k in (i,j):continue
    v=C.v('exslot1',i,k,j);w=C.v('exslot2',i,k,j)
    C.iffand(v,[R(i,k),F(i,k,j),e1]);C.iffand(w,[R(i,k),F(i,k,j),e2]);cost.extend([v,v,w])
  if j==b:cost.extend([e1,e1,e2])
 return C,cost

def tasks():
 for t in sorted(SURV):yield 2,t,17
 for t in [(12,),(5,7),(6,6)]:yield 3,t,29

def run(args):
 (mode,t,cap),solver,checker=args;C,cost=build(mode,t);C.atmost(cost,cap,key=('cost',));name=f'{mode}_'+ '_'.join(map(str,t));start=time.time()
 with tempfile.TemporaryDirectory(prefix='eff62-') as d:
  f=Path(d)/'a.cnf';pr=Path(d)/'a.lrat';C.write(f)
  s=subprocess.run([solver,'--lrat','--quiet',str(f),str(pr)],capture_output=True,text=True)
  assert s.returncode==20,(name,s.returncode,s.stdout,s.stderr)
  ck=subprocess.run([checker,str(f),str(pr)],capture_output=True,text=True)
  assert ck.returncode==0 and 'LRAT=true' in ck.stdout,(name,ck.stdout,ck.stderr)
  print(name,len(C.names),len(C.cl),hashlib.sha256(f.read_bytes()).hexdigest(),ck.stdout.strip(),round(time.time()-start,2),flush=True)
 return name
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--solver',default='cadical');p.add_argument('--checker',required=True);p.add_argument('--workers',type=int,default=3);a=p.parse_args()
 with ProcessPoolExecutor(max_workers=a.workers) as E:r=list(E.map(run,[(t,a.solver,str(Path(a.checker).resolve())) for t in tasks()]))
 assert len(r)==6;print('VERIFIED',len(r))
