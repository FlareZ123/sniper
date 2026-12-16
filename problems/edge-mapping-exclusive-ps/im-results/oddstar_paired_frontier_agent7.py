#!/usr/bin/env python3
"""Replay necessary finite local refutations at the 2/9 frontier.
Only checked UNSAT is proof evidence; SAT and TIMEOUT are not graph witnesses.
"""
from itertools import combinations
from pathlib import Path
from collections import Counter
from oddstar_frontier_common_agent7 import CNF, iffand
from oddstar_frontier_base_agent7 import makebase
from oddstar_paired_patterns_agent7 import patterns,feasible,lightpatterns,cross_feasible
import subprocess,time,hashlib,os,argparse

def marked(q,g,holes,pat,strong=False):
 holes=tuple(holes)
 n=q+5*g;h=n;L=list(range(n));V=L+[h];R0=list(range(q));Good=[i for i in L if i not in holes];C=CNF();k=q//4
 U=lambda i:C.v('unsat',i);F=lambda i,j,w:C.v('hit',*sorted((i,j)),w);R=lambda i,j:C.v('res',i,j);G=lambda i,j,w:C.v('group',i,*sorted((j,w)));A=lambda b,i:C.v('mark',b,i);K=lambda i,k:C.v('deficit',i,k);H=lambda i:C.v('heavyrecipient',i);M=lambda i,j:C.v('selected',i,j)
 def label(i):return -1 if i<q else (i-q)//5
 base=makebase(q,g,holes,strong);C.names=base.names.copy();C.cl=base.cl.copy()
 ps,cs=pat;pool={a:[i for i in Good if label(i)==a] for a in range(-1,g)}
 ps=[tuple(pool[a].pop(0) for a in s) for s in ps];cs=[tuple(pool[a].pop(0) for a in s) for s in cs];assert not any(pool.values())
 es={tuple(sorted((i,j))) for p in ps for i,j in zip(p,p[1:])}
 for p in cs:es.update(tuple(sorted((i,j))) for i,j in zip(p,p[1:]+p[:1]))
 E=[p[0] for p in ps]+[p[-1] for p in ps];ends=sorted(set(E));partners={i:[j for j in Good if tuple(sorted((i,j))) in es] for i in Good}
 for b in holes:
  C.add(U(b));C.add(K(b,1));C.add(M(b,h));C.exact([A(b,i) for i in ends],2,('marks',b));fourth=[]
  for i in L:
   if i==b:continue
   if i in ends:
    C.add(-A(b,i),R(b,i));C.add(-A(b,i),F(b,i,h));C.add(-R(b,i),-F(b,i,h),A(b,i))
   else:C.add(-R(b,i),-F(b,i,h))
   if label(i)==label(b):
    z=C.v('fourth',b,i);iffand(C,z,[R(b,i),F(h,b,i)]);fourth.append(z)
    if i in ends:C.add(-z,-A(b,i))
  C.add(*fourth)
  for i,j in combinations(ends,2):
   if label(i)==label(j)==label(b):C.add(-A(b,i),-A(b,j))
   if (i,j) not in es:C.add(-A(b,i),-A(b,j),F(h,i,j),F(h,j,i))
 for i in ends:C.exact([A(b,i) for b in holes],E.count(i),('markslots',i))
 for i,j in es:C.add(-F(h,i,j));C.add(-F(h,j,i));C.add(F(i,j,h));C.add(G(i,h,j));C.add(G(j,h,i))
 for i in Good:
  for j in L:
   if i==j:continue
   f,gg=F(h,i,j),G(i,h,j)
   if j in partners[i]:C.add(gg);C.add(-f)
   elif j in holes and i in ends:
    a=A(j,i);C.add(-a,gg);C.add(-a,-f);C.add(-f,gg);C.add(-gg,f,a)
   else:C.add(-gg,f);C.add(-f,gg)
 for seq,cyc in [(p,False) for p in ps]+[(s,True) for s in cs]:
  ss=seq+seq[:2] if cyc else seq
  for i,j,l in zip(ss,ss[1:],ss[2:]):
   f,r=F(h,i,l),F(h,l,i);C.add(f,r);C.add(-f,-r);C.add(-f,F(i,j,l));C.add(-r,F(l,j,i))
 return C

def light(q,g,hl,x,pat,pcap,mode='general'):
 holes=tuple(q+5*j+sum(a==j for a in hl[:i]) for i,j in enumerate(hl));n=q+5*g;h=n;L=list(range(n));V=L+[h];R0=list(range(q));Good=[i for i in L if i not in holes];C=CNF()
 U=lambda i:C.v('unsat',i);F=lambda i,j,w:C.v('hit',*sorted((i,j)),w);R=lambda i,j:C.v('res',i,j);G=lambda i,j,w:C.v('group',i,*sorted((j,w)));A=lambda b,i:C.v('mark',b,i);X=lambda i,j:C.v('external',i,j);K=lambda i,k:C.v('deficit',i,k);H=lambda i:C.v('heavyrecipient',i)
 def label(i):return -1 if i<q else (i-q)//5
 base=makebase(q,g,holes,mode=='generic2',False,False,mode=='only2');C.names=base.names.copy();C.cl=base.cl.copy()
 if mode=='generic2':
  for i in V:C.add(-K(i,1));C.add(-H(i));C.add(-K(i,4))
  for i in V:C.add(-K(i,3))
 p,cs=pat;pool={a:[i for i in Good if label(i)==a] for a in range(-1,g)};p=tuple(pool[a].pop(0) for a in p);cs=[tuple(pool[a].pop(0) for a in s) for s in cs];assert not any(pool.values())
 es={tuple(sorted((i,j))) for i,j in zip(p,p[1:])}
 for c in cs:es.update(tuple(sorted((i,j))) for i,j in zip(c,c[1:]+c[:1]))
 E=[p[0],p[-1]];ext=[] if x==0 else [p[0]] if x==1 else E;intr=E if x==0 else [p[-1]] if x==1 else [];ends=sorted(set(intr));partners={i:[j for j in Good if tuple(sorted((i,j))) in es] for i in Good}
 for b in holes:
  C.add(U(b));C.exact([A(b,i) for i in ends],len(intr)//len(holes),('marks',b))
  for i in ends:C.add(-A(b,i),R(b,i));C.add(-A(b,i),F(b,i,h))
 for i in ends:C.exact([A(b,i) for b in holes],intr.count(i),('markslots',i))
 for i,j in es:C.add(-F(h,i,j));C.add(-F(h,j,i));C.add(F(i,j,h));C.add(G(i,h,j));C.add(G(j,h,i))
 for i in Good:
  extvars=[]
  for j in L:
   if i==j:continue
   f,gg=F(h,i,j),G(i,h,j)
   if j in partners[i]:C.add(gg);C.add(-f)
   elif j in holes and i in ends:
    a=A(j,i);C.add(-a,gg);C.add(-a,-f);C.add(-f,gg);C.add(-gg,f,a)
   elif j in Good and i in ext:
    a=X(i,j);extvars.append(a);C.add(-a,gg);C.add(-a,-f);C.add(-f,gg);C.add(-gg,f,a);C.add(-a,R(j,i));C.add(-a,F(i,j,h))
   else:C.add(-gg,f);C.add(-f,gg)
  C.atmost(extvars,ext.count(i),('externalcap',i))
 for i in L:
  for j in L:
   if i==j:continue
   clause=[-R(i,j),-F(i,j,h)]
   if i in holes and j in ends:clause.append(A(i,j))
   elif i in Good and j in ext and tuple(sorted((i,j))) not in es:clause.append(X(j,i))
   C.add(*clause)
 for seq,cyc in [(p,False)]+[(s,True) for s in cs]:
  ss=seq+seq[:2] if cyc else seq
  for i,j,l in zip(ss,ss[1:],ss[2:]):
   f,r=F(h,i,l),F(h,l,i);f2,r2=F(i,j,l),F(l,j,i)
   if cyc or (i not in ext and l not in ext):C.add(f,r);C.add(-f,-r);C.add(-f,f2);C.add(-r,r2)
   else:
    C.add(f2,r2);C.add(-f2,-r2);C.add(-f2,f,*([X(i,l)] if i in ext else []));C.add(-r2,r,*([X(l,i)] if l in ext else []))
 costs=[]
 for i in R0:
  for j in L:
   if i==j:continue
   z=C.v('outcost',i,j);iffand(C,z,[F(h,i,j),U(j)]);costs.append(z)
 C.atmost(costs,pcap,('outboundcap',));C.atmost([U(i) for i in R0],pcap,('ucount',))
 return C

def lightbatch(q,g,hl,x,pts,pcap):
 holes=tuple(q+5*j+sum(a==j for a in hl[:i]) for i,j in enumerate(hl));base=makebase(q,g,holes,False,False,False,True);C=CNF();C.names=base.names.copy();C.cl=base.cl.copy();sels=[];B=len(base.cl);N=len(base.names)
 for ix,p in pts:
  cc=light(q,g,hl,x,p,pcap,'only2');assert len(cc.cl)>=B and cc.cl[:B]==base.cl
  sel=C.v('selector',ix);sels.append(sel);mp=[0]*(len(cc.names)+1)
  for k,v in cc.names.items():mp[v]=v if v<=N else C.v(*k)
  for cl in cc.cl[B:]:C.add(-sel,*(mp[z] if z>0 else -mp[-z] for z in cl))
 C.add(*sels)
 return C

def task(t):
 family,q,g,hl,x,pts,pcap,root,solver,checker,timeout=t;st=time.time();first,last=pts[0][0],pts[-1][0];label="-".join(map(str,hl)) or "none"
 if family=='heavy1':
  holes=tuple(q+5*j+sum(a==j for a in hl[:i]) for i,j in enumerate(hl));stem=Path(root)/f'p{q}_{g}_{label}_{first}_0';C=marked(q,g,holes,pts[0][1])
 elif family=='batch2':
  stem=Path(root)/f'b{q}_{g}_{label}_{x}_{first}-{last}_{pcap}';C=lightbatch(q,g,hl,x,pts,pcap)
 else:
  mode='general' if family=='light1' else 'generic2' if family=='generic2' else 'only2';suffix='11' if mode=='generic2' else '00';stem=Path(root)/f'l{q}_{g}_{label}_{x}_{first}_{pcap}_{suffix}';C=light(q,g,hl,x,pts[0][1],pcap,mode)
 cnf=str(stem)+'.cnf';lrat=str(stem)+'.lrat';out=str(stem)+'.out';C.write(cnf)
 try:
  with open(out,'w') as f:r=subprocess.run([solver,'--lrat',cnf,lrat],stdout=f,stderr=subprocess.STDOUT,timeout=timeout)
 except subprocess.TimeoutExpired:print('TIMEOUT',stem.name,len(pts),round(time.time()-st,2),flush=True);return 0,len(pts)
 if r.returncode==20:
  sha=hashlib.sha256(Path(cnf).read_bytes()).hexdigest();r1=subprocess.run([checker,cnf,lrat],capture_output=True,text=True);assert r1.returncode==0 and 'LRAT=true' in r1.stdout,(stem,r1.stdout,r1.stderr)
  print('UNSAT',stem.name,*([len(pts)] if family=='batch2' else []),len(C.names),len(C.cl),sha,r1.stdout.strip(),round(time.time()-st,2),flush=True)
  for p in (cnf,out,lrat):
   if os.path.exists(p):os.unlink(p)
 elif r.returncode==10:print('SAT',stem.name,len(pts),pts,flush=True)
 else:print('ERROR',stem.name,len(pts),r.returncode,flush=True)
 return r.returncode,len(pts)

def main():
 from concurrent.futures import ProcessPoolExecutor
 p=argparse.ArgumentParser();p.add_argument('family',choices=['heavy1','light1','generic2','light2','batch2']);p.add_argument('--g',type=int);p.add_argument('--x',type=int);p.add_argument('--batch',type=int,default=32);p.add_argument('--pcap',type=int);p.add_argument('--timeout',type=int,default=180);p.add_argument('--workers',type=int,default=2);p.add_argument('--root',default='paired-frontier-jobs');p.add_argument('--solver',default='cadical');p.add_argument('--checker',default='./checker');p.add_argument('--skip-log');p.add_argument('--only-log',help='replay precisely the individual cases named in an existing certificate log');a=p.parse_args();Path(a.root).mkdir(exist_ok=True,parents=True)
 q=4 if a.family in ('heavy1','light1') else 8;pcap=a.pcap if a.pcap is not None else 8 if q==4 else 2
 def names(path):
  return {line.split()[1] for line in open(path) if line.startswith('UNSAT ')} if path else set()
 skip=names(a.skip_log);only=names(a.only_log)
 def tasks():
  gs=(2,4,6) if a.family=='heavy1' else (0,2,4) if q==4 else (1,3,5)
  for g in gs:
   if a.g is not None and g!=a.g:continue
   groups=((0,(0,0)),(0,(0,1))) if a.family=='heavy1' else ((0,(0,)),(0,(0,0)),(0,(0,1)),(1,(0,)),(2,()))
   for x,hl in groups:
    if a.x is not None and x!=a.x:continue
    if hl and max(hl)>=g:continue
    label="-".join(map(str,hl)) or "none"
    if a.family=='heavy1':pts=[(i,pat) for i,pat in enumerate(patterns(q,g,hl)) if feasible(q,g,hl,pat)]
    else:
     pts=[]
     for i,pat in enumerate(lightpatterns(q,g,hl,x)):
      suffix='11' if a.family=='generic2' else '00';name=f'l{q}_{g}_{label}_{x}_{i}_{pcap}_{suffix}'
      if name in skip or (a.only_log and name not in only):continue
      if q==8 and not cross_feasible(q,g,hl,x,pat):continue
      pts.append((i,pat))
    b=a.batch if a.family=='batch2' else 1
    for i in range(0,len(pts),b):yield a.family,q,g,hl,x,pts[i:i+b],pcap,a.root,a.solver,a.checker,a.timeout
 counts=Counter()
 with ProcessPoolExecutor(max_workers=a.workers) as e:
  for r,n in e.map(task,tasks(),chunksize=1):counts[r]+=n
 print('SUMMARY',sum(counts.values()),counts,flush=True)
 if any(r!=20 for r in counts):raise SystemExit(1)
if __name__=='__main__':main()
