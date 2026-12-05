#!/usr/bin/env python3
"""Exact all-radix weight-nine equality classification, Agent5 2026-12-05.
Python 3 + system libz3; no finite radix cutoff. Run with assertions enabled.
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
NAMES=('L','r','s','q','t','v','w')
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
def aa(x):return x if isinstance(x,A) else A((x,)+(0,)*7)
L,r,s,q,t,v,w=(A(tuple(int(i==j) for i in range(8))) for j in range(1,8))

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
 def section(self,U,R,d=None,relax=False):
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
     for k in range(-5,6):self.add(b-dr+k*L,'distinct')
   return self.combine((a,v) for a,b,v in sel)
  reps=[];out={}
  for di,vs in sorted(groups.items()):
   dr=vs[0][1];self.add(dr,'>=');self.add(L-1-dr,'>=')
   for a,b,v in vs:self.add(b-dr)
   if not relax:
    for e in reps:self.add(dr-e,'distinct')
   reps.append(dr);out[di]=self.combine((a,v) for a,b,v in vs)
  return out

def compositions(n):
 if n==0:yield ()
 for m in range(2,n+1):
  for tail in compositions(n-m):yield (m,)+tail

def side_types(n):
 for o in range(n+1):
  for c in range(n-o+1):
   for runs in compositions(n-o-c):yield (o,c,runs)

def typename(T):return '-'.join(str(o)+str(c)+''.join(map(str,rs)) for o,c,rs in T)
TYPES_MAP={typename((a,b)):(a,b) for n in (4,3,2) for a in side_types(n) for b in side_types(4-n)}
TYPES=list(TYPES_MAP)
VARS=((q,t),(v,w))
def poly(typ):
 U=[(0,0,1),(1,0,1),(L-1,r,1),(L,s,1),(2*L-1,0,1),(2*L,0,1),(L,0,-1)]
 idx=0
 for side,(o,c,runs) in enumerate(TYPES_MAP[typ]):
  R=r if side==0 else L-s
  S=[(j,0,1) for j in range(2,o+2)] + [(L-1-i,R,1) for i in range(1,c+1)]
  for m in runs:
   Q,T=VARS[idx];idx+=1;S += [(Q+j,T,1) for j in range(m)]
  if side==1:S=[(2*L-a,-aa(b),co) for a,b,co in S]
  U+=S
 return tuple((aa(a),aa(b),c) for a,b,c in U)
def eq(a,b):return f'(= {aa(a).smt()} {aa(b).smt()})'
def le(a,b):return f'(<= {aa(a).smt()} {aa(b).smt()})'
def lt(a,b):return f'(< {aa(a).smt()} {aa(b).smt()})'
def OR(*f):return '(or '+' '.join(f)+')' if f else 'false'
def domain(typ):
 out=['(>= L 10)','(>= s 1)','(>= r s)','(< r L)'];idx=0
 for side,(o,c,runs) in enumerate(TYPES_MAP[typ]):
  R=r if side==0 else L-s
  last=None
  for m in runs:
   Q,T=VARS[idx];idx+=1
   out += [le(0,T),lt(T,L),le(o+2,Q),OR(lt(o+2,Q),lt(0,T)),le(Q,L-1-c-m),OR(lt(Q,L-1-c-m),lt(T,R))]
   if last is not None:
    q0,t0,m0=last;out += [le(q0+m0,Q),OR(lt(q0+m0,Q),lt(t0,T))]
   last=Q,T,m
 for Q,T in VARS[idx:]:out += [eq(Q,0),eq(T,0)]
 return out

def AND(*f):return '(and '+' '.join(f)+')'
def oneof(a,*bs):return OR(*(eq(a,b) for b in bs))
def pt(R,S,*pairs):return OR(*(AND(eq(R,a),eq(S,b)) for a,b in pairs))
def base_guard(typ):
 sides=TYPES_MAP[typ];num=sum(o+c for o,c,rs in sides);runs=sum(len(rs) for o,c,rs in sides)
 if runs==0:return 'false'
 guards=[]
 if num==1:
  for side,(o,c,rs) in enumerate(sides):
   R,S=(r,s) if side==0 else (L-s,L-r)
   if o:guards.append(pt(R,S,(L-2,L-2)))
   if c:guards.append(pt(R,S,(1,1)))
 elif num==2:
  if sum(sides[0][:2])==2 or sum(sides[1][:2])==2:
   for side,(o,c,rs) in enumerate(sides):
    R,S=(r,s) if side==0 else (L-s,L-r)
    if o==2:guards.append(pt(R,S,(L-3,L-3),(L-1,L-1)))
    elif c==2:guards.append(pt(R,S,(1,1)))
    elif o==c==1:guards.append(pt(R,S,(1,1),(L-2,L-2)))
  else:
   o,c,_=sides[0];o1,c1,_=sides[1]
   if o and o1:guards.append(oneof(r-s,0,2))
   elif c and c1:guards.append(pt(r,s,(1,1),(L-1,L-1),(L-1,1)))
   else:
    R,S=(r,s) if o else (L-s,L-r)
    guards.append(pt(R,S,(L-2,L-4),(L-2,L-2),(L-1,L-2),(L-1,L-1)))
 elif num==0:
  # Keep a free pair from an existing pair or one endpoint pair of a quadruple.
  idx=0
  for side,(o,c,rs) in enumerate(sides):
   R,S=(r,s) if side==0 else (L-s,L-r)
   for m in rs:
    Q,T=VARS[idx];idx+=1
    if m in (2,4):
     for j in (0,2) if m==4 else (0,):
      guards.append(AND(eq(Q+j,L-3),oneof(T,0,1),pt(R,S,(1,1),(2,1))))
 return OR(*guards) if guards else 'false'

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

def classify(U,L,cap=40):
 gens=[];paths=[];todo=deque([(((0,1),),())])
 while todo:
  R,word=todo.popleft()
  for d,Q in nstates(U,R,L).items():
   if not necessary(Q,L):return 'reject',word+(d,)
   if representation(Q,gens,L) is not None:continue
   gens.append(Q);paths.append(word+(d,));todo.append((Q,word+(d,)))
   if len(gens)>cap:return 'unknown',word+(d,)
 return 'accept',paths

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
 G=[replay(Trace(p),U,word) for word in data];Ng=[ns(g,p) for g in G]
 for g in G:
  for a,v in g:
   tr.add(a-(1 if v<0 else 0),'>=')
 for R in [((aa(0),1),)]+G:
  for d,Q in tr.section(U,R,relax=True).items():
   rep=representation(ns(Q,p),Ng,ls)
   assert rep is not None,(p,typ,d,ns(Q,p),Ng)
   rem=list(Q)
   for i,h in rep:rem += [(a+h,-v) for a,v in G[i]]
   rem=tr.combine(rem)
   assert all(v>=0 for a,v in rem),(p,typ,d,rem)
 return tr

def load_records():
 import base64,lzma,struct
 from pathlib import Path
 blob=lzma.decompress(base64.b64decode(Path(__file__).with_name('c9_certificate_data.b64').read_bytes()))
 i=0
 for typ in sorted(TYPES):
  n=struct.unpack_from('<H',blob,i)[0];i+=2
  points=list(zip(*(blob[i+j*n:i+(j+1)*n] for j in range(7))));i+=7*n
  rows=[]
  for p in points:
   m=blob[i];i+=1
   if m>=128:
    k=m-128;rows.append((p,'reject',tuple(blob[i:i+k])));i+=k
   else:
    paths=[]
    for _ in range(m):
     k=blob[i];i+=1;paths.append(tuple(blob[i:i+k]));i+=k
    rows.append((p,'accept',paths))
  yield typ,rows
 assert i==len(blob)

def verify():
 total=Counter()
 for typ,rows in load_records():
  ss=Solver(NAMES);ss.add(*domain(typ))
  aa=[base_guard(typ)];rr=[]
  for p,kind,data in rows:
   ss.push();ss.add(*(eq(A(tuple(int(i==j) for i in range(8))),x) for j,x in enumerate(p,1)));assert ss.model()==p;ss.pop()
   g=certificate(typ,p,(kind,data)).guard()
   (aa if kind=='accept' else rr).append(g);total[kind]+=1
  ss.push();ss.add('(not '+OR(*(aa+rr))+')');assert ss.model() is None,typ;ss.pop()
  ss.add(OR(*aa),OR(*rr));assert ss.model() is None,typ
  print('PASS',typ,len(aa)-1,len(rr),flush=True)
 assert len(TYPES)==42 and total=={'accept':798,'reject':2338},total
 print('ALL 42 DOMAINS COVERED; acceptance/rejection disjoint;',dict(total),flush=True)

if __name__=='__main__':
 if not __debug__:raise RuntimeError('Assertions must be enabled')
 verify()
