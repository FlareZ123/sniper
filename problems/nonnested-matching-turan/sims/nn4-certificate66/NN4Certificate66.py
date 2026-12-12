#!/usr/bin/env python3
"""Exact difference-logic + positive-hint LRAT checker for the all-order NN4 theorem.

Usage: python NN4Certificate66.py [path-to-cadical] [optional-certificate-dir]
Requires Python 3 and CaDiCaL with LRAT output (tested 2.1.2, bundled in Lean
4.36.0-rc2). The solver is an untrusted proof producer. All accepted
integer and Boolean proof steps are independently checked in this script.
Do not run under python -O.
"""
from functools import lru_cache
import json, sys, gzip, base64, hashlib, pathlib, subprocess, tempfile

# terms: strings (variable or integer); (variable, offset) for affine term
# raw formula: bool, ('prop',name), ('le',term,term), ('eq',term,term), and/or/not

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
 return OR([AND([xs[0],atleast(xs[1:],k-1)]),atleast(xs[1:],k)])

def capbad(q,x,y):return AND([NOT(AND([le(x,'c'+str(i)),le('c'+str(i+q-1),y)])) for i in range(1,5-q)])

def chainbad(es):
 q=len(es)
 return AND([e[2] for e in es]+[lt(e[0],f[0]) for e,f in zip(es,es[1:])]+[lt(e[1],f[1]) for e,f in zip(es,es[1:])]+[NOT(eq(es[i][1],es[j][0])) for i in range(q) for j in range(i+1,q)]+[capbad(q,es[0][0],es[-1][1])])

# Use all 12 windows around tokens and 2 at the ends. Additional window
# descriptions are (base variable, left offset); '1' is the constant 1.
DEFAULT_WINDOWS=[('c'+str(i),v-3) for i in range(1,4) for v in (1,2,0,3)]+[(1,0),('n',-3)]

def system(s,windows=DEFAULT_WINDOWS):
 V=['n','c1','c2','c3'];P=[];A=[le(8,'n'),le(2,'c1'),lt('c1','c2'),lt('c2','c3'),le('c3','n')];E={}
 for j in range(2-s):
  x,y=f'ex{j}',f'ey{j}';V += [x,y];A += [le(1,x),le(y,'n'),lt(add(x,3),y)]
 short=[[],[],[],[]]
 for i in range(1,4):
  c=f'c{i}'
  for d in range(1,4):
   for off in range(d+1):
    p=f'p{i}_{d}_{off}';P.append(p);x,y=add(c,-off),add(c,d-off);pr=prop(p)
    valid=AND([le(1,x),le(y,'n')]+([lt(f'c{i-1}',x)] if i>1 else []))
    A.append(imp(pr,valid));short[d].append(pr);E[p]=(x,y,pr)
 for d in range(1,4):A.append(NOT(atleast(tuple(short[d]),7)))
 A.append(atleast(tuple(sum(short,[])),18-s))
 for i,(base,off) in enumerate(windows):
  left=add(base,off);right=add(left,3);valid=AND([le(1,left),le(right,'n')]);v=[f's{i}_{j}' for j in range(7)];V+=v
  # bounded even for invalid windows, harmless
  A+= [le(1,x) for x in v]+[le(x,'n') for x in v]
  A += [imp(valid,AND([lt(x,y) for x,y in zip(v,v[1:])])),imp(valid,OR([AND([eq(v[j+t],add(left,t)) for t in range(4)]) for j in range(4)]))]
  for gap in (3,4):
   for j in range(7-gap):
    x,y=v[j],v[j+gap];a=AND([valid,lt(add(x,3),y) if gap==3 else True]+[NOT(AND([eq(x,f'ex{k}'),eq(y,f'ey{k}')])) for k in range(2-s)])
    E[f's{i}_{j}_{j+gap}']=(x,y,a)
 return V,P,A,E

# Canonical arithmetic atoms. Each ('a',u,v,k) means u-v<=k, with u<v
# lexicographically; the symbol '0' is the zero reference. Translation of
# all variables by a constant is immaterial to satisfiability of differences.
def affine(t):
 if type(t)==int:return {},t
 if type(t)==str:return {t:1},0
 return {t[0]:1},t[1]

def diff(a,b):
 m,k=affine(a);n,l=affine(b);m=m.copy()
 for v,q in n.items():m[v]=m.get(v,0)-q
 return {v:q for v,q in m.items() if q},k-l

def canon(m,k):
 # sum m[v]*v <= k. Difference coefficients +/-1 only.
 if not m:return 0<=k
 pos=[v for v,q in m.items() if q==1];neg=[v for v,q in m.items() if q==-1]
 assert len(pos)<=1 and len(neg)<=1 and len(pos)+len(neg)==len(m)
 u=pos[0] if pos else '0';v=neg[0] if neg else '0'
 assert u!=v
 if u<v:return ('a',u,v,k)
 return NOT(('a',v,u,-k-1))

def cle(a,b):
 m,k=diff(a,b);return canon(m,-k)

@lru_cache(None)
def norm(f):
 if type(f)==bool:return f
 op=f[0]
 if op in ('prop','a'):return f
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
 # Verify integer-inconsistent falsification by Bellman-Ford, all distances
 # initially zero. If any potential satisfied the edges, a negative cycle
 # would give a contradiction by summation.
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

def build(cert):
 s=cert['s'];assert s in (0,1,2)
 # The model uses a fixed list of windows; choose any subset of its valid
 # consequences. Every retained axiom and witness is generated here, not
 # supplied as trusted external clauses.
 V,P,A,E=system(s)
 C=CNF();ai=cert['axioms'];assert len(ai)==len(set(ai))
 for i in ai:
  assert type(i)==int and 0<=i<len(A);C.add(A[i])
 for w in cert['witnesses']:
  assert 1<=len(w)<=4 and len(w)==len(set(w));C.add(NOT(chainbad([E[e] for e in w])))
 nbase=len(C.clauses)
 for a in cert['extra_atoms']:
  assert len(a)==3;u,v,k=a
  assert u in V+['0'] and v in V+['0'] and u<v and type(k)==int
  assert ('a',u,v,k) not in C.ids;C.lit(('a',u,v,k))
 for cl in cert['cycles']:
  assert falsification_cycle(cl,C.back);C.clauses.append(cl)
 return C,nbase

def check_lrat(C,proof):
 # Positive-hint LRAT (RUP only), no solver required. Deletions optional.
 db={i+1:tuple(c) for i,c in enumerate(C.clauses)};last=max(db,default=0);nvars=len(C.back)-1;count=0
 for line in proof.splitlines():
  a=line.split()
  if not a:continue
  i=int(a[0]);assert i>=last
  if a[1]=='d':
   H=list(map(int,a[2:]));assert H[-1]==0
   for h in H[:-1]:assert h in db;del db[h]
   continue
  assert i>last;last=i;L=list(map(int,a[1:]));j=L.index(0);c=L[:j];H=L[j+1:];assert H and H[-1]==0 and all(h>0 and h in db for h in H[:-1]);assert all(0<abs(l)<=nvars for l in c)
  val={-l for l in c};conflict=any(-l in val for l in val)
  for h in H[:-1]:
   d=db[h]
   if conflict:break
   if any(l in val for l in d):continue
   U={l for l in d if -l not in val}
   if not U:conflict=True;break
   assert len(U)==1,(i,h,U);val.update(U)
  assert conflict,(i,c,H)
  db[i]=tuple(c);count+=1
  if not c:return count
 raise ValueError('no certified empty clause')

if __name__=='__main__':
 if not __debug__:raise RuntimeError('Assertions must be enabled')
 solver=sys.argv[1] if len(sys.argv)>1 else 'cadical'
 root=pathlib.Path(sys.argv[2]) if len(sys.argv)>2 else pathlib.Path(__file__).parent
 for s in range(3):
  path=root/f'NN4Theory66-{s}.b64'
  raw=gzip.decompress(base64.b64decode(path.read_bytes()));cert=json.loads(raw);assert cert['s']==s
  C,nbase=build(cert)
  with tempfile.TemporaryDirectory() as td:
   cnf=pathlib.Path(td)/'case.cnf';lrat=pathlib.Path(td)/'case.lrat';C.dimacs(cnf)
   res=subprocess.run([solver,'--plain','--lrat','--no-binary',str(cnf),str(lrat)],stdout=subprocess.PIPE,stderr=subprocess.PIPE,check=False)
   # Return status alone proves nothing: accept only a checked RUP refutation.
   if res.returncode!=20:raise RuntimeError(res.stdout.decode(errors='replace')+res.stderr.decode(errors='replace'))
   steps=check_lrat(C,lrat.read_text())
  print('case',s,'PASS',len(cert['axioms']),'hypotheses',len(cert['witnesses']),'chain constraints',len(C.back)-1,'Boolean variables',nbase,'base clauses',len(cert['cycles']),'negative-cycle clauses',steps,'RUP steps','SHA256',hashlib.sha256(raw).hexdigest(),flush=True)
