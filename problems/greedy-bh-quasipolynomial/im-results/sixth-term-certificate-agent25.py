"""Exact certificate of the sixth positive greedy B_h term.
Run with Python 3 and libz3.so.4 (Z3 generates proofs, not a trusted oracle).
All coverage proof steps are independently checked in exact rational arithmetic.
"""
from itertools import product
from fractions import Fraction as F
from math import gcd,lcm
from functools import lru_cache
from dataclasses import dataclass
from collections import Counter
import re,sys,time,ctypes as C

# Digit slopes and intercepts, in descending order.
A=[(16,6,7,23,1),(16,8,6,18,24),(16,6,1,7,23),(16,6,7,23,7),(16,6,1,23,7)]
B=[(0,0,-1,0,1,2),(1,0,0,1,1,2),(2,1,0,1,0,3),(3,1,0,0,3,1),(0,2,0,0,4,3),(1,2,1,2,3,5),(2,3,1,1,1,6),(3,4,0,2,6,2),(2,4,2,1,1,7),(3,4,1,2,8,2),(0,5,1,2,9,3),(1,5,3,3,7,10),(0,6,2,3,10,2),(4,7,2,1,10,4),(2,7,3,1,3,12),(1,7,4,4,9,13),(0,8,3,3,13,3),(3,9,2,4,14,4),(2,9,4,1,4,15),(3,10,3,5,15,5),(2,11,3,2,4,17),(1,10,6,5,13,18),(0,11,4,5,18,3),(3,12,4,5,18,6),(2,13,4,2,5,20),(4,13,5,1,19,7),(2,14,5,1,6,21),(3,14,4,6,22,6),(0,15,4,6,23,4),(3,15,5,7,23,7)]
G5=[[(4,0),(1,0),(1,0),(1,1)],[(4,0),(1,1),(1,0),(5,2)],[(4,1),(1,1),(1,0),(1,1)],[(4,2),(1,0),(1,1),(5,3)],[(4,3),(1,0),(1,1),(1,2)],[(4,3),(1,1),(1,1),(5,5)]]
def padd(*v):return (sum(x[0] for x in v),sum(x[1] for x in v))
def pmul(k,v):return k*v[0],k*v[1]
def psub(v,w):return padd(v,pmul(-1,w))
def affine(r):
 h=(30,r);g2=[(30,r+1)];g3=[h,(0,1)];g4=[(15,(r+3)//2-1),(15,r-(r+1)//2),(15,r//2+1)]
 g5=[(a*5,a*(r//6)+b) for a,b in G5[r%6]]
 p,*b=B[r];g6=list(zip(A[p],b));return h,[g2,g3,g4,g5],g6

def interval(qs,n0=1):
 lo=n0;hi=None
 for a,b in qs: # a*n+b<=0
  if a==0:
   if b>0:return None
  elif a>0:hi=(-b)//a if hi is None else min(hi,(-b)//a)
  else:lo=max(lo,-((-b)//(-a)))
  if hi is not None and hi<lo:return None
 return lo,hi

def signed(prev,d,w):
 e=list(d[::-1])
 for j,s in enumerate(w,1):
  e[j]=padd(e[j],(0,s))
  for i,c in enumerate(prev[j-1][::-1]):e[i]=psub(e[i],pmul(s,c))
 return e

def test(r,n0=1):
 h,prev,d=affine(r)
 for a in d: assert interval([padd(a,(0,1))],n0) is None
 assert interval([psub(pmul(2,d[0]),h)],n0) is None
 for j,g in enumerate(prev,1):
  ds=d[-j:];eqs=[]
  for a,b in zip(ds,g):
   diff=psub(a,b)
   assert interval([*eqs,psub((0,1),diff)],n0) is None,(r,j,d,g)
   eqs.extend([diff,pmul(-1,diff)])
  assert interval(eqs,n0) is None
 tested=0
 for w in product(range(-8,9),range(-7,8),range(-4,5),range(-1,3)):
  e=signed(prev,d,w);tested+=1
  nlim=interval([psub(v,h) for v in e]+[padd(pmul(-1,v),psub((0,1),h)) for v in e],n0)
  if nlim is None:continue
  q=[]
  for mask in range(1,32):
   s=padd(*(v for i,v in enumerate(e) if mask>>i&1));q.extend([psub(s,h),psub(pmul(-1,s),psub(h,(0,1)))])
  lim=interval(q,n0)
  if lim is not None:return False,w,lim
 return True,tested

D=5
Z=(0,)*6
n,a,b,c,d=[tuple(int(i==j) for i in range(6)) for j in range(5)]
def const(k): return (0,0,0,0,0,k)
def plus(*v):return tuple(map(sum,zip(*v))) if v else Z
def scale(k,v):return tuple(k*x for x in v)
def sub(x,y):return plus(x,scale(-1,y))
def aff(v):return plus(scale(v[0],n),const(v[1]))
def le(x,y):return sub(x,y)
def eq(x,y):return (le(x,y),le(y,x))
def lt(x,y):return le(plus(x,const(1)),y)

def lex_branches(xs,ys):return [tuple(q for j in range(i) for q in eq(xs[j],ys[j]))+(lt(xs[i],ys[i]),) for i in range(len(xs))]
W=((-2,-1,2,1),(-2,0,0,2),(-1,-1,1,1),(-1,-1,2,0),(-1,-1,2,1),(-1,0,0,1),(-1,0,0,2),(-1,0,1,1),(-1,0,2,0),(-1,1,0,1),(0,-1,1,1),(0,-1,2,0),(0,0,0,0),(0,0,0,1),(0,0,0,2),(0,0,1,0),(0,0,1,1),(0,0,2,0),(0,1,-1,1),(0,1,0,0),(0,1,0,1),(0,1,1,0),(1,0,0,0),(1,0,0,1),(1,0,1,0),(1,1,-1,1),(1,1,-1,2),(1,1,0,0),(1,1,0,1))
def witness(r,mode,w):
 h,prev,g6=affine(r);h=aff(h);prev=[[aff(x) for x in p] for p in prev];g6=[aff(x) for x in g6]
 top=plus(g6[0],const(-1)) if mode=='previous' else g6[0]
 e=[d,c,b,a,top]
 for j,s in enumerate(w,1):
  e[j]=plus(e[j],const(s))
  for i,q in enumerate(prev[j-1][::-1]):e[i]=sub(e[i],scale(s,q))
 p=sub(h,e[-1]);m=plus(h,const(-1))
 good=[le(Z,e[-1]),le(e[-1],h)]
 for mask in range(1,16):
  t=plus(*(v for i,v in enumerate(e[:-1]) if mask>>i&1));good.extend([le(t,p),le(scale(-1,t),m)])
 return tuple(good)
def bad(q):return plus(scale(-1,q),const(1))

def cnf(r,mode,branch=0):
 h,prev,g6=affine(r);h=aff(h);prev=[[aff(x) for x in p] for p in prev];g6=[aff(x) for x in g6]
 base=(le(const(1),n),le(Z,a),le(Z,b),le(Z,c),le(Z,d),le(d,h),le(c,prev[1][0]),le(b,prev[2][0]),le(a,prev[3][0]))
 if mode=='prefix':base+=lex_branches((a,b,c,d),g6[1:])[branch]
 cs=[(q,) for q in base]+[tuple(bad(q) for q in witness(r,mode,w)) for w in W]
 out=[]
 for clause in cs:
  cc=[];sat=False
  for q in clause:
   q=norm(q)
   if not any(q[:-1]):
    if q[-1]<=0:sat=True;break
   else:cc.append(q)
  if not sat:out.append(tuple(dict.fromkeys(cc)))
 return out

def smt(q):
 terms=[]
 for v,k in zip('nabcd',q[:-1]):
  if k==1:terms.append(v)
  elif k==-1:terms.append(f'(- {v})')
  elif k:terms.append(f'(* {k} {v})')
 e=terms[0] if len(terms)==1 else '(+ '+' '.join(terms)+')'
 return f'(<= {e} {-q[-1]})'
def make(r,mode,branch=0):
 cs=cnf(r,mode,branch)
 q=['(set-option :produce-proofs true)','(set-option :timeout 10000)','(set-logic QF_LRA)']+['(declare-const '+v+' Real)' for v in 'nabcd']
 for cl in cs:
  cc=[smt(a) for a in cl];q.append('(assert '+(cc[0] if len(cc)==1 else '(or '+' '.join(cc)+')')+')')
 q+=['(check-sat)','(get-proof)']
 return '\n'.join(q)

# Independent exact checker for the restricted Z3 QF_LRA proof grammar.
def add(*v):return tuple(map(sum,zip(*v))) if v else Z
def mul(k,v):return tuple(k*x for x in v)
def norm(v):
 den=lcm(*(x.denominator if isinstance(x,F) else 1 for x in v));v=tuple(int(x*den) for x in v);g=gcd(*v);return tuple(x//g for x in v) if g>1 else v

def lit(v,strict=False):
 v=norm(v)
 if not any(v[:-1]):return v[-1]<0 if strict else v[-1]<=0
 return ('lit',v,strict)
def neg(x):
 if isinstance(x,bool):return not x
 if x[0]=='lit':return lit(mul(-1,x[1]),not x[2])
 if x[0]=='or':return conj(*(neg(v) for v in x[1]))
 if x[0]=='and':return disj(*(neg(v) for v in x[1]))
 if x[0]=='not':return x[1]
 return ('not',x)
def combine(tag,identity,xs):
 out=set()
 for x in xs:
  if x==identity:continue
  if x==(not identity):return not identity
  if isinstance(x,tuple) and x[0]==tag:out.update(x[1])
  else:out.add(x)
 if any(neg(x) in out for x in out):return not identity
 if not out:return identity
 if len(out)==1:return next(iter(out))
 return tag,frozenset(out)
def disj(*xs):return combine('or',False,xs)
def conj(*xs):return combine('and',True,xs)
def clause(x):
 if x is False:return frozenset()
 if isinstance(x,tuple) and x[0]=='or':return x[1]
 return frozenset([x])

def simpl(qs):
 best={}
 for v,st in qs:
  v=norm(v)
  if not any(v[:-1]):
   if v[-1]>0 or (v[-1]==0 and st):return None
   continue
  a,b=v[:-1],v[-1]
  if a not in best or (b,st)>best[a]:best[a]=(b,st)
 return tuple(sorted((a+(b,),st) for a,(b,st) in best.items()))
@lru_cache(maxsize=50000)
def feasible(qs):
 qs=simpl(qs)
 if qs is None:return False
 if not qs:return True
 live=[i for i in range(D) if any(v[i] for v,st in qs)]
 if not live:return True
 i=min(live,key=lambda i:sum(v[i]>0 for v,st in qs)*sum(v[i]<0 for v,st in qs))
 pos=[q for q in qs if q[0][i]>0];minus=[q for q in qs if q[0][i]<0];zero=[q for q in qs if q[0][i]==0]
 new=simpl((*zero,*((add(mul(-v[i],u),mul(u[i],v)),a or b) for u,a in pos for v,b in minus)))
 return new is not None and feasible(new)

def infeasible(xs):
 qs=[]
 for x in xs:
  if x is True:continue
  if x is False:return True
  assert x[0]=='lit',('non-literal in theory',x)
  qs.append((x[1],x[2]))
 return not feasible(tuple(sorted(qs)))
def implies_or(x,y):
 if x==y or x is False or y is True:return True
 if x is True:return infeasible([neg(v) for v in clause(y)])
 return all(infeasible([u,*[neg(v) for v in clause(y)]]) for u in clause(x))
def equiv(x,y):
 if x==y:return True
 if isinstance(x,tuple) and x[0]=='lin':return False
 if isinstance(y,tuple) and y[0]=='lin':return False
 return implies_or(x,y) and implies_or(y,x)

@dataclass(frozen=True)
class Proof:
 conclusion:object
 hypotheses:frozenset=frozenset()

stats=Counter()
class Checker:
 def __init__(self,assertions):
  self.env={'true':True,'false':False,**{v:('lin',tuple(int(i==j) for i in range(6))) for j,v in enumerate('nabcd')}}
  self.assertions=frozenset(assertions)
 def val(self,x):
  if isinstance(x,str):
   if x in self.env:return self.env[x]
   try:return ('lin',(0,0,0,0,0,F(x)))
   except Exception:raise ValueError(('unknown atom',x))
  op=x[0]
  if isinstance(op,list):
   assert op[:3]==['_','th-lemma','arith'],('unknown indexed rule',op)
   pp=[self.val(v) for v in x[1:-1]];c=self.val(x[-1]);stats['th-lemma']+=1
   assert all(isinstance(p,Proof) for p in pp)
   assert infeasible([*[p.conclusion for p in pp],*[neg(v) for v in clause(c)]]),('invalid theory lemma',pp,c)
   return Proof(c,frozenset().union(*(p.hypotheses for p in pp)))
  a=[self.val(v) for v in x[1:]]
  if op in ('+','-','*','/'):
   assert all(v[0]=='lin' for v in a),(op,a)
   vs=[v[1] for v in a]
   if op=='+':v=add(*vs)
   elif op=='-':v=mul(-1,vs[0]) if len(vs)==1 else add(vs[0],*(mul(-1,w) for w in vs[1:]))
   elif op=='*':
    v=(0,0,0,0,0,1)
    for w in vs:
     assert not any(v[:-1]) or not any(w[:-1]),('nonlinear',v,w)
     v=mul(v[-1],w) if not any(v[:-1]) else mul(w[-1],v)
   else:
    assert len(vs)==2 and not any(vs[1][:-1]);v=mul(F(1,vs[1][-1]),vs[0])
   return 'lin',v
  if op in ('<=','>=','<','>'):
   assert len(a)==2 and all(v[0]=='lin' for v in a)
   v=add(a[0][1],mul(-1,a[1][1]));return lit(v if op in ('<=','<') else mul(-1,v),op in ('<','>'))
  if op in ('=','iff'):
   assert len(a)==2;return ('eq',a[0],a[1])
  if op=='not':assert len(a)==1;return neg(a[0])
  if op=='or':return disj(*a)
  if op=='and':return conj(*a)
  stats[op]+=1
  if op=='asserted':
   assert len(a)==1 and a[0] in self.assertions,('asserted not input',a)
   return Proof(a[0])
  if op=='hypothesis':assert len(a)==1;return Proof(a[0],frozenset(a))
  if op in ('rewrite','monotonicity','trans','symm','refl'):
   c=a[-1];assert c[0]=='eq',(op,c)
   assert equiv(c[1],c[2]),('bad equality',op,c)
   assert all(isinstance(p,Proof) for p in a[:-1]);return Proof(c)
  if op=='mp':
   p,q,c=a;assert isinstance(p,Proof) and isinstance(q,Proof) and q.conclusion[0]=='eq'
   _,lhs,rhs=q.conclusion
   assert p.conclusion==lhs and c==rhs,('bad mp',p,q,c)
   return Proof(c,p.hypotheses|q.hypotheses)
  if op=='unit-resolution':
   ps=a[:-1];c=a[-1];assert all(isinstance(p,Proof) for p in ps)
   left=set(clause(ps[0].conclusion))
   for p in ps[1:]:
    unit=p.conclusion
    assert len(clause(unit))==1,('not unit',unit)
    left.discard(neg(unit))
   assert left<=clause(c),('bad unit resolution',left,clause(c))
   return Proof(c,frozenset().union(*(p.hypotheses for p in ps)))
  if op=='lemma':
   p,c=a;assert isinstance(p,Proof) and p.conclusion is False
   discharged={h for h in p.hypotheses if neg(h) in clause(c)}
   return Proof(c,p.hypotheses-discharged)
  raise ValueError(('unknown proof rule',op))
 def check(self,s):
  toks=re.findall(r'[^\s()]+|[()]',s);stack=[[]]
  for t in toks:
   if t=='(':stack.append([])
   elif t==')':v=stack.pop();stack[-1].append(v)
   else:stack[-1].append(t)
  assert len(stack)==1 and stack[0][0]=='unsat'
  body=stack[0][1][1];assert body[0]=='proof';x=body[1]
  while isinstance(x,list) and x[0]=='let':
   assert len(x)==3
   bs=[(k,self.val(v)) for k,v in x[1]]
   self.env.update(bs);x=x[2]
  p=self.val(x);assert p==Proof(False),('final proof not closed',p)
  return True

z=C.CDLL('libz3.so.4')
z.Z3_mk_config.restype=C.c_void_p
z.Z3_mk_context.argtypes=[C.c_void_p]; z.Z3_mk_context.restype=C.c_void_p
z.Z3_del_config.argtypes=[C.c_void_p]
z.Z3_del_context.argtypes=[C.c_void_p]
z.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p]; z.Z3_eval_smtlib2_string.restype=C.c_char_p
def run(q):
 cfg=z.Z3_mk_config(); ctx=z.Z3_mk_context(cfg); z.Z3_del_config(cfg)
 try:return z.Z3_eval_smtlib2_string(ctx,q.encode()).decode()
 finally:z.Z3_del_context(ctx)

if __name__=='__main__':
 for r in (list(map(int,sys.argv[1:])) or range(30)):
  out=test(r);assert out==(True,9180),out
  t=time.time();counts=Counter()
  for mode in ('previous','prefix'):
   for branch in range(1 if mode=='previous' else 4):
    stats.clear();assertions=[disj(*(lit(q) for q in cl)) for cl in cnf(r,mode,branch)]
    s=run(make(r,mode,branch));assert Checker(assertions).check(s);counts.update(stats)
  print(r,'PASS',out[1],counts['th-lemma'],counts['unit-resolution'],counts['lemma'],round(time.time()-t,3),flush=True)
