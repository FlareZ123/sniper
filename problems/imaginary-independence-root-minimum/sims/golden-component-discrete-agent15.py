#!/usr/bin/env python3
"""Discrete exact outer residue palettes and degree-box certificates.
Run in the extracted first Agent15 component archive. The ledger contains
only branch structure; --verify reads independently checkable exact rays."""
from marked import Marked,graphs,omegas
from multipart_fixedq import power,term,lin,one
from itertools import combinations
from functools import lru_cache
import json,sys,base64,zlib
from pathlib import Path
LEDGER=json.loads(zlib.decompress(base64.b64decode("eNrt2j1u20AQBeC7qH7Fzsz+uswJ0gsqnMRAOgeBCwNB7p63SmhKFknLSuRIxjTEarWkyMdvhyDF9Y/Vt9uHr6ub9Xr1YYUCQdhssPp0/9j7AtoGXObtcrddt8u00y8z/fvjue2P3DKHQ2GISMj82YoGYadAFGKQCEmQDOEuVUiDBijXUahBIzRBM7RAK7TBAkxg3KTBIizBMqzAKqwhBkRBVET+YkRMiBmxIFbEhsT9EiRFMiTuUELKSAWpIjVkHoEgK7IhR2Tub0YuyBW5oQQUQVEUQ4koCYWHU1AqSkPlcQuqohpqRE2oGZVHW1EbGhMSNEUztIiW0DJaQWMYPQ3GEZhHYCCBiQRGEphJYCiBqQTGEjhuGxvH9eB6cj26nl0Pr6fX42N+wgBFe74cxwyFIQpTFMYozFEYpDBJYZTCLMX6ieA4xinMUxioMFFhpMJMhaEKUxXGKrGfMY5jssJohdkKw5VIAqu7x4fvtzznbH6+/3K3urGfOGTX+fS2HUFwmprO0nSCTvCVBId2fpHjFDtxjs7xXByHdj/MV9vURbNu023+O5vDh0OncrJT9RrqTs/o9OkLkt1Dq39RXId1g6N1tOdG+/SBqqYA68mAxauuA35bwENbJzHbH5DqmB3zdWEeV3gOW59gm1dph33NsGUHtu1UbIftsM8GO5z8D1Y46N9tl+0yOjtnd1Om2I1VcOmxrCwQlIl+J+gETyJ4zD9YOlsRxTk6x3NxnLv5GR5OLdFUr5RO821ojv37TO2ICvr7Pt6ZOtM3ZTr3FtUU2edvUZlXVif7f8mOD5Wm+crCQyLn63wviO/QTpOUdacS71MWp+yUL5fy0C6vYq17FVqctbO+XNbjeH2RuE4SV6/cTvxaiM++8Xjo3WZK+rz34N7d+wV7n3tZ0nbq+2n2xWu9278a++MKU/PAjroGqM8DnwfvaB6MO2QLc8IW5oT5tcHnxLudE3Nvd8bF64TPCZ8Tx8+JzS/IMk5R")))
def plus(*v):return tuple(map(sum,zip(*v)))
@lru_cache(None)
def palette(r,m):
 if m==0:return [(0,0,0,0)]
 if m==1:return sorted({term(1,a)for a in range(r)})
 assert m==2
 P=set()
 for a in range(r):
  for b in range(a+1):
   z=plus(term(1,a),term(1,b));P.add(z)
   for k in range(max(0,a+b-r),min(a,b,r-2)+1):P.add(plus(z,term(2,k)))
 return sorted(P)
def neighbors(d,code):
 N=[0]*d
 for j,(i,k) in enumerate(combinations(range(d),2)):
  if code>>j&1:N[i]|=1<<k;N[k]|=1<<i
 return N
def components(d,code):
 N=neighbors(d,code);unseen=(1<<d)-1;out=[]
 while unseen:
  s=unseen&-unseen;old=0
  while old!=s:
   old=s
   for i in range(d):
    if s>>i&1:s|=N[i]
  out.append(s);unseen^=s
 return out
def twins(d,code):
 N=neighbors(d,code);groups=[]
 for i in range(d):
  for g in groups:
   j=g[0]
   if N[i]&~(1<<j)==N[j]&~(1<<i):g.append(i);break
  else:groups.append([i])
 return groups
class Discrete(Marked):
 def __init__(self,r,q,d,code,m,cuts=2):
  self.r=r;self.m=m;self.smax=m;self.blocks=None;self.qcap=q;self.names=[];self.ub=[];self.idx={};self.rows=[];self.rhs=[];self.root=[{} for _ in range(4)];self.budget={};self.types=[]
  self.addmain(q,d,code,cuts);self.P=palette(r,m);self.outer=[self.new(('Louter',i),1)for i in range(len(self.P))];self.eq({j:1 for j in self.outer},1)
  for i in range(4):
   for j,p in zip(self.outer,self.P):
    if p[i]:self.root[i][j]=p[i]
   self.eq(self.root[i],-power(r)[i])
  for A in components(d,code):
   self.le({self.idx['Y',1<<i,0,0]:1 for i in range(d)if A>>i&1},A.bit_count()-1)
  for g in twins(d,code):
   for a,b in zip(g,g[1:]):
    for k in range(1,r):self.le(lin((1,{self.idx['X',1<<b,0,j]:1 for j in range(k,r)}),(-1,{self.idx['X',1<<a,0,j]:1 for j in range(k,r)})))
  self.om=omegas(d,code)[1];self.degvars=[]
  for A in range(1,1<<d):
   for side,cap in [('X',r-self.om[A]),('Y',q-self.om[A])]:
    self.degvars.append((side,A,tuple(self.idx[side,A,0,k] for k in range(cap+1))))
  self.base_rows=len(self.rows)
 def setnode(self,box,P,extra=()):
  del self.rows[self.base_rows:];del self.rhs[self.base_rows:]
  for (side,A,js),(lo,hi)in zip(self.degvars,box):
   if lo or hi<len(js)-1:self.eq({js[k]:1 for k in range(lo,hi+1)},1)
  if len(P)<len(self.P):self.eq({self.outer[i]:1 for i in P},1)
  for j,lo,hi in extra:
   if lo:self.le({j:-1},-lo)
   if hi<self.ub[j]:self.le({j:1},hi)
def replay(r,d,code,path,verify=False,ledger=None):
 M=Discrete(r,7,d,code,22-r-7-d)
 if verify:D=[json.loads(l)for l in open(path)]
 elif ledger:D=json.load(open(ledger))
 else:
  assert (r,d)==(10,3) and code in (3,7)
  D=[v for v in LEDGER if v['code']==code]
 seen={};gaps=[]
 root=(tuple((0,len(js)-1)for side,A,js in M.degvars),tuple(range(len(M.P))),())
 for rec in D:
  p=tuple(map(tuple,rec['path']));assert p not in seen;seen[p]=rec
 f=None if verify else open(path,'w')
 def rec(p,box,P,extra):
  if p in seen:
   v=seen.pop(p);assert tuple(map(tuple,v['box']))==box and tuple(v['P'])==P and tuple(map(tuple,v['extra']))==extra
   M.setnode(box,P,extra)
   if verify:
    w=[0]*len(M.rows)
    for i,a in v['w']:assert not w[i]and type(a)==int and a>0;w[i]=a
   else:
    status,w,x=M.propose(120);assert w is not None,(p,status)
    f.write(json.dumps({**v,'w':[(i,a)for i,a in enumerate(w)if a]})+'\n');f.flush()
   gap=M.check(w);assert gap>0;gaps.append(gap);print('PASS',r,d,code,len(gaps),gap,flush=True);return
  moves={k[len(p)][:3]for k in seen if len(k)>len(p)and k[:len(p)]==p};assert len(moves)==1,(p,moves)
  kind,i,mid=next(iter(moves))
  if kind=='P':assert 0<mid<len(P);children=[(box,P[:mid],extra),(box,P[mid:],extra)]
  elif kind=='B':
   lo,hi=box[i];assert lo<=mid<hi;a=list(box);b=list(box);a[i]=(lo,mid);b[i]=(mid+1,hi);children=[(tuple(a),P,extra),(tuple(b),P,extra)]
  else:
   assert kind=='E';E={j:(lo,hi)for j,lo,hi in extra};lo,hi=E.get(i,(0,M.ub[i]));assert lo<=mid<hi;a=E.copy();b=E.copy();a[i]=(lo,mid);b[i]=(mid+1,hi);children=[(box,P,tuple((j,l,h)for j,(l,h)in sorted(a.items()))),(box,P,tuple((j,l,h)for j,(l,h)in sorted(b.items())))]
  for k,(b,p0,e)in enumerate(children):rec(p+((kind,i,mid,k),),b,p0,e)
 rec((),*root);assert not seen
 if f:f.close()
 print('ALL EXACT PASS',r,d,code,len(gaps),min(gaps),flush=True)
if __name__=='__main__':
 r,d,c=map(int,sys.argv[1:4]);replay(r,d,c,sys.argv[4],'--verify'in sys.argv,sys.argv[sys.argv.index('--ledger')+1] if '--ledger'in sys.argv else None)
