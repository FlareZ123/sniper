#!/usr/bin/env python3
"""Graph-level closure of the final one-marker side branches.
Every positive result is an independently RUP-checked refutation; unknowns never count.
"""
from pathlib import Path
from itertools import combinations
import argparse,hashlib,json,os,subprocess as sp,sys,tempfile
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from leaf_model_agent36 import LeafModel
from strong_cut_matching_agent36 import augment,exact_labels
FRONTIER=json.loads((HERE/'graph-frontier.json').read_text())
def build(index,near=2,depth=2,exact=True):
 h,p,br,subs=FRONTIER[index];p=tuple(p)
 M=LeafModel(h,1,p,near,0,True,br);F=M.F
 if depth:augment(M,depth)
 if exact:exact_labels(M)
 A,B,P=M.A,M.B,M.P
 # Enforce the remaining disjunction of internal-degree count and anchor class.
 high={v:F.ge(M.I[v],2) for v in A if M.cls[v]==3}
 ks=F.total(list(high.values()))
 anchors={}
 for role in range(11):
  if role>=9:anchors[role]=M.leaf[P[role-9]]
  elif role in (3,4):
   anchors[role]=F.OR(*(F.AND(M.leaf[v],x if role==3 else -x) for v,x in high.items()))
  else:
   cl=role if role<3 else role-1
   anchors[role]=F.OR(*(M.leaf[v] for v in M.W if M.cls[v]==cl))
 F.add(*(F.AND(F.eq(ks,k),F.OR(*(anchors[a] for a in aa))) for k,aa in subs))
 # New guard clauses, directly from B+pair+x and B+x+y packings.
 ec={v:F.total([M.edge(v,x) for x in A]+[M.leaf[v]]) for v in B}
 em={v:F.total([M.edge(v,x) for x in A]+[M.edge(v,x) for x in P]+[M.leaf[v]]) for v in B}
 ac={p0:F.total([M.edge(p0,x) for x in A]+[M.leaf[p0]]) for p0 in P}
 bothA=F.AND(*(F.ge(ac[v],1) for v in P))
 guards={v:F.eq(ec[v],2) for v in B}
 add={v:F.ge(F.total([M.edge(v,x) for x in A if x!=v]+[M.leaf[v]]),2) for v in A}
 for x in A:
  F.add(-bothA,-add[x],*(F.AND(guards[y],M.edge(x,y)) for y in B),*(F.AND(F.eq(ac[v],1),M.edge(x,v)) for v in P))
 add2={v:F.ge(F.total([M.edge(v,x) for x in A if x!=v]+[M.edge(v,x) for x in P]+[M.leaf[v]]),2) for v in A}
 for x,y in combinations(A,2):
  F.add(-add2[x],-add2[y],M.edge(x,y),*(F.OR(F.AND(F.eq(em[v],2),F.OR(M.edge(v,x),M.edge(v,y))),F.AND(F.eq(em[v],3),M.edge(v,x),M.edge(v,y))) for v in B))
 # An ordinary B guard adjacent to a marker must have a cross neighbor of it.
 for y in B:
  if M.cls[y]!=7:continue
  for p0 in P:
   F.add(-F.eq(M.C[y],2),-M.edge(y,p0),*(F.AND(M.edge(y,x),M.edge(p0,x)) for x in A))
 return M
def sha(p):
 h=hashlib.sha256()
 with open(p,'rb') as f:
  for b in iter(lambda:f.read(1<<20),b''):h.update(b)
 return h.hexdigest()
def run(args):
 idx=args.index;h,p,b,_=FRONTIER[idx];D=args.out;D.mkdir(parents=True,exist_ok=True)
 M=build(idx,args.near,args.depth,not args.saturated);cnf=D/'in.cnf';M.F.dimacs(cnf)
 meta=dict(index=idx,h=h,profile=p,branch=b,near=args.near,depth=args.depth,exact=not args.saturated,cnf=sha(cnf),variables=M.F.n,clauses=len(M.F.finish()),status='UNKNOWN')
 del M
 print('MODEL',json.dumps(meta),flush=True)
 rup=D/'rup';cdcl=D/'cdcl'
 sp.run(['g++','-O3','-std=c++17',str(HERE.parent/'strict-cut-direct-agent18'/'rup.cpp'),'-o',str(rup)],check=True)
 sp.run(['g++','-O3','-std=c++17',str(HERE.parent/'odd-matching-graph-agent3'/'cdcl_min.cpp'),'-o',str(cdcl)],check=True)
 env=dict(os.environ,NOMIN='1')
 proof=D/'proof.drat'; log=D/'solver.log'
 for mode in args.modes:
  proof.unlink(missing_ok=True)
  cmd=([sys.executable,str(HERE.parent/'z3sat_producer_agent36.py'),str(cnf),str(proof),str(args.seconds*1000)] if mode=='z' else [str(cdcl),str(cnf),str(proof),str(args.seconds),str(2+h*(h-1)//2+h)])
  try:
   with log.open('a') as f:r=sp.run(cmd,env=env,stdout=f,stderr=sp.STDOUT,timeout=args.seconds+60)
   if not proof.exists():continue
   with (D/'rup.log').open('w') as f:r=sp.run([str(rup),str(cnf),str(proof)],stdout=f,stderr=sp.STDOUT,timeout=2*args.seconds+60)
   rt=(D/'rup.log').read_text()
   if r.returncode==0 and 'PASS RUP' in rt:
    meta.update(status='PASS',mode=mode,proof=sha(proof),rup=rt.strip());break
  except (OSError,sp.TimeoutExpired) as e:
   with log.open('a') as f:f.write(str(e)+'\n')
 print('RESULT',json.dumps(meta),flush=True)
 (D/'result.json').write_text(json.dumps(meta,indent=2)+'\n')
 if meta['status']!='PASS':proof.unlink(missing_ok=True)
if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('index',type=int);ap.add_argument('--near',type=int,default=2);ap.add_argument('--depth',type=int,default=2);ap.add_argument('--saturated',action='store_true');ap.add_argument('--seconds',type=int,default=240);ap.add_argument('--modes',default='zc');ap.add_argument('--out',type=Path,required=True)
 run(ap.parse_args())
