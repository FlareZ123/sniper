#!/usr/bin/env python3
"""Anchored signed-count CNF with necessary endpoint equality cancellation."""
from endpoint_offset30 import CNF,gettrades
from endpoint_roots30 import *
from anchor_root import class_ep
from itertools import combinations_with_replacement
from functools import lru_cache
import argparse
class DSU:
 def __init__(self):self.p=list(range(100))
 def root(self,v):
  while self.p[v]!=v:v=self.p[v]
  return v
 def union(self,a,b):
  a,b=self.root(a),self.root(b)
  if a==b:return False
  self.p[max(a,b)]=min(a,b);return True

def components(qq):
 # Graph of all endpoint-pair occurrences; constant E within each selected class.
 ep=[class_ep(q) for q in qq];g={}
 for i,edges in enumerate(ep):
  for a,b in edges:g.setdefault(a,[]).append((b,i));g.setdefault(b,[]).append((a,i))
 # For a 4-cycle with alternating edge types, equal palettes are forced.
 eq=False
 for a in g:
  for b,i in g[a]:
   for c,j in g[b]:
    if c==a or i==j:continue
    for d,k in g[c]:
     if d==b or k!=i:continue
     if (a,j) in g[d]:eq=True
 # Group all equalities induced by pair-histogram cancellation, using E1=E2 if proved.
 d=DSU();change=True;groups=[ep[0]+ep[1]] if eq else ep
 while change:
  change=False
  for edges in groups:
   pairs=[(d.root(a),d.root(b)) for a,b in edges]
   if any(a==b for a,b in pairs):
    z=pairs[0][0]
    for a,b in pairs:change|=d.union(z,a);change|=d.union(z,b)
   for (a,b),(c,e) in combinations(pairs,2):
    if a==c:change|=d.union(b,e)
    if a==e:change|=d.union(b,c)
    if b==c:change|=d.union(a,e)
    if b==e:change|=d.union(a,c)
 return [d.root(v) for v in range(100)],eq

class Merged(CNF):
 def __init__(self):super().__init__();self.eqcache={};self.epcache={};self.true=self.var();self.add(self.true)
 def eqlit(self,a,b):
  if a==b:return self.true
  a,b=sorted((a,b));key=(a,b)
  if key in self.eqcache:return self.eqcache[key]
  z=self.var();self.eqcache[key]=z
  for c in range(3):self.add(-self.X[a][c],-self.X[b][c],z);self.add(-z,-self.X[a][c],self.X[b][c]);self.add(-z,-self.X[b][c],self.X[a][c])
  return z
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

@lru_cache(None)
def forbidden(coeff,offset,doms):
 out=[]
 for w in product(*doms):
  h=list(offset)
  for a,c in zip(coeff,w):h[c]+=a
  if h==[0,0,0]:out.append(w)
 return out

def gen(rep,cube,out,encoding='direct',root=None,pure=None,palette=None,palette2=None,centers=None,different=False,anchor_hist=False):
 qq=[Q[i] for i in range(60) if masks[rep]>>i&1];d,eq=components(qq);F=Merged();unique=sorted(set(d));X={v:F.vars(3) for v in unique};F.X=X
 for x in X.values():F.one(x)
 vv,cc,raw=cubes(*[i for i in range(60) if masks[rep]>>i&1]);fixed=dict(zip((d[v] for v in vv),cc[cube]));assert len(fixed)==len(vv)
 front=sorted({d[v] for q in qq for s in VS[q] for v in S[s]});rows=[];hdom={}
 for i,l in enumerate(open(f'anchored{rep}.txt')):
  a=list(map(int,l.split()));k,n=a[0],a[3];orig=dict(zip(a[4:4+2*n:2],a[5:4+2*n:2]));z={}
  if k!=cube or root is not None and i!=root:continue
  e=class_ep(qq[0])[0];is_pure=orig[e[0]]==orig[e[1]]
  if pure is not None and pure!=is_pure:continue
  p1=tuple(sorted((orig[e[0]],orig[e[1]])));f=class_ep(qq[1])[0];p2=tuple(sorted((orig[f[0]],orig[f[1]])))
  if palette is not None and p1!=palette:continue
  if palette2 is not None and p2!=palette2:continue
  if centers is not None and tuple(orig[q] for q in qq)!=centers:continue
  if different and p1==p2:continue
  for s in VS[qq[0]]+VS[qq[1]]:
   h=h5[tuple(sum(orig[v]==c for v in S[s]) for c in range(3))];hdom.setdefault(s,set()).add(h)
  for v,c in orig.items():assert d[v] not in z or z[d[v]]==c;z[d[v]]=c
  assert set(z)==set(front)
  rows.append(tuple(z[v] for v in front))
 dom={v:tuple(range(3)) for v in unique}
 if not rows:F.add()
 else:
  for j,v in enumerate(front):
   cs=tuple(sorted({w[j] for w in rows}));dom[v]=cs
   for c in range(3):
    if c not in cs:F.add(-X[v][c])
   if len(cs)==1:fixed[v]=cs[0];F.add(X[v][cs[0]])
  rows=[tuple(w[j] for j,v in enumerate(front) if v not in fixed) for w in rows];front=[v for v in front if v not in fixed]
  if front:F.table(front,rows)
 conf={tuple(sorted((a,b))) for ss in VS for a,b in combinations(ss,2)};assert len(conf)==1260
 for a,b in sorted(conf):
  s=Counter(d[v] for v in S[a]);s.subtract(d[v] for v in S[b]);off=[0]*3
  for v,c in fixed.items():off[c]+=s.pop(v,0)
  pairs=sorted((n,v) for v,n in s.items() if n);coeff=tuple(n for n,v in pairs);vs=[v for n,v in pairs];doms=tuple(dom[v] for v in vs)
  for w in forbidden(coeff,tuple(off),doms):F.add(*(-X[v][c] for v,c in zip(vs,w)))
 for q in Q:
  ep=[tuple(d[v] for v in a) for a in class_ep(q)];h=[F.eqpair(ep[0],e) for e in ep[1:]]
  if q in qq:
   for z in h:F.add(z)
  else:F.add(*(-z for z in h))
 if encoding=='directhist':
  Y=[F.vars(21) for _ in P]
  for s,vs in enumerate(S):
   hs=[F.threshold([X[d[v]][c] for v in vs]) for c in range(2)];F.one(Y[s]);
   if anchor_hist and s in hdom:
    for j in range(21):
     if j not in hdom[s]:F.add(-Y[s][j])
   for j,t in enumerate(D5):
    y=Y[s][j]
    for c in range(2):
     if t[c]:F.add(-y,hs[c][t[c]-1])
     if t[c]<5:F.add(-y,-hs[c][t[c]])
    for c in range(3):
     if t[c]==0:
      for v in vs:F.add(-y,-X[d[v]][c])
  for a,b in sorted(conf):
   for t in range(21):F.add(-Y[a][t],-Y[b][t])
 F.dump(out);print(rep,cube,encoding,'rows',len(rows),'pure',pure,'palette',palette,'eq',eq,'merged',100-len(unique),'fixed',len(fixed),'variables',F.n,'clauses',len(F.cl),flush=True)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('rep',type=int);p.add_argument('cube',type=int);p.add_argument('out');p.add_argument('--encoding',choices=['direct','directhist'],default='direct');p.add_argument('--root',type=int);p.add_argument('--pure',type=int,choices=[0,1]);p.add_argument('--palette',nargs=2,type=int);p.add_argument('--palette2',nargs=2,type=int);p.add_argument('--centers',nargs=2,type=int);p.add_argument('--different',action='store_true');p.add_argument('--anchor-hist',action='store_true');a=p.parse_args();gen(a.rep,a.cube,a.out,a.encoding,a.root,None if a.pure is None else bool(a.pure),None if a.palette is None else tuple(a.palette),None if a.palette2 is None else tuple(a.palette2),None if a.centers is None else tuple(a.centers),a.different,a.anchor_hist)
