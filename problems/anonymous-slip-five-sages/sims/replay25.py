#!/usr/bin/env python3
"""Independent exact marked-mask-20 core disjunction replay."""
from geometry107 import P,V,SV,VS,TV,FF,ACT,COL,PR,permutations,combinations,product,census,word
from pathlib import Path
import numpy as np
import argparse,base64,csv,hashlib,subprocess,zlib,sys
H2=[(a,b,2-a-b) for a in range(3) for b in range(3-a)]
MARKS=[TV[2],TV[4]]
WI=sorted({v for m in MARKS for s in VS[m] for v in SV[s][1:4] if v!=m})
class CNF:
 def __init__(self):self.n=0;self.cl=[];self.E={}
 def var(self):self.n+=1;return self.n
 def add(self,*args):
  a=tuple(dict.fromkeys(args));assert all(isinstance(x,int) and x for x in a)
  if not any(-x in a for x in a):self.cl.append(a)
 def one(self,x):
  self.add(*x)
  for a,b in combinations(x,2):self.add(-a,-b)
 def equal(self,a,b):self.add(-a,b);self.add(a,-b)
 def write(self,path):
  with open(path,'w') as f:
   print('p cnf',self.n,len(self.cl),file=f)
   for cl in self.cl:print(*cl,0,file=f)
 def x(self,v,c):return 3*v+c+1
 def eq(self,u,v):
  u,v=sorted((u,v));assert u!=v
  if (u,v) in self.E:return self.E[u,v]
  z=self.var();self.E[u,v]=z
  for c in range(3):
   x,y=self.x(u,c),self.x(v,c)
   self.add(-x,-y,z);self.add(-z,-x,y);self.add(-z,-y,x)
  return z
 def neqhist(self,A,B):
  a=tuple(v for v in A if v not in B);b=tuple(v for v in B if v not in A);assert len(a)==len(b) and a
  for p in permutations(b):self.add(*(-self.eq(u,v) for u,v in zip(a,p)))
 def hist2(self,s):
  a,b=SV[s][0],SV[s][4];z=[self.var() for h in H2];self.one(z)
  for c,d in product(range(3),repeat=2):
   i=H2.index(tuple(int(c==k)+int(d==k) for k in range(3)));self.add(-self.x(a,c),-self.x(b,d),z[i])
  return z
 def build(self,orbit):
  for v in V:self.one([self.var() for c in range(3)])
  if orbit>=0:
   digits=[(orbit//3**i)%3 for i in range(len(WI)-1,-1,-1)]
   assert sum(d*3**i for d,i in zip(digits,range(len(WI)-1,-1,-1)))==orbit
   for v,c in zip(WI,digits):self.add(self.x(v,c))
  EP=[self.hist2(s) for s in range(120)]
  for v in TV:
   ss=VS[v];a=ss[0]
   if v in MARKS:
    for t in ss[1:]:
     for i in range(6):self.equal(EP[a][i],EP[t][i])
    pairs=[tuple(u for u in SV[s][1:4] if u!=v) for s in ss]
    for A,B in combinations(pairs,2):self.neqhist(A,B)
   else:
    for i in range(6):self.add(*(-EP[s][i] for s in ss))
  for A,B in PR:self.neqhist(A,B)
  return self

def transform_rows(D,orbit):
 vs,A,C,bad,stab=[D[k] for k in ('vs','A','C','bad','stab')];wi=WI;ix={v:i for i,v in enumerate(vs)};wiix=[ix[v] for v in wi]
 weights=np.array([3**i for i in range(len(wi)-1,-1,-1)],dtype=np.uint64);fullweight=np.array([3**i for i in range(len(vs)-1,-1,-1)],dtype=np.uint64)
 C1=A[:,wiix]@weights
 for g in stab:
  for p in COL:C1=np.minimum(C1,np.array(p,dtype=np.uint8)[A[:,[ix[g[v]] for v in wi]]]@weights)
 assert len(np.unique(C1))==56
 ids=np.flatnonzero((C1==orbit)&~bad);assert len(ids)>0
 A0=A[ids];best=np.full(len(A0),np.iinfo(np.uint64).max,dtype=np.uint64);out=np.empty_like(A0)
 for g in stab:
  for p in COL:
   T=np.array(p,dtype=np.uint8)[A0[:,[ix[g[v]] for v in vs]]]
   c=T[:,wiix]@weights;f=T@fullweight;choose=(c==orbit)&(f<best);best[choose]=f[choose];out[choose]=T[choose]
 assert np.all(best<np.iinfo(np.uint64).max) and len(np.unique(best))==len(best)
 assert (out[:,wiix]==out[0,wiix]).all()
 norm=out@fullweight
 for g in stab:
  for p in COL:norm=np.minimum(norm,np.array(p,dtype=np.uint8)[out[:,[ix[g[v]] for v in vs]]]@fullweight)
 assert np.array_equal(norm,C[ids])
 return list(vs),out,ids

def disjunction(base,words,out):
 lines=Path(base).read_text().splitlines();_,_,n,m=lines[0].split();n=int(n);m=int(m);clauses=[];sel=[]
 for w in words:
  assert len(w)==100 and set(w)<=set('012-')
  n+=1;sel.append(n);clauses.extend(f'{-n} {3*v+int(c)+1} 0' for v,c in enumerate(w) if c!='-')
 assert sel;clauses.append(' '.join(map(str,sel))+' 0');Path(out).write_text(f'p cnf {n} {m+len(clauses)}\n'+'\n'.join(lines[1:]+clauses)+'\n')

def sha(data):return hashlib.sha256(data).hexdigest()
def main():
 p=argparse.ArgumentParser();p.add_argument('orbit',type=int);p.add_argument('--data',type=Path,required=True);p.add_argument('--out',type=Path,default=Path('replay25'));p.add_argument('--replay',action='store_true');p.add_argument('--cadical',default='cadical');p.add_argument('--checker',default='./check');p.add_argument('--frontier',type=Path);a=p.parse_args();a.out.mkdir(exist_ok=True,parents=True)
 if not Path('anchor.npz').exists():
  vs,A,C,bad,stab=census();np.savez('anchor.npz',vs=vs,A=A,C=C,bad=bad,stab=stab)
 D=np.load('anchor.npz');assert len(D['A'])==146916 and int(D['bad'].sum())==49241
 vs,R,ids=transform_rows(D,a.orbit);W=[word(vs,r) for r in R];W=np.array([list(w) for w in W]);M=(a.data/f'{a.orbit}.csv');receipts=list(csv.DictReader(M.open()));raw=zlib.decompress(base64.b64decode((a.data/f'{a.orbit}.b64').read_text()));cores=raw.decode().splitlines();assert sum(int(r['n']) for r in receipts)==len(cores)
 q=CNF().build(a.orbit);base=a.out/'base.cnf';q.write(base);offset=0;cov=np.zeros(len(ids),bool);actions=0
 for r in receipts:
  n=int(r['n']);C=cores[offset:offset+n];offset+=n;c=np.array([list(w) for w in C]);cov|=((c[:,None,:]=='-')|(c[:,None,:]==W[None,:,:])).all(axis=-1).any(axis=0)
  f=a.out/(r['batch']+'.cnf');lrat=f.with_suffix('.lrat');disjunction(base,C,f);assert sha(f.read_bytes())==r['cnf_sha256'];actions+=int(r['actions'])
  if a.replay:
   with (a.out/(r['batch']+'.log')).open('wb') as log:
    assert subprocess.run([a.cadical,'--lrat','--binary',str(f),str(lrat)],stdout=log,stderr=subprocess.STDOUT).returncode==20
   ret=subprocess.run([a.checker,str(f),str(lrat)],capture_output=True,text=True);assert ret.returncode==0 and 'PASS' in ret.stdout,ret.stdout
   lrat.unlink()
  f.unlink()
 assert cov.all(),f'{cov.sum()}/{len(ids)} covered';print('CLOSED',a.orbit,'anchors',len(ids),'cores',len(cores),'batches',len(receipts),'checked actions recorded',actions,'core sha',sha(raw),'replayed',a.replay)
 if a.frontier:
  old={int(s.split()[0]) for s in a.frontier.read_text().splitlines()};gain=len(old.intersection(map(int,ids)));print('INTERSECTION with supplied residual frontier',gain)
if __name__=='__main__':main()
