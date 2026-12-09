#!/usr/bin/env python3
"""All-radix c=8 equality proof checker; requires system libz3 (C API).
Exact polynomial identities and QF_LIA coverage; no finite radix cutoff.
"""
import ctypes as C, ctypes.util, re
lib=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
def sig(n,res,*args):
 f=getattr(lib,n); f.restype=res; f.argtypes=list(args); return f
ptr=C.c_void_p
mk_config=sig('Z3_mk_config',ptr); del_config=sig('Z3_del_config',None,ptr); set_param=sig('Z3_set_param_value',None,ptr,C.c_char_p,C.c_char_p)
mk_context=sig('Z3_mk_context',ptr,ptr); del_context=sig('Z3_del_context',None,ptr)
mk_solver=sig('Z3_mk_solver',ptr,ptr); solver_inc_ref=sig('Z3_solver_inc_ref',None,ptr,ptr); solver_dec_ref=sig('Z3_solver_dec_ref',None,ptr,ptr)
from_string=sig('Z3_solver_from_string',None,ptr,ptr,C.c_char_p); check=sig('Z3_solver_check',C.c_int,ptr,ptr); get_model=sig('Z3_solver_get_model',ptr,ptr,ptr); model_to_string=sig('Z3_model_to_string',C.c_char_p,ptr,ptr)
reason_unknown=sig('Z3_solver_get_reason_unknown',C.c_char_p,ptr,ptr)
solver_push=sig('Z3_solver_push',None,ptr,ptr); solver_pop=sig('Z3_solver_pop',None,ptr,ptr,C.c_uint)
class Solver:
 def __init__(self,names):
  cfg=mk_config();set_param(cfg,b'model',b'true');self.ctx=mk_context(cfg);del_config(cfg);self.sol=mk_solver(self.ctx);solver_inc_ref(self.ctx,self.sol)
  self.names=names;self.decl='\n'.join('(declare-const %s Int)'%v for v in names)+'\n'
 def add(self,*ss):
  from_string(self.ctx,self.sol,(self.decl+'\n'.join('(assert '+s+')' for s in ss)).encode())
  self.decl=''
 def model(self):
  c=check(self.ctx,self.sol)
  if c==-1:return None
  if c==0:raise RuntimeError(reason_unknown(self.ctx,self.sol).decode())
  s=model_to_string(self.ctx,get_model(self.ctx,self.sol)).decode(); vals=dict((k,int(v)) for k,v in re.findall(r'(\w+)\s*->\s*(-?\d+)',s))
  if any(k not in vals for k in self.names):
   print('model',s,flush=True)
   raise RuntimeError(vals)
  return tuple(vals[k] for k in self.names)
 def push(self):solver_push(self.ctx,self.sol)
 def pop(self):solver_pop(self.ctx,self.sol,1)
 def __del__(self):
  if hasattr(self,'ctx'):solver_dec_ref(self.ctx,self.sol);del_context(self.ctx)
from collections import Counter,deque,defaultdict
from functools import lru_cache
from dataclasses import dataclass
from math import gcd
from pathlib import Path
import sys,json,time
NAMES=('L','r','s','q','t')
@dataclass(frozen=True)
class A:
 c:tuple
 def __add__(self,x):
  x=aa(x);return A(tuple(a+b for a,b in zip(self.c,x.c)))
 __radd__=__add__
 def __neg__(self):return A(tuple(-a for a in self.c))
 def __sub__(self,x):return self+-aa(x)
 def __rsub__(self,x):return aa(x)+-self
 def __mul__(self,n):return A(tuple(n*a for a in self.c))
 __rmul__=__mul__
 def val(self,p):return self.c[0]+sum(a*b for a,b in zip(self.c[1:],p))
 def smt(self):
  terms=[]
  if self.c[0]:terms.append(str(self.c[0]) if self.c[0]>0 else f'(- {-self.c[0]})')
  for k,n in zip(self.c[1:],NAMES):
   if k==1:terms.append(n)
   elif k==-1:terms.append(f'(- {n})')
   elif k:terms.append(f'(* {k if k>0 else "(- "+str(-k)+")"} {n})')
  return '0' if not terms else terms[0] if len(terms)==1 else '(+ '+' '.join(terms)+')'
def aa(x):return x if isinstance(x,A) else A((x,0,0,0,0,0))
L,r,s,q,t=(A(tuple(int(i==j) for i in range(6))) for j in range(1,6))

class Trace:
 def __init__(self,p):self.p=p;self.cs=set()
 def add(self,expr,op='='):
  x=aa(expr);v=x.val(self.p)
  assert {'=':v==0,'distinct':v!=0,'>=':v>=0,'>':v>0}[op],(x,v,op,self.p)
  if not any(x.c[1:]):return
  g=0
  for a in x.c:g=gcd(g,a)
  if g>1:x=A(tuple(a//g for a in x.c))
  if op in ('=','distinct') and next(a for a in x.c if a)<0:x=-x
  self.cs.add((op,x.c))
 def guard(self):
  return '(and '+' '.join(f'({op} {A(c).smt()} 0)' for op,c in sorted(self.cs))+')' if self.cs else 'true'
 def combine(self,terms):
  """Only enforce identities needed to combine terms. Distinct groups can
  coalesce when every coefficient is nonnegative, so do not forbid this
  unless using the result to read one coefficient."""
  grouped=defaultdict(list)
  for a,v in terms:
   a=aa(a)
   if v:grouped[a.val(self.p)].append((a,v))
  out=[]
  for key,vals in sorted(grouped.items()):
   a=vals[0][0]
   for b,v in vals[1:]:self.add(a-b)
   coeff=sum(v for b,v in vals)
   if coeff:out.append((a,coeff))
  return tuple(out)
 def section(self,U,R,d=None):
  """U=(coarse, residue, coefficient). If d is an integer at the sample,
  trace just that section. Otherwise certify the full residue partition."""
  ls=self.p[0];groups=defaultdict(list)
  for a,b,c in U:
   for j,v in R:
    g=b+j;h,di=divmod(g.val(self.p),ls)
    groups[di].append((a+h,g-h*L,c*v))
  if d is not None:
   assert d in groups
   sel=groups[d];dr=sel[0][1]
   self.add(dr,'>=');self.add(L-1-dr,'>=')
   for a,b,v in sel:self.add(b-dr)
   for di,vs in groups.items():
    if di==d:continue
    for a,b,v in vs:
     self.add(b,'>=');self.add(L-1-b,'>=');self.add(b-dr,'distinct')
   return self.combine((a,v) for a,b,v in sel)
  reps=[];out={}
  for di,vs in sorted(groups.items()):
   dr=vs[0][1];self.add(dr,'>=');self.add(L-1-dr,'>=')
   for a,b,v in vs:self.add(b-dr)
   for e in reps:self.add(dr-e,'distinct')
   reps.append(dr);out[di]=self.combine((a,v) for a,b,v in vs)
  return out

def poly(typ):
 U=[(0,0,1),(1,0,1),(L-1,r,1),(L,s,1),(2*L-1,0,1),(2*L,0,1),(L,0,-1)]
 if typ.startswith('LLL'):
  kind=typ[3:]
  if kind.isdigit():
   k=int(kind);U += [(j,0,1) for j in range(2,k+2)] + [(L-1-i,r,1) for i in range(1,4-k)]
  elif kind=='pairC':U += [(q,t,1),(q+1,t,1),(L-2,r,1)]
  elif kind=='triple':U += [(q,t,1),(q+1,t,1),(q+2,t,1)]
  elif kind=='pairO':U += [(2,0,1),(q,t,1),(q+1,t,1)]
  else:raise ValueError(typ)
 else:
  kind=typ[3:-1];side=typ[-1]
  U += [(2*L-2,0,1) if side=='O' else (L+1,s,1)]
  if kind.isdigit():
   k=int(kind);U += [(j,0,1) for j in range(2,k+2)] + [(L-1-i,r,1) for i in range(1,3-k)]
  elif kind=='pair':U += [(q,t,1),(q+1,t,1)]
  else:raise ValueError(typ)
 return tuple((aa(a),aa(b),c) for a,b,c in U)
TYPES=[f'LLL{k}' for k in range(4)]+['LLLpairC','LLLtriple','LLLpairO']+[f'LLR{k}{side}' for side in 'OC' for k in range(3)]+['LLRpairO','LLRpairC']
def domain(typ):
 out=['(>= L 9)','(>= s 1)','(>= r s)','(< r L)']
 if 'pair' in typ or 'triple' in typ:
  lo=3 if typ=='LLLpairO' else 2
  hi=4 if typ in ('LLLpairC','LLLtriple') else 3
  out+=['(>= t 0)','(< t L)',f'(>= q {lo})',f'(or (> q {lo}) (> t 0))',f'(<= q (- L {hi}))',f'(or (< q (- L {hi})) (< t r))']
 else:out += ['(= q 0)','(= t 0)']
 return out

def numeric(U,p):return tuple(sorted((a.val(p)*p[0]+b.val(p),v) for a,b,v in U))
def nstates(U,R,L):
 out=defaultdict(Counter)
 for i,a in U:
  for j,b in R:
   h=i+j;out[h%L][h//L]+=a*b
 return {d:tuple(sorted((i,x) for i,x in Q.items() if x)) for d,Q in sorted(out.items())}
def necessary(Q,L):
 q=dict(Q)
 for i,v in Q:
  if v<0 and (i<L or i>L+2 or q.get(i-L,0)<-v or q.get(i+L,0)<-v):return False
 return True

def representation(Q,gens,L):
 """Return a decomposition as shifted signed gens + nonnegative polynomial,
 or None. Search decisions are not used in the symbolic proof."""
 if all(v>=0 for i,v in Q):return ()
 if Q in gens:return ((gens.index(Q),0),)
 H=2*L+2;choices=[]
 for n,g in enumerate(gens):
  for shift in range(H-g[-1][0]+1):
   gg=tuple((j+shift,v) for j,v in g);choices.append((n,shift,gg))
 @lru_cache(None)
 def go(Q,depth):
  if depth<0:return None
  neg=next((i for i,v in Q if v<0),None)
  if neg is None:return ()
  q=dict(Q)
  for n,sh,g in choices:
   if not any(i==neg and v<0 for i,v in g):continue
   for i,v in g:
    if v>0 and (i<L or i>L+2) and q.get(i,0)<v:break
   else:
    new=q.copy()
    for i,v in g:new[i]=new.get(i,0)-v
    new=tuple(sorted((i,v) for i,v in new.items() if v))
    if not necessary(new,L):continue
    sub=go(new,depth-1)
    if sub is not None:return ((n,sh),)+sub
  return None
 return go(Q,12)

def ns(Q,p):return tuple(sorted((a.val(p),v) for a,v in Q))
def replay(tr,U,word):
 R=((aa(0),1),)
 for d in word:R=tr.section(U,R,d)
 return R

def certificate(typ,p,result):
 tr=Trace(p);U=poly(typ);ls=p[0];kind,data=result
 if kind=='reject':
  R=replay(tr,U,data);num=ns(R,p);D=dict(num)
  for a,v in R:
   j=a.val(p)
   if v>=0:continue
   if j<ls:
    tr.add(L-1-a,'>=');targets=[a];break
   if j>ls+2:
    tr.add(a-L-3,'>=');targets=[a];break
   if D.get(j-ls,0)<-v:targets=[a,a-L];break
   if D.get(j+ls,0)<-v:targets=[a,a+L];break
  else:raise AssertionError((p,R,data))
  for target in targets:
   for b,w in R:tr.add(b-target,'=' if b.val(p)==target.val(p) else 'distinct')
  return tr
 if kind!='accept':return None
 G=[replay(tr,U,word) for word in data];Ng=[ns(g,p) for g in G]
 for g in G:
  for a,v in g:
   if v<0:tr.add(a-1,'>=')
 for R in [((aa(0),1),)]+G:
  for d,Q in tr.section(U,R).items():
   rep=representation(ns(Q,p),Ng,ls)
   assert rep is not None,(p,typ,d,ns(Q,p),Ng)
   rem=list(Q)
   for i,h in rep:rem += [(a+h,-v) for a,v in G[i]]
   rem=tr.combine(rem)
   assert all(v>=0 for a,v in rem),(p,typ,d,rem)
 return tr

def eq(a,b):return f'(= {aa(a).smt()} {aa(b).smt()})'
def le(a,b):return f'(<= {aa(a).smt()} {aa(b).smt()})'
def AND(*f):return '(and '+' '.join(f)+')'
def OR(*f):return '(or '+' '.join(f)+')'
def oneof(a,*bs):return OR(*(eq(a,b) for b in bs))
def pair(a,b):return AND(eq(r,a),eq(s,b))
def pt(*pairs):return OR(*(pair(a,b) for a,b in pairs))
D=eq(r,s)

def formula(typ):
 if typ=='LLL0':return pair(1,1)
 if typ=='LLL1':return AND(D,oneof(r,1,L-2))
 if typ=='LLL2':return AND(D,oneof(r,1,L-3,L-1))
 if typ=='LLL3':return AND(D,oneof(r,L-4,L-2,L-1))
 if typ=='LLLpairC':return pair(1,1)
 if typ=='LLLtriple':return AND(eq(q,L-4),OR(AND(pair(1,1),eq(t,0)),AND(pair(2,1),oneof(t,0,1))))
 if typ=='LLLpairO':return OR(AND(D,eq(q,L-3),eq(t,0)),AND(pair(2,1),eq(q,L-3),oneof(t,0,1)),AND(D,oneof(r,2,3),eq(q,L-3),eq(t,1)),AND(D,eq(q,L-r-1),eq(t,0)),pair(L-2,L-2),AND(pair(L-1,L-1),eq(q,L-3),eq(t,3)))
 if typ=='LLR0O':return pt((1,1),(2,1),(2,2),(4,2))
 if typ=='LLR1O':return OR(D,eq(r,s+2),pt((2,1),(3,2)))
 if typ=='LLR2O':return OR(D,pt((4,2),(L-2,L-4)))
 if typ=='LLR0C':return pt((1,1),(L-1,1),(L-1,L-1))
 if typ=='LLR1C':return OR(pair(1,1),eq(r,L-2),AND(eq(r,L-1),oneof(s,1,2,L-2,L-1)))
 if typ=='LLR2C':return OR(AND(eq(r,L-3),oneof(s,L-6,L-4,L-3)),AND(eq(r,L-2),oneof(s,L-3,L-2)),AND(eq(r,L-1),le(L-4,s)))
 if typ=='LLRpairO':return OR(AND(pair(1,1),eq(q,L-3),eq(t,0)),AND(pair(2,1),eq(q,L-3),oneof(t,0,1)),pair(2,2),AND(pair(3,2),OR(AND(eq(q,L-4),eq(t,0)),AND(eq(q,L-3),oneof(t,0,1,2)))))
 if typ=='LLRpairC':return OR(pair(L-1,L-1),AND(pair(2,1),eq(q,L-3),eq(t,1)),AND(eq(t,0),OR(
  AND(pt((1,1),(2,1),(L-2,1),(L-1,1),(L-1,2)),eq(q,L-3)),
  AND(D,oneof(q,L-r-1,L-r)),
  AND(eq(r,s+1),eq(q,L-s-1)),
  AND(pair(4,3),eq(q,L-3)),
  AND(eq(s,1),oneof(q,r-1,r-2),oneof(q,L-r,L-r-1)),
  AND(eq(r,L-1),eq(q,L-s-1)))))
 raise ValueError(typ)


# Fixed certificate cover; no numeric search or finite radix cutoff is used.
def verify():
 import base64,zlib
 if not __debug__:raise RuntimeError('Assertions must be enabled')
 data=json.loads(zlib.decompress(base64.b64decode(Path(__file__).with_name('c8_certificate_data.b64').read_text())))
 assert set(data)==set(TYPES)
 total=Counter()
 for typ in TYPES:
  sol=Solver(NAMES);sol.add(*domain(typ));yes=[];no=[]
  for point,verdict,words in data[typ]:
   p=tuple(point);kind={'a':'accept','r':'reject'}[verdict]
   # Ensure the representative itself satisfies the placement domain.
   sol.push();sol.add(*(f'(= {n} {v})' for n,v in zip(NAMES,p)));assert sol.model()==p;sol.pop()
   tr=certificate(typ,p,(kind,words));g=tr.guard()
   (yes if verdict=='a' else no).append(g);total[kind]+=1
  # Coverage and equivalence to the concise classification, exact QF_LIA.
  sol.push();sol.add('(not '+OR(*(yes+no))+')');assert sol.model() is None;sol.pop()
  sol.push();sol.add(OR(*yes),OR(*no));assert sol.model() is None;sol.pop()
  f=formula(typ)
  sol.push();sol.add(f,'(not '+OR(*yes)+')');assert sol.model() is None;sol.pop()
  sol.push();sol.add('(not '+f+')',OR(*yes));assert sol.model() is None;sol.pop()
  print('VERIFIED',typ,len(yes),len(no),flush=True)
 print('PASS',dict(total),'all L >= 9, all placement domains',flush=True)

if __name__=='__main__':verify()
