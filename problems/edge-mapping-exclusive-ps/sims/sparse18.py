#!/usr/bin/env python3
"""Necessary small-support CNFs for the remaining sparse four-unit deficit masks.
The support contains all actual tag endpoints and residual leaves; mutual
images may have two extra represented labels. SAT is only a relaxation.
CNF helper adapted from TwoCleanSupport56Agent74.py.
"""
from itertools import combinations
from pathlib import Path
import argparse, subprocess, hashlib, json, concurrent.futures

ARCS=tuple((a,b) for a in range(4) for b in range(4) if a!=b)
MASKS=(14,19,21,22,76,77,81,83,84,85,86,92,99,100,101,108,116,228,292,293,593,674)
class CNF:
 def __init__(self): self.ids={}; self.cs=[]; self.true=self.v(('true',));self.cs.append((self.true,))
 def v(self,k):
  if k not in self.ids:self.ids[k]=len(self.ids)+1
  return self.ids[k]
 def add(self,*xs):
  if self.true in xs:return
  xs=tuple(dict.fromkeys(x for x in xs if x!=-self.true))
  if any(-x in xs for x in xs):return
  self.cs.append(xs)
 def conj(self,*xs):
  if -self.true in xs:return -self.true
  xs=tuple(sorted(set(x for x in xs if x!=self.true)))
  if any(-x in xs for x in xs):return -self.true
  if not xs:return self.true
  if len(xs)==1:return xs[0]
  k=('and',xs)
  if k in self.ids:return self.ids[k]
  z=self.v(k)
  for x in xs:self.add(-z,x)
  self.add(z,*(-x for x in xs));return z
 def disj(self,*xs):return -self.conj(*(-x for x in xs))
 def thresholds(self,xs,k):
  # Return literals for >=1,...,>=k, exact recurrence.
  prev=[self.true]+[-self.true]*k
  for x in xs:
   prev=[self.true]+[self.disj(prev[j],self.conj(x,prev[j-1])) for j in range(1,k+1)]
  return prev
 def exact(self,xs,k,gate=None):
  ts=self.thresholds(xs,k+1);g=-gate if gate else -self.true
  self.add(g,ts[k]);self.add(g,-ts[k+1])
 def max(self,xs,k,gate=None):
  if len(xs)<=k:return
  g=-gate if gate else -self.true
  self.add(g,-self.thresholds(xs,k+1)[k+1])
 def min(self,xs,k,gate=None):
  g=-gate if gate else -self.true
  self.add(g,self.thresholds(xs,k)[k])
 def dimacs(self):return (f'p cnf {len(self.ids)} {len(self.cs)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in self.cs)).encode()

def build(mask,n,level=0):
 q=CNF();sites=list(range(4));P=list(range(4,4+n));W=sites+P
 arcs={e for k,e in enumerate(ARCS) if mask>>k&1};mutual={tuple(sorted(e)) for e in arcs if e[::-1] in arcs};B=len(mutual)
 assert B in (0,1) and 4<=n<=6-2*B
 V=W+list(range(4+n,4+n+2*B));T=q.true;Z=-T
 out={i:[j for j in sites if (i,j) in arcs] for i in sites}
 inc={i:[j for j in sites if (j,i) in arcs] for i in sites}
 def R(a,b):
  if a>=4 or a==b or b not in W:return Z
  if b<4:return T if (a,b) in arcs else Z
  return q.v(('R',a,b))
 def E(a,b):return Z if a==b else q.v(('E',*sorted((a,b))))
 def F(a,b,c):return Z if len({a,b,c})<3 else q.v(('F',*sorted((a,b)),c))
 def G(a,b,c):return Z if len({a,b,c})<3 else q.v(('G',a,*sorted((b,c))))
 def Q(a,b):return q.conj(E(a,b),-R(a,b))
 def Tag(i,a,v):return q.conj(R(i,a),-R(a,i),F(i,a,v))
 def tags(v):return [Tag(i,a,v) for i in sites for a in W if a!=i and a!=v]
 def Pa(v,a,b):return q.conj(F(a,b,v),Q(a,v),Q(b,v),Q(a,b),Q(b,a),E(v,a),E(v,b)) if len({v,a,b})==3 else Z
 for a in sites:q.exact([R(a,b) for b in P],4-len(out[a]))
 # Symmetry: sort the interchangeable saturated R-columns.
 for a,b in zip(P,P[1:]):
  for x in range(16):
   for y in range(x):
    q.add(*[-R(i,a) if x>>i&1 else R(i,a) for i in sites],*[-R(i,b) if y>>i&1 else R(i,b) for i in sites])
 for a,b in combinations(V,2):
  e=E(a,b);q.add(-R(a,b),e);q.add(-R(b,a),e)
  fs=[F(a,b,c) for c in V if c not in (a,b)]
  for f in fs:q.add(-f,e)
  q.max(fs,2);q.min(fs,2,q.disj(R(a,b),R(b,a)))
  for c in V:
   if c not in W:
    q.add(-Tag(a,b,c));q.add(-Tag(b,a,c))
 for a in V:
  vs=[b for b in V if b!=a]
  for b,c in combinations(vs,2):
   g=G(a,b,c);f,h=F(a,b,c),F(a,c,b)
   q.add(-g,Q(a,b));q.add(-g,Q(a,c));q.add(-g,f,h);q.add(-g,-f,-h)
   q.add(-Q(a,b),-f,g);q.add(-Q(a,c),-h,g)
   q.add(-R(a,b),-R(a,c),f,h)
   if a in sites and not out[a]:q.add(-R(a,b),-R(a,c),-f,-h)
  for b,c,d in combinations(vs,3):
   x,y,z=G(a,b,c),G(a,b,d),G(a,c,d)
   q.add(-x,-y,z);q.add(-x,-z,y);q.add(-y,-z,x)
  for b in vs:
   gs=[G(a,b,c) for c in vs if c!=b];q.max(gs,4)
   ins=[q.conj(G(a,b,c),F(a,c,b)) for c in vs if c!=b]
   outs=[F(a,b,c) for c in vs if c!=b];q.max(ins,2)
   gt=q.thresholds(gs,4);it=q.thresholds(ins,2);ot=q.thresholds(outs,2)
   for k in (3,4):q.add(-gt[k],it[k-2]);q.add(-gt[k],ot[k-2])
  if a in sites:
   for b in vs:q.add(-R(a,b),*[q.conj(R(a,c),F(a,c,b)) for c in vs if c!=b])
 # Mutual row intersection must be hit by the mutual edge (A127).
 for a,b in mutual:
  for v in P:q.add(-R(a,v),-R(b,v),F(a,b,v))
 odd={a:q.v(('odd',a)) for a in W};q.min(list(odd.values()),6)
 deg={}
 for a in W:
  d=deg[a]=q.thresholds(tags(a),9)
  q.add(d[2]);q.add(-odd[a],d[4]);q.add(-d[9])
  for k in (3,5,7):q.add(-d[k],d[k+1])
  if B or n==6:
   q.add(-d[5]);q.add(odd[a],-d[3])
  if a in sites:
   b=sum((a,j) in arcs for j in inc[a]);h=len(inc[a])-b
   if (h,b) in ((0,1),(3,0),(0,2),(1,2),(0,3)):q.add(d[4])
 # Clean and eligible near-clean mark selections. Restore mutual zero
 # memberships only in c_v; actual marked slots still count in u_v.
 marks={}
 for i in sites:
  if len(out[i])==0:elig=T
  elif len(out[i])==1 and (out[i][0],i) not in arcs:
   j=out[i][0];js=[q.conj(R(i,a),F(i,a,j)) for a in P]
   ds=q.thresholds(js,2);elig=q.conj(ds[1],-ds[2])
  else:elig=Z
  ms=[]
  for v in P:
   m=q.v(('mark',i,v));marks[i,v]=m;ms.append(m)
   q.add(-m,elig);q.add(-m,R(i,v))
   high=[]
   for a in W:
    if a in (i,v):continue
    outs=[q.conj(R(i,b),F(i,a,b)) for b in W if b not in (i,a)]
    hi=q.conj(R(i,a),-R(a,i),F(i,a,v),q.thresholds(outs,2)[2]);high.append(hi)
   q.min(high,2,m)
  q.exact(ms,1,elig)
 for v in P:
  mt=q.thresholds([marks[i,v] for i in sites],4);d=deg[v]
  zero=[q.conj(R(i,v),-q.disj(*[Tag(i,a,v) for a in W if a not in (i,v)])) for i in sites]
  ct=q.thresholds(tags(v)+zero,12)
  for k in range(1,5):q.add(-mt[k],d[2*k]);q.add(-mt[k],-odd[v],ct[4+2*k])
 if level>=1:
  # Represented paired graph constraints, A48 exact two-step theorem.
  for v in V:
   vs=[a for a in V if a!=v]
   for a in vs:
    ps=[Pa(v,a,b) for b in vs if b!=a]
    ts=[Tag(i,a,v) for i in sites if i not in (a,v)]
    q.max(ps+ts,2)
    gg=[G(a,v,b) for b in vs if b!=a]
    q.min(ps+ts,2,q.thresholds(gg,4)[4])
   for a,b in combinations(vs,2):
    p=Pa(v,a,b);q.add(-p,-F(v,a,b));q.add(-p,-F(v,b,a))
   for a,b,c in combinations(vs,3):q.add(-Pa(v,a,b),-Pa(v,b,c),-Pa(v,a,c))
   for a,b,c,d in combinations(vs,4):
    for x,y,z in ((b,c,d),(b,d,c),(c,b,d)):
     q.add(-Pa(v,a,x),-Pa(v,x,y),-Pa(v,y,z),-Pa(v,z,a))
   for b in vs:
    for a,c in combinations([x for x in vs if x!=b],2):
     p=q.conj(Pa(v,a,b),Pa(v,b,c));f=F(a,b,c);h=F(b,c,a)
     q.add(-p,f,h);q.add(-p,-f,-h)
     for x,y,fl in ((a,c,f),(c,a,h)):
      o=F(v,x,y);t=Tag(y,x,v);g=q.conj(p,fl)
      q.add(-g,o,t);q.add(-g,-o,-t);q.add(-g,-F(v,y,x))
      for z in vs:
       if z not in (x,b):q.add(-g,-t,-Pa(v,x,z))
 if level>=3:
  # New internal-tag two-path parity closure at exposed saturated centers.
  for v in P:
   internal=q.conj(*[-q.conj(Tag(i,a,v),-R(i,v)) for i in sites for a in W if a not in (i,v)])
   gate=q.conj(odd[v],deg[v][4],-deg[v][5],internal)
   sources={a:q.disj(*[Tag(i,a,v) for i in sites if i not in (v,a)]) for a in W if a!=v}
   for a,b in combinations(sources,2):
    p=q.conj(gate,sources[a],sources[b],Pa(v,a,b))
    for c,d in combinations([x for x in sources if x not in (a,b)],2):
     g=q.conj(p,sources[c],sources[d])
     q.add(-g,-G(v,a,c),-G(v,b,d));q.add(-g,-G(v,a,d),-G(v,b,c))
 return q,(R,E,F,G,Tag,odd,marks,deg,Pa,W,V)

def solve_case(mask,n,level,root,cadical,checker=None,limit=120,keep=False):
 q,aux=build(mask,n,level);dat=q.dimacs();root=Path(root);root.mkdir(exist_ok=True,parents=True)
 src=root/f'm{mask}n{n}l{level}.cnf';src.write_bytes(dat);proof=src.with_suffix('.lrat')
 args=[cadical,'-q',str(src)] if checker is None else [cadical,'-q','--lrat','--no-binary',str(src),str(proof)]
 rec={'mask':mask,'n':n,'level':level,'vars':len(q.ids),'clauses':len(q.cs),'cnf_sha256':hashlib.sha256(dat).hexdigest()}
 try:
  sol=subprocess.run(args,capture_output=True,text=True,timeout=limit)
 except subprocess.TimeoutExpired:
  rec['status']='TIMEOUT';return rec
 if sol.returncode==20:
  rec['status']='UNSAT'
  if checker:
   checked=subprocess.run([checker,str(src),str(proof)],capture_output=True,text=True,timeout=limit)
   if checked.returncode!=0 or 'PASS Lean Std.LRAT' not in checked.stdout:raise RuntimeError(checked.stdout+checked.stderr)
   rec.update(status='LEAN_UNSAT',check=checked.stdout.strip(),lrat_sha256=hashlib.sha256(proof.read_bytes()).hexdigest())
 elif sol.returncode==10:
  rec['status']='SAT_RELAXATION'
  vals={int(t) for ln in sol.stdout.splitlines() if ln.startswith('v ') for t in ln[2:].split() if int(t)>0}
  model=[k for k,x in q.ids.items() if x in vals and k[0] in ('R','E','F','G','odd','mark')]
  src.with_suffix('.model.json').write_text(json.dumps(model,separators=(',',':'))+'\n')
 else:rec.update(status='ERROR',code=sol.returncode,output=sol.stdout[-200:]+sol.stderr[-200:])
 if not keep and rec['status'] in ('UNSAT','LEAN_UNSAT'):
  src.unlink();proof.unlink(missing_ok=True)
 return rec

def main():
 p=argparse.ArgumentParser();p.add_argument('--root',default='sparse18-out');p.add_argument('--cadical',default='cadical');p.add_argument('--checker');p.add_argument('--masks',default=','.join(map(str,MASKS)));p.add_argument('--level',type=int,default=-1);p.add_argument('--support',default='4,5,6');p.add_argument('--limit',type=int,default=120);p.add_argument('--workers',type=int,default=1);p.add_argument('--keep',action='store_true');a=p.parse_args()
 cases=[(m,n) for m in map(int,a.masks.split(',')) for n in map(int,a.support.split(',')) if n<=6-2*sum(m>>k&1 and m>>ARCS.index((j,i))&1 for k,(i,j) in enumerate(ARCS) if i<j)]
 assert len(cases)==len(set(cases))
 if a.masks==','.join(map(str,MASKS)) and a.support=='4,5,6':assert len(cases)==58
 def job(z):
  level=a.level if a.level>=0 else (3 if z==(674,6) else 0)
  return solve_case(*z,level,a.root,a.cadical,a.checker,a.limit,a.keep)
 with concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as ex:
  rs=[]
  for x in ex.map(job,cases):print(json.dumps(x,sort_keys=True),flush=True);rs.append(x)
 Path(a.root,'manifest.json').write_text(json.dumps(rs,sort_keys=True,separators=(',',':'))+'\n')
 if a.checker:
  assert all(x['status']=='LEAN_UNSAT' for x in rs)
  print('All',len(rs),'cases PASS Lean Std.LRAT')
if __name__=='__main__':main()
