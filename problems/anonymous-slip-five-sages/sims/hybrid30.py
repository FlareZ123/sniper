#!/usr/bin/env python3
"""Hybrid anchored CNF: exact multiset matching clauses and anchor tables."""
from endpoint_offset30 import CNF,gettrades
from endpoint_roots30 import *
from anchor_root import class_ep
from itertools import combinations_with_replacement
import argparse
class Hybrid(CNF):
 def __init__(self):super().__init__();self.eqcache={};self.epcache={};self.true=self.var();self.add(self.true)
 def eqlit(self,a,b):
  if a==b:return self.true
  a,b=sorted((a,b));key=(a,b)
  if key in self.eqcache:return self.eqcache[key]
  z=self.var();self.eqcache[key]=z
  for c in range(3):self.add(-self.X[a][c],-self.X[b][c],z);self.add(-z,-self.X[a][c],self.X[b][c]);self.add(-z,-self.X[b][c],self.X[a][c])
  return z
 def neqhist(self,a,b):
  sa,sb=set(a),set(b);aa=sorted(sa-sb);bb=sorted(sb-sa);assert len(aa)==len(bb)
  for p in permutations(bb):self.add(*(-self.eqlit(u,v) for u,v in zip(aa,p)))
 def eqpair(self,a,b):
  a,b=tuple(sorted(a)),tuple(sorted(b));key=tuple(sorted((a,b)))
  if key in self.epcache:return self.epcache[key]
  x,y=a;z,w=b;p,q,r,s=self.eqlit(x,z),self.eqlit(y,w),self.eqlit(x,w),self.eqlit(y,z)
  h=self.var();self.epcache[key]=h;self.add(-p,-q,h);self.add(-r,-s,h)
  for u in (p,q):
   for v in (r,s):self.add(-h,u,v)
  return h
 def table(self,vs,rows):
  rows=sorted(set(rows));assert rows and all(len(r)==len(vs) for r in rows)
  Z=self.vars(len(rows));self.one(Z)
  for z,w in zip(Z,rows):
   for v,c in zip(vs,w):self.add(-z,self.X[v][c])
  for j,v in enumerate(vs):
   for c in range(3):self.add(-self.X[v][c],*(z for z,w in zip(Z,rows) if w[j]==c))
  return Z

def gen(rep,cube,out,encoding='hybrid',root=None,pure=None,pruned=False,flow=0):
 F=Hybrid();F.X=[F.vars(3) for _ in V];X=F.X
 for x in X:F.one(x)
 qq=[Q[i] for i in range(60) if masks[rep]>>i&1];vv,cc,raw=cubes(*[i for i in range(60) if masks[rep]>>i&1]);fixed=dict(zip(vv,cc[cube]));
 for v,c in fixed.items():F.add(X[v][c])
 # The anchor front is the union of all views of all 12 anchored seats.
 front=sorted({v for q in qq for s in VS[q] for v in S[s]});rows=[];valid_ids=[]
 keep_ids=None
 if pruned:keep_ids={int(l.split()[1]) for l in open(f'anchorsurvive{rep}-2.txt')}
 for i,l in enumerate(open(f'anchored{rep}.txt')):
  a=list(map(int,l.split()));k,n=a[0],a[3];d=dict(zip(a[4:4+2*n:2],a[5:4+2*n:2]));assert set(d)==set(front)
  if k!=cube or root is not None and i!=root or keep_ids is not None and i not in keep_ids:continue
  e=class_ep(qq[0])[0];is_pure=d[e[0]]==d[e[1]]
  if pure is not None and pure!=is_pure:continue
  rows.append(tuple(d[v] for v in front));valid_ids.append(i)
 if not rows:F.add()
 elif len(rows)==1:
  for v,c in zip(front,rows[0]):F.add(X[v][c]);fixed[v]=c
 else:F.table(front,rows)
 conf={tuple(sorted((a,b))) for ss in VS for a,b in combinations(ss,2)};assert len(conf)==1260
 if encoding in ('eq','hybrid'):
  for a,b in sorted(conf):F.neqhist(S[a],S[b])
 if encoding in ('direct','directhist'):
  from functools import lru_cache
  @lru_cache(None)
  def forbidden(coeff,offset):
   rows=[]
   for w in product(range(3),repeat=len(coeff)):
    d=list(offset)
    for a,c in zip(coeff,w):d[c]+=a
    if not any(d):rows.append(w)
   return rows
  for a,b in sorted(conf):
   s=Counter(S[a]);s.subtract(S[b]);off=[0]*3
   for v,c in fixed.items():off[c]+=s.pop(v,0)
   pairs=sorted((n,v) for v,n in s.items() if n);coeff=tuple(n for n,v in pairs);vs=[v for n,v in pairs]
   for w in forbidden(coeff,tuple(off)):F.add(*(-X[v][c] for v,c in zip(vs,w)))
 for q in Q:
  ep=class_ep(q);h=[F.eqpair(ep[0],e) for e in ep[1:]]
  if q in qq:
   for z in h:F.add(z)
  else:F.add(*(-z for z in h))
 if encoding in ('hist','hybrid','directhist') or flow:
  # Seat histogram variables and exact threshold links.
  Y=[F.vars(21) for _ in P];H=[]
  for s,vs in enumerate(S):
   hs=[F.threshold([X[v][c] for v in vs]) for c in range(2)];H.append(hs);F.one(Y[s]);
   for j,t in enumerate(D5):
    y=Y[s][j]
    for c in range(2):
     if t[c]:F.add(-y,hs[c][t[c]-1])
     if t[c]<5:F.add(-y,-hs[c][t[c]])
    for c in range(3):
     if t[c]==0:
      for v in vs:F.add(-y,-X[v][c])
  for a,b in sorted(conf):
   for t in range(21):F.add(-Y[a][t],-Y[b][t])
  if flow:
   for a,b in gettrades()[:30 if flow==1 else 40]:
    for c in range(2):
     x=F.total([H[s][c] for s in a]);y=F.total([H[s][c] for s in b]);assert len(x)==len(y)
     for u,v in zip(x,y):F.eq(u,v)
 F.dump(out);print(rep,cube,encoding,'rows',len(rows),'root',root,'pure',pure,'variables',F.n,'clauses',len(F.cl),flush=True)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('rep',type=int);p.add_argument('cube',type=int);p.add_argument('out');p.add_argument('--encoding',choices=['eq','hybrid','direct','directhist','hist'],default='hybrid');p.add_argument('--root',type=int);p.add_argument('--pure',type=int,choices=[0,1]);p.add_argument('--pruned',action='store_true');p.add_argument('--flow',type=int,default=0);a=p.parse_args();gen(a.rep,a.cube,a.out,a.encoding,a.root,None if a.pure is None else bool(a.pure),a.pruned,a.flow)
