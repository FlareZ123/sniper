#!/usr/bin/env python3
"""Exact NN5 constraint reconstruction and negative-cycle checking.
Base encoding: Agent 66. Deficit-three extensions: Agent 89.
Python standard library only; no SMT or SAT solver is used.
"""
from functools import lru_cache
import json, sys, gzip, base64, hashlib, pathlib, subprocess, tempfile

def add(x,d):
 if isinstance(x,int):return x+d
 if isinstance(x,tuple):return (x[0],x[1]+d)
 return (x,d) if d else x

def lt(x,y):return le(add(x,1),y)
def le(x,y):return ('le',x,y)
def eq(x,y):return ('eq',x,y)
def prop(x):return ('prop',x)
def NOT(x):return not x if type(x)==bool else x[1] if x[0]=='not' else ('not',x)
def comb(op,xs):
 unit=op=='and';a=[];seen=set()
 for x in xs:
  if x is not unit and type(x)==bool:return not unit
  if x is unit:continue
  if type(x)==tuple and x[0]==op:b=x[1:]
  else:b=(x,)
  for y in b:
   if NOT(y) in seen:return not unit
   if y not in seen:seen.add(y);a.append(y)
 return (op,*a) if len(a)>1 else a[0] if a else unit

def AND(xs):return comb('and',xs)
def OR(xs):return comb('or',xs)
def imp(a,b):return OR([NOT(a),b])
@lru_cache(None)
def atleast(xs,k):
 if k<=0:return True
 if len(xs)<k:return False
 return ('atleast',xs,k)

def capbad(r,q,x,y):return AND([NOT(AND([le(x,'c'+str(i)),le('c'+str(i+q-1),y)])) for i in range(1,r+2-q)])
def chainbad(r,es):
 q=len(es)
 return AND([e[2] for e in es]+[lt(e[0],f[0]) for e,f in zip(es,es[1:])]+[lt(e[1],f[1]) for e,f in zip(es,es[1:])]+[NOT(eq(es[i][1],es[j][0])) for i in range(q) for j in range(i+1,q)]+[capbad(r,q,es[0][0],es[-1][1])])

def windows(r):return [('c'+str(i),v-r) for i in range(1,r+1) for v in range(r+1)]+[(1,0),('n',-r)]

def system(r,s,deficit):
 V=['n']+[f'c{i}' for i in range(1,r+1)];P=[];A=[le(2*(r+1),'n'),le(2,'c1')]+[lt(f'c{i}',f'c{i+1}') for i in range(1,r)]+[le(f'c{r}','n')];E={}
 for j in range(deficit-s):
  x,y=f'ex{j}',f'ey{j}';V += [x,y];A += [le(1,x),le(y,'n'),lt(add(x,r),y)]
 short=[[] for _ in range(r+1)]
 for i in range(1,r+1):
  c=f'c{i}'
  for d in range(1,r+1):
   for off in range(d+1):
    p=f'p{i}_{d}_{off}';P.append(p);x,y=add(c,-off),add(c,d-off);pr=prop(p)
    valid=AND([le(1,x),le(y,'n')]+([lt(f'c{i-1}',x)] if i>1 else []))
    A.append(imp(pr,valid));short[d].append(pr);E[p]=(x,y,pr)
 for d in range(1,r+1):A.append(NOT(atleast(tuple(short[d]),2*r+1)))
 A.append(atleast(tuple(sum(short,[])),2*r*r-s))
 for i,(base,off) in enumerate(windows(r)):
  left=add(base,off);right=add(left,r);valid=AND([le(1,left),le(right,'n')]);v=[f's{i}_{j}' for j in range(2*r+1)];V+=v
  A+= [le(1,x) for x in v]+[le(x,'n') for x in v]
  A += [imp(valid,AND([lt(x,y) for x,y in zip(v,v[1:])])),imp(valid,OR([AND([eq(v[j+t],add(left,t)) for t in range(r+1)]) for j in range(r+1)]))]
  for gap in (r,r+1):
   for j in range(2*r+1-gap):
    x,y=v[j],v[j+gap];a=AND([valid,lt(add(x,r),y) if gap==r else True]+[NOT(AND([eq(x,f'ex{k}'),eq(y,f'ey{k}')])) for k in range(deficit-s)])
    E[f's{i}_{j}_{j+gap}']=(x,y,a)
 return V,P,A,E


def extended_system(r,s,deficit):
 V,P,A,E=system(r,s,deficit)
 if s<=2:
  for p in P:
   x,y,_=E[p];A.append(imp(prop(p),OR([eq(a,'c'+str(i)) for a in (x,y) for i in range(1,r+1)])))
 if s==0:
  A += [le(r+1,'c1'),le(add(f'c{r}',r),'n')]+[le(add(f'c{i}',r+1),f'c{i+1}') for i in range(1,r)]
  for p in P:
   _,d,o=p.split('_');A.append(prop(p) if int(o) in (0,int(d)) else NOT(prop(p)))
 return V,P,A,E
# Canonical difference atoms a=(u,v,k): u-v<=k, lexicographic u<v.
def affine(t):
 if type(t)==int:return {},t
 if type(t)==str:return {t:1},0
 return {t[0]:1},t[1]
def diff(a,b):
 m,k=affine(a);n,l=affine(b);m=m.copy()
 for v,q in n.items():m[v]=m.get(v,0)-q
 return {v:q for v,q in m.items() if q},k-l
def canon(m,k):
 if not m:return 0<=k
 pos=[v for v,q in m.items() if q==1];neg=[v for v,q in m.items() if q==-1]
 assert len(pos)<=1 and len(neg)<=1 and len(pos)+len(neg)==len(m),(m,k)
 u=pos[0] if pos else '0';v=neg[0] if neg else '0';assert u!=v
 if u<v:return ('a',u,v,k)
 return NOT(('a',v,u,-k-1))
def cle(a,b):
 m,k=diff(a,b);return canon(m,-k)
@lru_cache(None)
def norm(f):
 if type(f)==bool:return f
 op=f[0]
 if op in ('prop','a','atleast'):return f
 if op=='le':return cle(f[1],f[2])
 if op=='eq':return AND([cle(f[1],f[2]),cle(f[2],f[1])])
 if op=='not':return NOT(norm(f[1]))
 if op=='and':return AND([norm(x) for x in f[1:]])
 if op=='or':return OR([norm(x) for x in f[1:]])
 raise ValueError(f)
class CNF:
 def __init__(self):self.ids={};self.back=[None];self.clauses=[]
 def lit(self,f):
  if type(f)==tuple and f[0]=='not':return -self.lit(f[1])
  if f in self.ids:return self.ids[f]
  i=len(self.back);self.ids[f]=i;self.back.append(f)
  if type(f)==bool:self.clauses.append([i if f else -i])
  elif f[0]=='atleast':
   xs,k=f[1:];a=self.lit(xs[0]);b=self.lit(atleast(xs[1:],k-1));c=self.lit(atleast(xs[1:],k));self.clauses.extend([[-i,a,c],[-i,b,c],[i,-a,-b],[i,-c]])
  elif f[0] in ('and','or'):
   L=[self.lit(x) for x in f[1:]]
   if f[0]=='and':self.clauses.extend([[-i,l] for l in L]+[[i]+[-l for l in L]])
   else:self.clauses.extend([[i,-l] for l in L]+[[-i]+L])
  else:assert f[0] in ('a','prop')
  return i
 def add(self,f):self.clauses.append([self.lit(norm(f))])
 def dimacs(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {len(self.back)-1} {len(self.clauses)}\n')
   for c in self.clauses:f.write(' '.join(map(str,c))+' 0\n')
def falsification_cycle(clause,back):
 E=[];V=set()
 for l in clause:
  assert type(l)==int and 0<abs(l)<len(back)
  f=back[abs(l)];assert f[0]=='a'
  _,u,v,k=f
  if l>0:u,v,k=v,u,-k-1
  E.append((v,u,k));V.update((u,v))
 D={u:0 for u in V}
 for _ in V:
  changed=False
  for v,u,k in E:
   if D[u]>D[v]+k:D[u]=D[v]+k;changed=True
  if not changed:return False
 return bool(V)
def build(cert,cycles=True):
 r,s,deficit=cert['r'],cert['s'],cert['deficit'];assert r==4 and 0<=s<=deficit<=4
 V,P,A,E=necessary_system(r,s,deficit,cert.get('kind'))
 C=CNF();ai=cert['axioms'];assert len(ai)==len(set(ai))
 for i in ai:
  assert type(i)==int and 0<=i<len(A);C.add(A[i])
 for w in cert['witnesses']:
  assert 1<=len(w)<=r+1 and len(w)==len(set(w));C.add(NOT(chainbad(r,[E[e] for e in w])))
 if cert.get('crossings'):
  T=completion_edges(r,s,deficit)
  for w in cert['crossings']:
   assert len(w)==5 and len(set(w))==5
   C.add(NOT(crossbad([T[e] for e in w])))
 if cert.get('angles'):
  T=completion_edges(r,s,deficit)
  for w in cert['angles']:
   assert len(w)==4
   i,j,e,o=w;C.add(NOT(anglebad(r,i,j,T[e],o)))
 nbase=len(C.clauses)
 if cycles:
  for a in cert['extra_atoms']:
   assert len(a)==3;u,v,k=a
   assert u in V+['0'] and v in V+['0'] and u<v and type(k)==int
   assert ('a',u,v,k) not in C.ids;C.lit(('a',u,v,k))
  for cl in cert['cycles']:
   assert falsification_cycle(cl,C.back);C.clauses.append(cl)
 return C,nbase,V

def spoke_system(r,s,deficit):
 V=['n']+[f'c{i}' for i in range(1,r+1)];P=[];A=[le(2*(r+1),'n'),le(2,'c1')]+[lt(f'c{i}',f'c{i+1}') for i in range(1,r)]+[le(f'c{r}','n')];E={}
 for j in range(deficit-s):
  x,y=f'ex{j}',f'ey{j}';V += [x,y];A += [le(1,x),le(y,'n'),lt(add(x,r),y)]
 short=[]
 for i in range(1,r+1):
  c=f'c{i}'
  for d in range(1,r+1):
   for off in (0,d):
    p=f't{i}_{d}_{off}';P.append(p);x,y=add(c,-off),add(c,d-off);pr=prop(p)
    valid=AND([le(1,x),le(y,'n')]+([NOT(OR([eq(x,f'c{j}') for j in range(1,i)]))] if off==d else []))
    A.append(imp(pr,valid));short.append(pr);E[p]=(x,y,pr)
 A.append(atleast(tuple(short),2*r*r-s))
 for i,(base,off) in enumerate(windows(r)):
  left=add(base,off);right=add(left,r);valid=AND([le(1,left),le(right,'n')]);v=[f's{i}_{j}' for j in range(2*r+1)];V+=v
  A+= [le(1,x) for x in v]+[le(x,'n') for x in v]
  A += [imp(valid,AND([lt(x,y) for x,y in zip(v,v[1:])])),imp(valid,OR([AND([eq(v[j+t],add(left,t)) for t in range(r+1)]) for j in range(r+1)]))]
  for gap in (r,r+1):
   for j in range(2*r+1-gap):
    x,y=v[j],v[j+gap];a=AND([valid,lt(add(x,r),y) if gap==r else True]+[NOT(AND([eq(x,f'ex{k}'),eq(y,f'ey{k}')])) for k in range(deficit-s)])
    E[f's{i}_{j}_{j+gap}']=(x,y,a)
 return V,P,A,E


def completion_edges(r,s,deficit):
 E={}
 for i,(base,off) in enumerate(windows(r)):
  left=add(base,off);valid=AND([le(1,left),le(add(left,r),'n')])
  for gap in (r,r+1):
   for j in range(2*r+1-gap):
    x,y=f's{i}_{j}',f's{i}_{j+gap}'
    E[f's{i}_{j}_{j+gap}']=(x,y,AND([valid,lt(add(x,r),y) if gap==r else True]))
 for j in range(deficit-s):E[f'x{j}']=(f'ex{j}',f'ey{j}',True)
 return E

def crossbad(es):
 assert len(es)==5
 return AND([e[2] for e in es]+[lt(e[0],f[0]) for e,f in zip(es,es[1:])]+[lt(e[1],f[1]) for e,f in zip(es,es[1:])]+[lt(es[-1][0],es[0][1])])

def anglebad(r,i,j,e,orientation):
 assert r==4 and type(i)==int and type(j)==int and type(orientation)==int
 assert 0<=i<len(windows(r)) and 0<=j<9 and orientation in (0,1)
 base,off=windows(r)[i];left=add(base,off);valid=AND([le(1,left),le(add(left,r),'n')])
 u,w=(e[0],e[1]) if orientation==0 else (e[1],e[0]);v=f's{i}_{j}';a=f's{i}_{(j+4)%9}';b=f's{i}_{(j+5)%9}'
 inside=AND([lt(a,w),lt(w,b)]) if j!=4 else OR([lt(a,w),lt(w,b)])
 return AND([valid,e[2],eq(u,v),inside])


def necessary_system(r,s,deficit,kind=None):
 if kind=='spokes-angular':
  assert r==4 and s in (1,2) and deficit==3
  V,P,A,E=spoke_system(r,s,deficit)
  for j in range(deficit-s-1):
   A.append(OR([lt(f'ex{j}',f'ex{j+1}'),AND([eq(f'ex{j}',f'ex{j+1}'),lt(f'ey{j}',f'ey{j+1}')])]))
  W=windows(r)
  for i,(base,off) in enumerate(W):
   left=add(base,off);valid=AND([le(1,left),le(add(left,r),'n')])
   for j in range(i+1,len(W)):
    other=add(*W[j])
    A.append(imp(AND([valid,eq(left,other)]),AND([eq(f's{i}_{k}',f's{j}_{k}') for k in range(2*r+1)])))
  return V,P,A,E
 V,P,A,E=extended_system(r,s,deficit)
 if kind is None:return V,P,A,E
 incidences=[]
 for p in P:
  x,y,_=E[p]
  incidences.append(imp(prop(p),OR([eq(a,'c'+str(i)) for a in (x,y) for i in range(1,r+1)])))
 if kind=='pure':A+=incidences
 elif kind=='nonstar':
  assert s==3 and r==4
  A.append(NOT(AND(incidences)))
  full=[]
  for i in range(1,5):
   c='c'+str(i)
   full.append(atleast(tuple(norm(AND([prop(p),OR([eq(E[p][0],c),eq(E[p][1],c)])])) for p in P),8))
  A.append(atleast(tuple(full),2))
 else:raise ValueError(kind)
 return V,P,A,E
