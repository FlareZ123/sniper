#!/usr/bin/env python3
"""Exact replay of range-tilted horizontal branch certificates (A89).
Run with assertions enabled. SciPy only proposes rational nonnegative weights.
--certificate accepts a literal JSONL replay; --write-certificate emits one.
"""
from fractions import Fraction as F
from pathlib import Path
from collections import Counter
from global_skeleton98 import Model
from midpoint98 import MidBox as OriginalMidBox
import argparse,base64,bz2,hashlib,json,zlib
Q=10**10

class RangeBox(OriginalMidBox):
 def __init__(self,m,A):
  super().__init__(m,A)
  sh=[(F(0),F(0))]+[(a,b) for g,o,a,b in A]
  self.R=max([F(0)]+[self.s[i]-self.s[j]+min(m.D,bj-ai) for i,(ai,bi) in enumerate(sh) for j,(aj,bj) in enumerate(sh) if i!=j])
  assert 0<=self.R<=2*self.rad
  Wmin=max(F(1),1+max(a for a,b in sh)-min(b for a,b in sh),self.X[-1]-self.X[0]-self.R)
  self.H=m.M/Wmin;self.penalty=self.R*self.H;self.B=m.M+self.rad*self.H;self.target=m.target+self.penalty
 def dual(self,w):
  res=[Q*k for k in self.c];val=F(0);prev=-1
  for i,v in w:
   assert type(i) is int and type(v) is int and prev<i<len(self.rows) and v>0;prev=i;d,b=self.rows[i];val-=v*b
   for j,k in d:res[j]+=v*k
  return (val-self.B*sum(abs(r) for r in res))/Q-self.penalty
 def solve(self):
  import numpy as np
  from scipy.optimize import linprog
  from scipy.sparse import csr_matrix
  ii=[];vv=[];ptr=[0];rhs=[]
  for d,b in self.rows:ii.extend(j for j,k in d);vv.extend(float(k) for j,k in d);ptr.append(len(ii));rhs.append(float(b))
  r=linprog(np.array(self.c,float),A_ub=csr_matrix((np.array(vv),ii,ptr),shape=(len(self.rows),self.n)),b_ub=np.array(rhs),bounds=[(-float(self.B),float(self.B))]*self.n,method='highs')
  assert r.success,r.message
  return [(i,k) for i,v in enumerate(r.ineqlin.marginals) if v<0 and (k:=int(round(-float(v)*Q)))>0]

def decode(s):return zlib.decompress(base64.b64decode(s,validate=True))
def sha(s):return hashlib.sha256(s).hexdigest()

def reconstruct(data,base,m):
 if 'tree' in data:raw=decode(data['tree'])
 else:
  old=decode(base['tree']);assert sha(old)==data['base_sha256']==base['sha256']
  delta=(bz2.decompress(base64.b64decode(data['leaf_replacements'],validate=True)) if data.get('replacement_codec')=='bz2' else decode(data['leaf_replacements']));assert sha(delta)==data['replacement_sha256'];i=0;out=bytearray()
  def replacement():
   nonlocal i
   assert i<len(delta);t=delta[i];i+=1;out.append(t)
   if t in (0,63):return
   for _ in range(2 if t<64 else len(m.arrays[t-64])):replacement()
  for t in old:
   if t in (0,63):replacement()
   else:out.append(t)
  assert i==len(delta);raw=bytes(out)
 assert len(raw)==data['nodes'] and sha(raw)==data['sha256'];return raw

def verify(data,base,certificate=None,write_certificate=None,part=0,parts=1):
 T=F(data['target']);assert F(1,4)<T<F(1,2) and 0<=part<parts and F(data['norm'])==T
 assert not (write_certificate and (certificate or parts!=1))
 m=Model(T);raw=reconstruct(data,base,m);stack=[((),'')];low=F(4);leaves=checked=depth=0;kinds=Counter()
 f=open(certificate) if certificate else None;out=open(write_certificate,'w') if write_certificate else None
 for tok in raw:
  assert stack;A,path=stack.pop();A=m.restrict(A);depth=max(depth,len(path));record=json.loads(next(f)) if f else None
  if record is not None:assert record[:2]==[path,tok]
  if A is None:assert tok==63;kinds['empty']+=1
  elif tok==0:
   assert A;idx=leaves;leaves+=1
   if idx%parts!=part:continue
   b=RangeBox(m,A);w=record[2] if record is not None else b.solve();lb=b.dual(w);assert lb>=T,(path,lb);low=min(low,lb);checked+=1
   if out:out.write(json.dumps([path,tok,w])+'\n')
   continue
  else:
   assert tok!=63;k,p=('add',tok-64) if tok>=64 else ('split',tok-1);kinds[k]+=1;stack.extend(reversed([(c,path+str(i)) for i,c in enumerate(m.children(A,k,p))]))
  if out:out.write(json.dumps([path,tok])+'\n')
 assert not stack and leaves==data['leaves'] and checked==(leaves+parts-1-part)//parts
 if f:assert not f.read().strip();f.close()
 if out:out.close()
 print('EXACT RANGE PASS',part,parts,len(raw),leaves,checked,'depth',depth,'minimum',low,float(low),dict(kinds),flush=True);return low

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('fixture',nargs='?',default=str(Path(__file__).with_name('global365_range89.json')));p.add_argument('--base',default=str(Path(__file__).with_name('global3625_skeleton.json')));p.add_argument('--certificate');p.add_argument('--write-certificate');p.add_argument('--part',type=int,default=0);p.add_argument('--parts',type=int,default=1);a=p.parse_args();verify(json.loads(Path(a.fixture).read_text()),json.loads(Path(a.base).read_text()),a.certificate,a.write_certificate,a.part,a.parts)
