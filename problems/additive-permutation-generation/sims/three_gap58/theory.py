import sys,re,json,os,ctypes,itertools as it,math,time,functools,collections
from fractions import Fraction as F
sys.setrecursionlimit(100000)
def parse(s):
 ts=re.findall(r'\(|\)|[^\s()]+',s);i=0
 def p():
  nonlocal i
  t=ts[i];i+=1
  if t!='(':return t
  a=[]
  while ts[i]!=')':a.append(p())
  i+=1;return a
 a=p();assert i==len(ts);return a

# Small exact affine-expression compiler. Atom key is sorted nonzero integer coefficients,
# including the constant key ''.  Formulas are tuples; atom int index >=0, negative via ('not',x).
def aff(x):return {'':F(x)} if x else {}
def ap(a,b,k=1):
 c=dict(a)
 for n,v in b.items():
  c[n]=c.get(n,0)+k*v
  if c[n]==0:del c[n]
 return c
def am(a,k):return {n:v*k for n,v in a.items() if v*k}
def key(a):return tuple(sorted(a.items()))
def fromkey(k):return dict(k)
def neg(f):
 if isinstance(f,bool):return not f
 if isinstance(f,tuple) and f[0]=='not':return f[1]
 return ('not',f)
def And(*fs):
 a=[]
 for f in fs:
  if f is False:return False
  if f is True:continue
  if isinstance(f,tuple) and f[0]=='and':a.extend(f[1:])
  else:a.append(f)
 a=list(dict.fromkeys(a))
 if any(neg(f) in a for f in a):return False
 return ('and',*a) if len(a)>1 else a[0] if a else True
def Or(*fs):
 a=[]
 for f in fs:
  if f is True:return True
  if f is False:continue
  if isinstance(f,tuple) and f[0]=='or':a.extend(f[1:])
  else:a.append(f)
 a=list(dict.fromkeys(a))
 if any(neg(f) in a for f in a):return True
 return ('or',*a) if len(a)>1 else a[0] if a else False
def Iff(a,b):return And(Or(neg(a),b),Or(neg(b),a))

def smt_aff(a):
 terms=[]
 for n,v in sorted(a.items()):
  assert v.denominator==1
  v=int(v)
  if n=='':terms.append(str(v) if v>=0 else f'(- {-v})')
  elif v==1:terms.append(n)
  elif v==-1:terms.append(f'(- {n})')
  elif v>0:terms.append(f'(* {v} {n})')
  else:terms.append(f'(* (- {-v}) {n})')
 return '0' if not terms else terms[0] if len(terms)==1 else '(+ '+' '.join(terms)+')'
def lean_aff(a):
 terms=[]
 for n,v in sorted(a.items()):
  assert v.denominator==1;v=int(v)
  if n=='':terms.append(str(v) if v>=0 else f'(-{-v})')
  elif v==1:terms.append(n)
  elif v==-1:terms.append(f'(-{n})')
  else:terms.append(f'({v} * {n})' if v>0 else f'(-{-v} * {n})')
 return '0' if not terms else '('+' + '.join(terms)+')'
class Compiler:
 def __init__(self,j):
  self.ints=[];self.props=[];self.defs={};self.minvars={};self.minclauses=[];self.atoms=[];self.atommap={};self.fresh=0;self.proofdefs={};self.minnames=[]
  for d in j['decs']:
   v=parse(d);(self.ints if v[-1]=='Int' else self.props).append(v[1])
  self.intset=set(self.ints);self.propset=set(self.props)
  for d in j['defs']:
   v=parse(d);self.defs[v[1]]=v[-1]
  self.orig=[self.form(parse(j['asserts'][i])) for i in j['core']]
  self.base=self.minclauses+self.orig
 def resolve(self,x):
  while isinstance(x,str) and x in self.proofdefs:x=self.proofdefs[x]
  return x
 def numeric(self,x):
  x=self.resolve(x)
  if isinstance(x,str):
   if x in self.defs:return self.numeric(self.defs[x])
   if x in self.intset:return {x:F(1)}
   try:return aff(F(x))
   except:raise ValueError(('unknown arithmetic symbol',x))
  f,*args=x
  if f=='+':return functools.reduce(ap,map(self.numeric,args),{})
  if f=='-':
   aa=self.numeric(args[0]);return am(aa,-1) if len(args)==1 else functools.reduce(lambda a,b:ap(a,b,-1),map(self.numeric,args[1:]),aa)
  if f=='*':
   aa=self.numeric(args[0]);bb=self.numeric(args[1]);
   if set(aa)<=set(['']):return am(bb,aa.get('',0))
   if set(bb)<=set(['']):return am(aa,bb.get('',0))
   raise ValueError(('nonlinear',x))
  if f=='/':
   aa=self.numeric(args[0]);bb=self.numeric(args[1]);assert set(bb)<=set(['']);return am(aa,1/bb[''])
  if f in ['mn','mx']:
   aa=self.numeric(args[0]);bb=self.numeric(args[1]);ka,kb=sorted([key(aa),key(bb)]);k=(f,ka,kb)
   if k not in self.minvars:
    n=f'mm{self.fresh}';self.fresh+=1;self.intset.add(n);self.ints.append(n);self.minvars[k]=n;self.minnames.append((n,f,aa,bb));z={n:F(1)}
    za=self.le(z,aa);zb=self.le(z,bb);az=self.le(aa,z);bz=self.le(bb,z)
    self.minclauses.extend([za,zb,Or(az,bz)] if f=='mn' else [az,bz,Or(za,zb)])
   return {self.minvars[k]:F(1)}
  if f=='to_real':return self.numeric(args[0])
  raise ValueError(('unknown arith',x))
 def norm(self,a):
  # Clear denominators exactly. Divide coefficients by their gcd and round constant upwards, valid for integer variables.
  den=math.lcm(*(v.denominator for v in a.values())) if a else 1
  aa={n:int(v*den) for n,v in a.items() if v}
  g=math.gcd(*(v for n,v in aa.items() if n)) if any(n for n in aa) else 0
  if g==0:return aa.get('',0)<=0
  bb={n:v//g for n,v in aa.items() if n};c=aa.get('',0);cc=-((-c)//g)
  if cc:bb['']=cc
  return tuple(sorted(bb.items()))
 def le(self,a,b):
  k=self.norm(ap(a,b,-1))
  if isinstance(k,bool):return k
  inv=self.norm(ap(am(dict(k),-1),aff(1)))
  assert not isinstance(inv,bool)
  positive=k<=inv;canon=k if positive else inv
  if canon not in self.atommap:
   self.atommap[canon]=len(self.atoms);self.atoms.append(canon)
  idx=self.atommap[canon];return idx if positive else neg(idx)
 def form(self,x):
  x=self.resolve(x)
  if isinstance(x,str):
   if x=='true':return True
   if x=='false':return False
   if x in self.propset:return x
   raise ValueError(('unknown formula',x))
  f,*a=x
  if f=='not':return neg(self.form(a[0]))
  if f=='and':return And(*map(self.form,a))
  if f=='or':return Or(*map(self.form,a))
  if f=='=>':return Or(neg(self.form(a[0])),self.form(a[1]))
  if f in ['=','iff','~']:
   try:aa=self.numeric(a[0]);bb=self.numeric(a[1]);return And(self.le(aa,bb),self.le(bb,aa))
   except ValueError:return Iff(self.form(a[0]),self.form(a[1]))
  if f in ['<=','<','>=','>']:
   aa=self.numeric(a[0]);bb=self.numeric(a[1]);
   if f in ['>=','>']:aa,bb=bb,aa
   if f in ['<','>']:
    delta=ap(aa,bb,-1);den=math.lcm(*(v.denominator for v in delta.values())) if delta else 1
    return self.le(ap(am(delta,den),aff(1)),{})
   return self.le(aa,bb)
  if f=='distinct':return neg(self.form(['=',*a]))
  if f=='ite':
   c=self.form(a[0]);return Or(And(c,self.form(a[1])),And(neg(c),self.form(a[2])))
  raise ValueError(('unknown formula op',x))
 def fmt(self,f,arith=False):
  if f is True:return 'true'
  if f is False:return 'false'
  if isinstance(f,int):return f'(<= {smt_aff(dict(self.atoms[f]))} 0)' if arith else f'u{f}'
  if isinstance(f,str):return f
  return '('+f[0]+' '+' '.join(self.fmt(v,arith) for v in f[1:])+')'
 def leanfmt(self,f,arith=False,prop=False):
  if f is True:return 'True' if prop else 'true'
  if f is False:return 'False' if prop else 'false'
  if isinstance(f,int):
   a=f'({lean_aff(dict(self.atoms[f]))} ≤ 0)'
   return a if prop else f'(decide {a})' if arith else f'u{f}'
  if isinstance(f,str):return f
  op,*a=f
  if op=='not':return ('¬' if prop else '!')+f'({self.leanfmt(a[0],arith,prop)})'
  sep={'and':' ∧ ' if prop else ' && ','or':' ∨ ' if prop else ' || '}[op]
  return '('+sep.join(self.leanfmt(v,arith,prop) for v in a)+')'
 def arith_raw(self,proof=True,timeout=30000):
  return '\n'.join([f'(set-option :timeout {timeout})']+(['(set-option :produce-proofs true)'] if proof else [])+[f'(declare-const {n} Real)' for n in self.ints]+[f'(declare-const {n} Bool)' for n in self.props]+['(assert '+self.fmt(f,True)+')' for f in self.base]+['(check-sat)'])
 def sat_raw(self,lemmas,timeout=30000):
  return '\n'.join([f'(set-option :timeout {timeout})','(set-option :produce-models true)']+[f'(declare-const u{i} Bool)' for i in range(len(self.atoms))]+[f'(declare-const {n} Bool)' for n in self.props]+['(assert '+self.fmt(f)+')' for f in self.base+lemmas]+['(check-sat)'])

class Z3:
 def __init__(self,proof=False):
  z=self.z=ctypes.CDLL('libz3.so.4');z.Z3_mk_config.restype=ctypes.c_void_p;z.Z3_set_param_value.argtypes=[ctypes.c_void_p,ctypes.c_char_p,ctypes.c_char_p];z.Z3_mk_context.argtypes=[ctypes.c_void_p];z.Z3_mk_context.restype=ctypes.c_void_p;z.Z3_eval_smtlib2_string.argtypes=[ctypes.c_void_p,ctypes.c_char_p];z.Z3_eval_smtlib2_string.restype=ctypes.c_char_p;z.Z3_del_context.argtypes=[ctypes.c_void_p];z.Z3_del_config.argtypes=[ctypes.c_void_p]
  cfg=z.Z3_mk_config();
  if proof:z.Z3_set_param_value(cfg,b'proof',b'true')
  self.ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
 def eval(self,s):return self.z.Z3_eval_smtlib2_string(self.ctx,s.encode()).decode().strip()
 def close(self):self.z.Z3_del_context(self.ctx)

def extract(C,p):
 tree=parse(p);env={};theory=[];failed=[]
 # Gather all let bindings and arithmetic lemma occurrences. Z3 proof variable names are globally unique in a proof.
 def walk(x):
  if not isinstance(x,list):return
  if x and x[0]=='let':
   for name,val in x[1]:
    if name in env and env[name]!=val:raise ValueError(('shadow',name))
    env[name]=val;walk(val)
   walk(x[2]);return
  if x and isinstance(x[0],list) and 'th-lemma' in x[0]:theory.append(x)
  for y in x:walk(y)
 walk(tree);C.proofdefs=env
 def concl(x):
  x=C.resolve(x)
  if not isinstance(x,list) or len(x)<2:raise ValueError(('bad proof',x))
  return x[-1]
 lem=[]
 for l in theory:
  try:
   pr=[C.form(concl(x)) for x in l[1:-1]];co=C.form(l[-1]);f=Or(neg(And(*pr)),co)
   # arithmetic-only
   def atomonly(v):return isinstance(v,(bool,int)) or isinstance(v,tuple) and all(atomonly(w) for w in v[1:])
   if not atomonly(f):raise ValueError(('nonarith lemma',f))
   if f is not True:lem.append(f)
  except Exception as e:failed.append((str(e),str(l)[:300]))
 C.proofdefs={};return list(dict.fromkeys(lem)),len(theory),failed

def dd(C,lemmas,maxit=10000):
 # Incremental SAT + arithmetic solver. This fallback supplies any theory lemmas not exposed in Z3 proof.
 a=Z3();s=Z3()
 a.eval('\n'.join(['(set-option :produce-unsat-cores true)','(set-option :timeout 10000)']+[f'(declare-const {n} Real)' for n in C.ints]+[f'(declare-const u{i} Bool)' for i in range(len(C.atoms))]+[f'(assert (= u{i} (<= {smt_aff(dict(k))} 0)))' for i,k in enumerate(C.atoms)]))
 stat=s.eval(C.sat_raw(lemmas,10000));T=time.time()
 for n in range(maxit):
  if stat=='unsat':s.close();a.close();return lemmas,n
  if stat!='sat':raise RuntimeError(('SAT solver status',stat))
  vals=s.eval('(get-value ('+' '.join(f'u{i}' for i in range(len(C.atoms)))+'))')
  pairs=parse(vals);ass=[v if b=='true' else f'(not {v})' for v,b in pairs]
  chk=a.eval('(check-sat-assuming ('+' '.join(ass)+'))')
  if chk!='unsat':raise RuntimeError(('arithmetic solver status',chk))
  core=parse(a.eval('(get-unsat-core)'));l=[]
  for v in core:
   if isinstance(v,list):l.append(int(v[1][1:]))
   else:l.append(neg(int(v[1:])))
  f=Or(*l);lemmas.append(f);stat=s.eval('(assert '+C.fmt(f)+')\n(check-sat)')
  if n%500==499:print('DPLL',n+1,'elapsed',round(time.time()-T,1),flush=True)
 raise RuntimeError('DPLL limit')

def cert(j):
 C=Compiler(j);print('compiled',len(C.ints),len(C.atoms),len(C.base),flush=True);T=time.time()
 z=Z3(True);a=z.eval(C.arith_raw());print('arith status',a,'elapsed',round(time.time()-T,2),flush=True)
 if a!='unsat':raise RuntimeError(a)
 p=z.eval('(get-proof)');z.close();print('proof len',len(p),flush=True)
 lems,n,fail=extract(C,p);print('extracted',len(lems),'of',n,'failed',len(fail),'atoms',len(C.atoms),flush=True);print('failed examples',fail[:2],flush=True)
 # Extracted proof nodes can depend on locally discharged hypotheses. Retain only
 # standalone arithmetic tautologies (Lean independently checks each afterward).
 z=Z3();z.eval('\n'.join(f'(declare-const {n} Int)' for n in C.ints));valid=[]
 for l in lems:
  status=z.eval('(push)\n(assert (not '+C.fmt(l,True)+'))\n(check-sat)\n(pop)')
  if status=='unsat':valid.append(l)
 z.close();print('standalone lemmas',len(valid),'of',len(lems),flush=True);lems=valid
 z=Z3();status=z.eval(C.sat_raw(lems));z.close();print('SAT status after lemmas',status,flush=True)
 if status!='unsat':lems,n=dd(C,lems);print('DPLL added',n,flush=True)
 return C,lems

def genlean(C,lems,name):
 out=['import Lean','import Std.Tactic.BVDecide','set_option linter.unusedVariables false','set_option linter.unusedSimpArgs false','set_option maxHeartbeats 0','set_option maxRecDepth 100000',f'namespace Cert_{name}']
 # pure Boolean certificate, all arithmetic atoms abstracted
 out.append('theorem boolean_unsat ('+' '.join(f'u{i}' for i in range(len(C.atoms)))+' : Bool) ('+' '.join(C.props)+' : Bool)')
 for i,f in enumerate(C.base+lems):out.append(f'  (b{i} : {C.leanfmt(f)} = true)')
 out.append('  : False := by bv_decide')
 # Each arithmetic lemma checked separately by omega, then boolean_unsat instantiated with decide.
 for i,f in enumerate(lems):
  # only relevant integer variables for each lemma, avoids huge repeated parameter lists
  used=set()
  def walk(v):
   if type(v) is int:used.update(n for n,_ in C.atoms[v] if n)
   elif isinstance(v,tuple):
    for w in v[1:]:walk(w)
  walk(f);params=[n for n in C.ints if n in used]
  out.append(f'theorem arith{i} ({" ".join(params)} : Int) : {C.leanfmt(f,arith=True)} = true := by')
  # simp turns boolean expressions into propositional comparisons.
  out.append('  simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true\', Bool.and_eq_false_iff, Bool.or_eq_false_iff, Bool.not_eq_false\', decide_eq_true_eq, decide_eq_false_iff_not]')
  out.append('  omega')
 # We leave explicit min/max defining inequalities among hypotheses, all of which are necessary; no unproven lemma.
 out.append('theorem contradiction ('+' '.join(C.ints)+' : Int) ('+' '.join(C.props)+' : Bool)')
 for i,f in enumerate(C.base):out.append(f'  (h{i} : {C.leanfmt(f,arith=True)} = true)')
 out.append('  : False := by')
 out.append('  apply boolean_unsat '+' '.join(f'(decide ({lean_aff(dict(k))} ≤ 0))' for k in C.atoms)+' '+' '.join(C.props))
 for i in range(len(C.base)):out.append(f'  · exact h{i}')
 for i,f in enumerate(lems):
  used=set()
  def walk(v):
   if type(v) is int:used.update(n for n,_ in C.atoms[v] if n)
   elif isinstance(v,tuple):
    for w in v[1:]:walk(w)
  walk(f);params=[n for n in C.ints if n in used]
  out.append(f'  · exact arith{i} '+ ' '.join(params))
 out.append('#print axioms contradiction');out.append('end Cert_'+name);out.append('')
 return '\n'.join(out)

