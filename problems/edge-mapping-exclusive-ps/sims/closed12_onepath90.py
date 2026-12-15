#!/usr/bin/env python3
"""Necessary closed q12 one-path projection, four sites, three unit rows.
Adapted from A122 closed12_onepath122.py, with exact four-site charge.
"""
from pure12_four90 import CNF as BaseCNF
from itertools import combinations
from pathlib import Path
import subprocess, argparse, json, hashlib, concurrent.futures
class CNF(BaseCNF):
 def __init__(self):super().__init__();self.true=self.T
 def v(self,k):return self.var(k)
 def max(self,xs,k,gate=None):
  if len(xs)>k:self.add(-gate if gate else -self.T,-self.thresholds(xs,k+1)[k+1])
 def min(self,xs,k,gate=None):self.add(-gate if gate else -self.T,self.thresholds(xs,k)[k])
 def exact(self,xs,k,gate=None):
  t=self.thresholds(xs,k+1);self.add(-gate if gate else -self.T,t[k]);self.add(-gate if gate else -self.T,-t[k+1])
SHAPES=((1,11,0),(2,10,0),(3,9,0),(4,8,0),(5,7,0),(6,6,0),(12,0,0),(2,0,2))

def build(shape,level=1):
 l,m,mixed=shape;assert l+m+5*mixed==12
 y=12;R=range(12);V=range(13);P=tuple(range(l));c=CNF();T=c.true;Z=-T
 D={i:c.v(('site4',i)) for i in R};D[y]=T
 c.exact([D[i] for i in R],3)
 def E(i,j):return Z if i==j else T if y in (i,j) else c.v(('E',*sorted((i,j))))
 def F(i,j,k):return Z if len({i,j,k})<3 else c.v(('F',*sorted((i,j)),k))
 def Q(i,j):
  if i==j or i==y:return Z
  if j==y:return T
  return c.v(('Q',i,j))
 def Res(i,j):return c.conj(E(i,j),-Q(i,j))
 def G(i,j,k):return Z if len({i,j,k})<3 or i==y else c.v(('G',i,*sorted((j,k))))
 def Tag(i,a,v):return c.conj(Res(i,a),Q(a,i),F(i,a,v))
 def Pa(v,a,b):return c.conj(F(a,b,v),Q(a,v),Q(b,v),Q(a,b),Q(b,a),E(v,a),E(v,b)) if len({v,a,b})==3 else Z
 odd={i:c.v(('odd',i)) for i in R};odd[y]=T
 c.exact([c.conj(-D[i],odd[i]) for i in R],4)
 for i in R:c.add(-D[i],odd[i])
 # Exact residual incidence and image support. All actual tags at all
 # recipients and all residual leaves are in W=R_y union {y} in this branch.
 for i,j in combinations(V,2):
  e=E(i,j);c.add(-Q(i,j),e);c.add(-Q(j,i),e);c.add(-e,Q(i,j),Q(j,i))
  c.add(-e,D[i],Q(i,j));c.add(-e,D[j],Q(j,i))
  fs=[F(i,j,k) for k in V if k not in (i,j)]
  c.max(fs,2);c.min(fs,2,c.disj(Res(i,j),Res(j,i)))
  for f in fs:c.add(-f,e)
 for i in R:
  vs=[j for j in V if j!=i]
  c.exact([Res(i,j) for j in vs],4,D[i])
  for j,k in combinations(vs,2):
   g=G(i,j,k);f=F(i,j,k);h=F(i,k,j)
   c.add(-g,Q(i,j));c.add(-g,Q(i,k));c.add(-g,f,h);c.add(-g,-f,-h)
   c.add(-Q(i,j),-f,g);c.add(-Q(i,k),-h,g)
   c.add(-D[i],-Res(i,j),-Res(i,k),f,h)
  for j,k,a in combinations(vs,3):
   x,y0,z=G(i,j,k),G(i,j,a),G(i,k,a)
   c.add(-x,-y0,z);c.add(-x,-z,y0);c.add(-y0,-z,x)
  for j in vs:
   gs=[G(i,j,k) for k in vs if k!=j];c.max(gs,4)
   ins=[c.conj(G(i,j,k),F(i,k,j)) for k in vs if k!=j]
   outs=[F(i,j,k) for k in vs if k!=j];c.max(ins,2)
   gt=c.thresholds(gs,4);it=c.thresholds(ins,2);ot=c.thresholds(outs,2)
   for a in (3,4):c.add(-gt[a],it[a-2]);c.add(-gt[a],ot[a-2])
  ext=[c.conj(Res(i,j),-Res(i,k),F(i,j,k)) for j in vs for k in vs if j!=k]
  rec=[c.conj(Res(i,j),Res(i,k),F(i,j,k),F(i,k,j)) for j,k in combinations(vs,2)]
  c.max(ext+rec,2,D[i])
 # Closure of the q12 row forces alpha(R_y)<=3 and every image slot inside.
 for i in R:c.exact([F(y,i,j) for j in R if i!=j],2)
 for U in combinations(R,4):c.add(*(F(y,i,j) for i in U for j in U if i!=j))
 for U in combinations(R,5):c.add(*[-c.disj(F(y,i,j),F(y,j,i)) for i,j in combinations(U,2)])
 # Exact charge: S=4,H=7,Q=24,B=0,n=9; four odd sat have u=6,
 # five even sat u=2, all three unit sites u=4, special site u=2.
 for v in V:
  ts=[Tag(i,a,v) for i in V for a in V if len({i,a,v})==3]
  if v==y:c.exact(ts,2);continue
  c.exact(ts,4,D[v]);c.exact(ts,6,c.conj(-D[v],odd[v]));c.exact(ts,2,c.conj(-D[v],-odd[v]))
 # All zero actual internal memberships are forbidden by Hall with B=0.
 for i in V:
  for v in V:
   if i!=v:c.add(-Res(i,v),*[Tag(i,a,v) for a in V if a not in (i,v)])
 # Known paired components at y. Pure path and pure cycle on represented
 # leaves; mixed orbits use two hidden regular neighbors per residual leaf.
 paired={frozenset((i,i+1)) for i in range(l-1)}
 cyc=tuple(range(l,l+m))
 if cyc:paired|={frozenset((i,cyc[(j+1)%m])) for j,i in enumerate(cyc)}
 mixedsets=[tuple(range(l+m+5*b,l+m+5*b+5)) for b in range(mixed)]
 mixedverts={i for U in mixedsets for i in U}
 for i,j in combinations(R,2):c.add(Pa(y,i,j) if frozenset((i,j)) in paired else -Pa(y,i,j))
 for i in R:
  tags=[Tag(j,i,y) for j in R if j!=i]
  deg=sum(i in e for e in paired)
  c.exact(tags,0 if i in mixedverts else 2-deg)
  for j in R:
   if i==j:continue
   extra=T if frozenset((i,j)) in paired else Tag(j,i,y)
   c.eq(G(i,y,j),c.disj(F(y,i,j),extra) if i not in mixedverts else F(y,i,j))
 # Monotone step-two path directions and exact anomaly alternative.
 dirs=[]
 for a,b,d in zip(P,P[1:],P[2:]):
  f=F(a,b,d);h=F(d,b,a);dirs.append(f);c.add(f,h);c.add(-f,-h)
  for x,z,flag in ((a,d,f),(d,a,h)):
   local=F(y,x,z);tag=Tag(z,x,y)
   c.add(-flag,local,tag);c.add(-flag,-local,-tag);c.add(-flag,-F(y,z,x))
   if x not in (P[0],P[-1]):c.add(-flag,-tag)
 for f,h in zip(dirs,dirs[1:]):c.add(f,-h) # forward prefix, backward suffix
 # Pure cycle formulas.
 if cyc:
  s={i:cyc[(j+1)%m] for j,i in enumerate(cyc)};pr={v:u for u,v in s.items()};r={i:s[s[i]] for i in cyc}
  for i in cyc:
   c.add(F(y,i,r[i]));c.add(F(i,s[i],y));c.add(F(i,s[i],r[i]));c.add(F(i,r[i],pr[i]))
   c.add(-F(y,i,s[i]));c.add(-F(y,i,pr[i]));c.add(-F(y,i,pr[pr[i]]))
   for j in R:
    if j in (i,r[i],pr[i]):continue
    x=F(y,i,j);c.eq(F(i,r[i],j),x);c.add(-x,F(i,j,pr[i]));c.add(-x,F(i,j,s[i]))
 # Mixed-cycle residual orbit formulas, with regular neighbors omitted.
 for U in mixedsets:
  s={i:U[(j+1)%5] for j,i in enumerate(U)};pr={v:u for u,v in s.items()}
  for i in U:
   r=s[i];c.add(F(y,i,r));c.add(-F(y,i,pr[i]))
   for j in R:
    if j in (i,r):continue
    x=F(y,i,j);c.eq(F(i,r,j),x)
    for k in V:
     if k not in (i,j):c.add(-x,-F(i,j,k))
 if level>=1:
  for v in V:
   vs=[a for a in V if a!=v]
   for a in vs:
    ps=[Pa(v,a,b) for b in vs if b!=a];ts=[Tag(i,a,v) for i in V if i not in (a,v)]
    c.max(ps+ts,2);gg=[G(a,v,b) for b in vs if b!=a];c.min(ps+ts,2,c.thresholds(gg,4)[4])
   for a,b in combinations(vs,2):
    p=Pa(v,a,b);c.add(-p,-F(v,a,b));c.add(-p,-F(v,b,a))
   for a,b,d in combinations(vs,3):c.add(-Pa(v,a,b),-Pa(v,b,d),-Pa(v,d,a))
   for a,b,d,e in combinations(vs,4):
    for x,z,w in ((b,d,e),(b,e,d),(d,b,e)):c.add(-Pa(v,a,x),-Pa(v,x,z),-Pa(v,z,w),-Pa(v,w,a))
   for b in vs:
    for a,d in combinations([x for x in vs if x!=b],2):
     p=c.conj(Pa(v,a,b),Pa(v,b,d));f=F(a,b,d);h=F(d,b,a);c.add(-p,f,h);c.add(-p,-f,-h)
     for x,z,fl in ((a,d,f),(d,a,h)):
      o=F(v,x,z);t=Tag(z,x,v);g=c.conj(p,fl);c.add(-g,o,t);c.add(-g,-o,-t);c.add(-g,-F(v,z,x))
      for w in vs:
       if w not in (x,b):c.add(-g,-t,-Pa(v,x,w))
 return c

def solve(shape,root,cadical,checker=None,timeout=300,level=1,keep=False):
 c=build(shape,level);dat=c.dimacs();root=Path(root);root.mkdir(exist_ok=True,parents=True)
 path=root/('closed'+ '-'.join(map(str,shape))+f'-l{level}.cnf');path.write_bytes(dat);proof=path.with_suffix('.lrat')
 args=[cadical,'-q',str(path)] if not checker else [cadical,'-q','--lrat','--no-binary',str(path),str(proof)]
 try:r=subprocess.run(args,capture_output=True,text=True,timeout=timeout)
 except subprocess.TimeoutExpired:return {'shape':shape,'status':'TIMEOUT','vars':len(c.ids),'clauses':len(c.cs)}
 rec={'shape':shape,'level':level,'vars':len(c.ids),'clauses':len(c.cs),'cnf_sha256':hashlib.sha256(dat).hexdigest(),'status':'ERROR'}
 if r.returncode==20:
  rec['status']='UNSAT'
  if checker:
   a=subprocess.run([checker,str(path),str(proof)],capture_output=True,text=True,timeout=timeout)
   assert a.returncode==0 and 'PASS Lean Std.LRAT' in a.stdout,(a.stdout,a.stderr)
   rec.update(status='LEAN_UNSAT',check=a.stdout.strip(),lrat_sha256=hashlib.sha256(proof.read_bytes()).hexdigest())
  if not keep:path.unlink();proof.unlink(missing_ok=True)
 elif r.returncode==10:
  rec['status']='SAT_RELAXATION'
  vals={int(t) for l in r.stdout.splitlines() if l.startswith('v ') for t in l[2:].split() if int(t)>0}
  path.with_suffix('.model.json').write_text(json.dumps([k for k,x in c.ids.items() if x in vals and k[0] in ('E','F','G','Q','odd','site4')],indent=2))
 else:rec.update(code=r.returncode,output=r.stdout[-500:]+r.stderr[-500:])
 return rec

def main():
 p=argparse.ArgumentParser();p.add_argument('--root',default='closed12-out');p.add_argument('--cadical',default='cadical');p.add_argument('--checker');p.add_argument('--timeout',type=int,default=300);p.add_argument('--workers',type=int,default=2);p.add_argument('--keep',action='store_true');p.add_argument('--shape',type=int,choices=range(8));p.add_argument('--level',type=int,choices=(0,1),default=1);a=p.parse_args()
 shapes=SHAPES if a.shape is None else [SHAPES[a.shape]]
 def job(s):return solve(s,a.root,a.cadical,a.checker,a.timeout,a.level,a.keep)
 out=[]
 with concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as e:
  for r in e.map(job,shapes):print(json.dumps(r,sort_keys=True),flush=True);out.append(r)
 Path(a.root,'manifest.json').write_text(json.dumps(out,indent=2)+'\n')
 if a.checker and any(r['status']!='LEAN_UNSAT' for r in out):raise SystemExit(1)
if __name__=='__main__':main()
