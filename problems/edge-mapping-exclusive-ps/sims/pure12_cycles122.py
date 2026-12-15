#!/usr/bin/env python3
"""Necessary pure residual-cycle projection of a q12 center.
Vertices 0..11 are the residual row, center y=12. Only represented flags,
actual regular groups, and cycle formulas; external secondary endpoints omitted.
Global mutual count is zero; every residual leaf belongs to a pure paired cycle.
"""
from itertools import combinations, permutations
from pathlib import Path
import subprocess, argparse, json, hashlib, concurrent.futures
class CNF:
 def __init__(self):self.ids={};self.cs=[];self.true=self.v(('true',));self.cs.append((self.true,))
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
 def eq(self,a,b):self.add(-a,b);self.add(a,-b)
 def thresholds(self,xs,k):
  prev=[self.true]+[-self.true]*k
  for x in xs:prev=[self.true]+[self.disj(prev[j],self.conj(x,prev[j-1])) for j in range(1,k+1)]
  return prev
 def max(self,xs,k,gate=None):
  if len(xs)<=k:return
  self.add(-gate if gate else -self.true,-self.thresholds(xs,k+1)[k+1])
 def min(self,xs,k,gate=None):self.add(-gate if gate else -self.true,self.thresholds(xs,k)[k])
 def exact(self,xs,k,gate=None):
  t=self.thresholds(xs,k+1);self.add(-gate if gate else -self.true,t[k]);self.add(-gate if gate else -self.true,-t[k+1])
 def dimacs(self):return (f'p cnf {len(self.ids)} {len(self.cs)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in self.cs)).encode()

def nexts(shape):
 N=sum(shape);s={};offset=0
 for size in shape:
  for i in range(size):s[offset+i]=offset+(i+1)%size
  offset+=size
 return s

def representatives(shape,nd=2):
 s=nexts(shape);N=len(s)
 # Rotations of each oriented cycle, and swap equal cycles. Do not use
 # reflection, because the fixed direction +2 is part of the formulas.
 if len(shape)==1:autom=[tuple((i+r)%N for i in range(N)) for r in range(N)]
 else:
  m=shape[0];assert shape==(m,m)
  autom=[]
  for a in range(m):
   for b in range(m):
    p=tuple((i+a)%m if i<m else m+(i-m+b)%m for i in range(N))
    autom.extend((p,tuple((x+m)%N for x in p)))
 return [d for d in combinations(range(N),nd) if d==min(tuple(sorted(p[i] for i in d)) for p in autom)]

def build(shape,deficient):
 N=sum(shape);y=N;R=range(N);V=range(N+1);c=CNF();T=c.true;Z=-T
 s=nexts(shape);pr={v:u for u,v in s.items()};r={i:s[s[i]] for i in R}
 def E(i,j):return Z if i==j else T if y in (i,j) else c.v(('E',*sorted((i,j))))
 def F(i,j,k):return Z if len({i,j,k})<3 else c.v(('F',*sorted((i,j)),k))
 def Q(i,j):
  if i==j or i==y:return Z
  if j==y:return T
  if i not in deficient:return E(i,j)
  return c.v(('Q',i,j))
 def G(i,j,k):return Z if len({i,j,k})<3 or i==y else c.v(('G',i,*sorted((j,k))))
 # Edges and regular group consistency.
 for i,j in combinations(V,2):
  e=E(i,j);c.add(-Q(i,j),e);c.add(-Q(j,i),e)
  # The entire global case has B=0, so no mutual-residual edge.
  c.add(-e,Q(i,j),Q(j,i))
  fs=[F(i,j,k) for k in V if k not in (i,j)]
  c.max(fs,2)
  for f in fs:c.add(-f,e)
 for i in R:
  vs=[j for j in V if j!=i]
  for j,k in combinations(vs,2):
   g=G(i,j,k);f=F(i,j,k);h=F(i,k,j)
   c.add(-g,Q(i,j));c.add(-g,Q(i,k));c.add(-g,f,h);c.add(-g,-f,-h)
   c.add(-Q(i,j),-f,g);c.add(-Q(i,k),-h,g)
  for j,k,l in combinations(vs,3):
   x,y0,z=G(i,j,k),G(i,j,l),G(i,k,l)
   c.add(-x,-y0,z);c.add(-x,-z,y0);c.add(-y0,-z,x)
  for j in vs:
   gs=[G(i,j,k) for k in vs if k!=j];c.max(gs,4)
   ins=[c.conj(G(i,j,k),F(i,k,j)) for k in vs if k!=j]
   outs=[F(i,j,k) for k in vs if k!=j];c.max(ins,2)
   gt=c.thresholds(gs,4);it=c.thresholds(ins,2);ot=c.thresholds(outs,2)
   for a in (3,4):c.add(-gt[a],it[a-2]);c.add(-gt[a],ot[a-2])
 # Exact paired-cycle orientation. The second image can be omitted from W.
 for i in R:
  c.add(F(y,i,r[i]))
  c.add(F(i,s[i],y));c.add(F(i,s[i],r[i]));c.add(F(i,r[i],pr[i]))
  c.add(-F(y,i,s[i]));c.add(-F(y,i,pr[i]));c.add(-F(y,i,pr[pr[i]]))
  # G(i,y,*) is exact on the represented support, including latent secondary.
  fixed={pr[i],s[i],r[i]}
  for j in R:
   if j==i:continue
   if j in fixed:c.add(G(i,y,j))
   else:c.eq(G(i,y,j),F(y,i,j))
  for j in R:
   if j in (i,r[i]):continue
   x=F(y,i,j)
   if j==pr[i]:continue # false already; avoid self images
   c.eq(F(i,r[i],j),x)
   # Need not use a conditional "absence" for other flags; two positives suffice.
   c.add(-x,F(i,j,pr[i]));c.add(-x,F(i,j,s[i]))
 # Cycle leaves have no unmatched slots at y, and the mutual count is zero.
 # Thus F(i,j,y) occurs precisely at paired cycle edges.
 for i,j in combinations(R,2):
  if s[i]==j or s[j]==i:c.add(F(i,j,y));c.add(Q(i,j));c.add(Q(j,i))
  else:c.add(-F(i,j,y))
 # Any independent four residual leaves have at most four cross slots, since
 # every one uses a mandatory internal red slot; they would extend through
 # every regular group, contradicting h_y=3.
 for U in combinations(R,4):
  if any(r[i]==j or r[j]==i for i,j in combinations(U,2)):continue
  c.add(*(F(y,i,j) for i in U for j in U if i!=j))
 # The residual graph has no K5 by maximal regular group removal.
 for U in combinations(R,5):c.add(*[-c.disj(F(y,i,j),F(y,j,i)) for i,j in combinations(U,2)])
 return c

def solve(shape,d,root,cadical,checker=None,timeout=600,keep=False):
 c=build(shape,d);data=c.dimacs();root=Path(root);root.mkdir(exist_ok=True,parents=True)
 path=root/('pure'+ '-'.join(map(str,shape))+'-d'+'-'.join(map(str,d))+'.cnf');path.write_bytes(data);proof=path.with_suffix('.lrat')
 args=[cadical,'-q',str(path)] if not checker else [cadical,'-q','--lrat','--no-binary',str(path),str(proof)]
 try:r=subprocess.run(args,capture_output=True,text=True,timeout=timeout)
 except subprocess.TimeoutExpired:return {'shape':shape,'deficient':d,'status':'TIMEOUT'}
 rec={'shape':shape,'deficient':d,'vars':len(c.ids),'clauses':len(c.cs),'cnf_sha256':hashlib.sha256(data).hexdigest(),'status':'ERROR'}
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
  path.with_suffix('.model.json').write_text(json.dumps([k for k,x in c.ids.items() if x in vals],indent=2))
 else:rec.update(code=r.returncode,output=r.stdout[-500:]+r.stderr[-500:])
 return rec

def main():
 p=argparse.ArgumentParser();p.add_argument('--root',default='pure12-out');p.add_argument('--cadical',default='cadical');p.add_argument('--checker');p.add_argument('--timeout',type=int,default=600);p.add_argument('--workers',type=int,default=2);p.add_argument('--keep',action='store_true');p.add_argument('--shape',choices=['12','6+6']);a=p.parse_args()
 shapes=[(12,),(6,6)] if not a.shape else [(12,) if a.shape=='12' else (6,6)]
 keys=[(s,d) for s in shapes for d in representatives(s)]
 def job(key):return solve(*key,a.root,a.cadical,a.checker,a.timeout,a.keep)
 out=[]
 with concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as e:
  for r in e.map(job,keys):print(json.dumps(r,sort_keys=True),flush=True);out.append(r)
 Path(a.root,'manifest.json').write_text(json.dumps(out,indent=2)+'\n')
 if a.checker and any(r['status']!='LEAN_UNSAT' for r in out):raise SystemExit(1)
if __name__=='__main__':main()
