#!/usr/bin/env python3
"""Symbolic certificate verifier for Smith's one-descent shellability conjecture.
Requires Python 3 and Z3 shared library. Uses exact QF_LIA, no length bound.
"""
from itertools import product, combinations
from functools import lru_cache as memo
from itertools import groupby
from pathlib import Path
import ctypes as C
import ctypes.util
import json,sys,time,os

CAP=3

def runs(w):return tuple((a,len(list(g))) for a,g in groupby(w))
def desc(w):return '21' in w
def subseq(x,w):
 it=iter(w);return all(a in it for a in x)
def safe(w):return not subseq('222111',w) and not subseq('221211',w)
def clip(w):return ''.join(a*min(n,CAP) for a,n in runs(w))
def alltypes():
 for k in range(2,9):
  for a in ('1','2'):
   for e in product(range(1,CAP+1),repeat=k):
    w=''.join(str((int(a)-1+i)%2+1)*v for i,v in enumerate(e))
    if desc(w) and safe(w):yield w

def And(*xs):
 if 'false' in xs:return 'false'
 xs=tuple(dict.fromkeys(x for x in xs if x!='true'))
 return 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def Or(*xs):
 if 'true' in xs:return 'true'
 xs=tuple(dict.fromkeys(x for x in xs if x!='false'))
 return 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def Not(x):return 'false' if x=='true' else 'true' if x=='false' else '(not '+x+')'
# Each expression = sum of listed variables + integer constant. Lists can repeat.
def add(*xs):return (tuple(sorted(v for V,c in xs for v in V)),sum(c for V,c in xs))
def term(e):
 V,c=e;xs=list(V)
 if c or not V:xs.append(str(c) if c>=0 else f'(- {-c})')
 return xs[0] if len(xs)==1 else '(+ '+' '.join(xs)+')'
def eq(a,b):
 if a==b:return 'true'
 if a[0]==b[0]:return 'false'
 return f'(= {term(a)} {term(b)})'
def ge(a,b):return f'(>= {term(a)} {b})'

class Type:
 def __init__(self,w):
  self.w=w;self.r=runs(w);self.k=len(self.r)
  self.vars=[f'A{i}' for i,(_,n) in enumerate(self.r) if n==CAP]
  self.A=tuple(((f'A{i}',),0) if n==CAP else ((),n) for i,(_,n) in enumerate(self.r))
  self.base={f'A{i}':CAP for i,(_,n) in enumerate(self.r) if n==CAP}
  self.base_decl=''.join(f'(declare-const {v} Int)(assert (>= {v} {CAP}))\n' for v in self.vars)
  self.top=(0,)*self.k
  self.cs=self.children(self.top)
  self.zz=tuple(self.children(c) for c in self.cs)
  self.allz=tuple(dict.fromkeys(z for zs in self.zz for z in zs))
 @memo(None)
 def norm(self,d):
  o=[]
  for i,((a,n),e) in enumerate(zip(self.r,d)):
   if n-e<0:raise ValueError((self.w,d))
   if n==e:continue
   if o and o[-1][0]==a:o[-1][1].append(i)
   else:o.append((a,[i]))
  return tuple((a,tuple(ii)) for a,ii in o)
 @memo(None)
 def exprs(self,d):
  return tuple((a,add(*(self.A[i] for i in ii),((),-sum(d[i] for i in ii)))) for a,ii in self.norm(d))
 @memo(None)
 def inc(self,d):return not desc(''.join(a for a,ii in self.norm(d)))
 @memo(None)
 def word(self,d):
  w=''.join(a*(n-e) for (a,n),e in zip(self.r,d));return '0'*len(w) if not desc(w) else w
 @memo(None)
 def rawchildren(self,d):
  out=[]
  for a,ii in self.norm(d):
   i=ii[0];e=list(d);e[i]+=1;out.append(tuple(e))
  return tuple(out)
 @memo(None)
 def children(self,d):
  dd={}
  for e in self.rawchildren(d):dd.setdefault(self.word(e),e)
  return tuple(dd.values())
 @memo(None)
 def equals(self,d,e):
  if sum(d)!=sum(e):return 'false'
  if self.inc(d) or self.inc(e):return 'true' if self.inc(d) and self.inc(e) else 'false'
  D,E=self.exprs(d),self.exprs(e)
  if tuple(a for a,_ in D)!=tuple(a for a,_ in E):return 'false'
  return And(*(eq(a,b) for (_,a),(_,b) in zip(D,E)))
 def equality_checks(self):
  # Equality of all raw coatom patterns (including duplicates) and all raw rank-two patterns
  # with the same rank. This determines all coatom indices and required masks.
  raw=self.rawchildren(self.top);rawz=tuple(dict.fromkeys(z for c in raw for z in self.rawchildren(c)))
  checks=[]
  for vals in (raw,rawz):
   for d,e in combinations(vals,2):
    f=self.equals(d,e);match=self.word(d)==self.word(e)
    bad=Not(f) if match else f
    if bad!='false':checks.append(bad)
  return Or(*checks)
 @memo(None)
 def children_type(self,c):
  if self.inc(c):return frozenset({'0'})
  ans=set()
  for vals in product(*[(n,n+1) if n==CAP else (n,) for a,n in self.r]):
   s=''.join(a*(n-e) for (a,_),n,e in zip(self.r,vals,c));assert desc(s) and safe(s)
   ans.add(clip(s))
  return frozenset(ans)
 @memo(None)
 def required(self,i,E):
  return sum(1<<j for j,z in enumerate(self.zz[i]) if any(E>>h&1 and self.word(z) in {self.word(v) for v in self.zz[h]} for h in range(len(self.cs))))
 @memo(None)
 def witness(self,i,E):return tuple(z for j,z in enumerate(self.zz[i]) if self.required(i,E)>>j&1)
 @memo(None)
 def membership(self,d,shape):
  ex=self.exprs(d);k=len(ex)
  if shape=='0':
   # Increasing patterns: choose a split between increasing runs of the permutation
   # (the split is in value order of the binary word).
   return Or(*(ge(add(*(v for a,v in ex[:j] if a=='1'),*(v for a,v in ex[j:] if a=='2')),'X0') for j in range(k+1)))
  if self.inc(d):return 'false'
  m=len(shape)
  if m>k:return 'false'
  # Partition upper runs into m consecutive blocks. A lower run can use every
  # matching letter in its block, and cannot share an upper run with an adjacent
  # (opposite-symbol) lower run. Unused upper runs may be assigned arbitrarily.
  alts=[]
  for cuts in combinations(range(1,k),m-1):
   B=(0,)+cuts+(k,);L=[]
   for i,a in enumerate(shape):
    vs=[v for b,v in ex[B[i]:B[i+1]] if a==b]
    if not vs:break
    L.append(ge(add(*vs),f'X{i}'))
   if len(L)==m:alts.append(And(*L))
  return Or(*alts)
 def query(self,edges):
  # Use a single shared solver per type; every shape gives an existential
  # counterexample search in QF_LIA with unbounded positive integer run lengths.
  # Each UNSAT proves no common lower pattern escapes the rank-two witnesses.
  shape0=tuple(a for a,n in self.r);k=len(shape0)
  shapes=['0']+[''.join(str((a+i)%2+1) for i in range(m)) for m in range(2,k+1) for a in (0,1)]
  shapes=[s for s in shapes if s=='0' or desc(s)]
  start='(set-option :print-success false)\n(set-logic QF_LIA)\n'+self.base_decl
  # All equality comparisons across one/two deletions. If SAT, stop.
  f=self.equality_checks();checks=[]
  if f!='false':checks.append(('equality',f,''))
  for shape in shapes:
   names={d:f'M{j}' for j,d in enumerate(dict.fromkeys(self.cs+self.allz))}
   # Keep only useful edges. If membership of either coatom is impossible, skip.
   mm={d:self.membership(d,shape) for d in names}
   def M(d):return 'false' if mm[d]=='false' else names[d]
   failures=[]
   for i,E in sorted(edges):
    e=Or(*(M(c) for j,c in enumerate(self.cs) if E>>j&1));c=M(self.cs[i]);z=Or(*(M(v) for v in self.witness(i,E)))
    # If some required witness is identical to current/earlier membership
    # formula, solver handles it.
    f=And(c,e,Not(z))
    if f!='false':failures.append(f)
   if not failures:continue
   decl=''.join(f'(declare-const X{i} Int)(assert (>= X{i} 1))\n' for i in range(len(shape)))
   decl+=''.join(f'(define-fun {names[d]} () Bool {mm[d]})\n' for d in names if mm[d]!='false')
   checks.append((shape,Or(*failures),decl))
  # Z3 declarations scoped by push/pop (default global-decls false).
  script=start
  for sh,f,d in checks:script+='(push 1)\n'+d+f'(assert {f})\n(check-sat)\n(pop 1)\n'
  return script,tuple(sh for sh,_,_ in checks)

def z3run(s):
 # C API only; solver process fresh each type.
 cfg=LIB.Z3_mk_config();ctx=LIB.Z3_mk_context(cfg);LIB.Z3_del_config(cfg)
 try:return LIB.Z3_eval_smtlib2_string(ctx,s.encode()).decode()
 finally:LIB.Z3_del_context(ctx)

def initz3():
 global LIB
 LIB=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
 LIB.Z3_mk_config.restype=C.c_void_p
 LIB.Z3_mk_context.argtypes=[C.c_void_p];LIB.Z3_mk_context.restype=C.c_void_p
 LIB.Z3_del_config.argtypes=[C.c_void_p]
 LIB.Z3_del_context.argtypes=[C.c_void_p]
 LIB.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p];LIB.Z3_eval_smtlib2_string.restype=C.c_char_p

# Verify certificate and every transition, independently of its search algorithm.
def verify_type(w,cert):
 t=Type(w);n=len(t.cs);edges=set()
 if '0' not in cert[w]:raise AssertionError(('missing initial state',w))
 for r,order in cert[w].items():
  r=int(r);assert 0<=r<1<<n and set(order)==set(range(n)) and len(order)==n
  E=0
  for i in order:
   assert not (r&~E) or r>>i&1,('required not first',w,r,order)
   R=t.required(i,E)
   for u in t.children_type(t.cs[i]):
    if u!='0':assert str(R) in cert[u],('missing successor',w,r,E,i,u,R)
   if E:edges.add((i,E))
   E|=1<<i
 script,shapes=t.query(edges)
 if shapes:
  out=z3run(script).strip().splitlines()
  if out!=['unsat']*len(shapes):
   path=Path('/tmp')/f'smith-fail-{w}.smt2';path.write_text(script)
   raise RuntimeError((w,shapes,out,str(path)))
 return len(cert[w]),len(edges),len(shapes)

def worker(a):
 w,cert=a;return verify_type(w,cert)

def main():
 import argparse,multiprocessing as mp
 p=argparse.ArgumentParser();p.add_argument('certificate');p.add_argument('--jobs',type=int,default=1);p.add_argument('--only');args=p.parse_args()
 cert=json.loads(Path(args.certificate).read_text());W=sorted(alltypes(),key=lambda w:(len(w),w))
 assert set(cert)==set(W),('wrong type list',len(cert),len(W))
 initz3();st=time.time();counts=[0,0,0]
 if args.only:W=[args.only]
 if args.jobs==1:out=(verify_type(w,cert) for w in W)
 else:
  # Fork avoids repeatedly pickling full certificate.
  global CERT;CERT=cert
  pool=mp.Pool(args.jobs);out=pool.imap(work, W,chunksize=1)
 for i,v in enumerate(out,1):
  counts=[a+b for a,b in zip(counts,v)]
  if i%50==0 or i==len(W):print(f'checked {i}/{len(W)}: {counts}; {time.time()-st:.2f}s',flush=True)
 print('PASS all selected types, states, transitions, symbolic queries:',len(W),counts,flush=True)

def work(w):return verify_type(w,CERT)
if __name__=='__main__':main()
