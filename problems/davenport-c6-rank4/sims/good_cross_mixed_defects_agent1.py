#!/usr/bin/env python3
"""Affine pool certificates with multiple missing scalar residues, Agent 1.

Exact RREF/Walsh/branch routines adapted from the standalone Agent 1
mass-one purity checker, ultimately A113's AlignedPoolBranch113.py.
Groups use ACTUAL binary types, including 0 for whole-pair blocks.
Variant.target=C means forbidden raw scalar totals 2,4,...,2(C-1).
Published scope is controlled by good-cross-mixed-completion-agent1.json.
Only topologies marked complete have a completed aggregate replay.
Run without python -O. Standard library only.
"""
from fractions import Fraction as F
from itertools import product,combinations
from functools import lru_cache
from math import comb,gcd,lcm
from collections import Counter
from dataclasses import dataclass
import sys,time
FAST_MODULAR=False
_DEPENDENCY_MATRICES={}

E0=(4,5,8,9)
def hit(w,g):return (w&g).bit_count()%2

@lru_cache(None)
def kraw(n,j,k):return sum((-1)**h*comb(k,h)*comb(n-k,j-h) for h in range(max(0,j-(n-k)),min(j,k)+1))
def mul(xs):
 r=1
 for x in xs:r*=x
 return r
@dataclass(frozen=True)
class Variant:
 E:tuple
 groups:tuple # (actual binary type,n, linear form with constant first)
 target:int=2
 @property
 def rows(self):return rowdata(self)
@lru_cache(None)
def rowdata(var):
 ns=[n for i,n,a in var.groups]; n=len(ns)
 rows=[]
 for k in product(*(range(v+1) for v in ns)):
  if k>tuple(v-x for v,x in zip(ns,k)):continue
  w=tuple(sum(ki*a[j] for ki,(_,_,a) in zip(k,var.groups)) for j in range(len(var.groups[0][2])))
  missing=tuple((w[0]-2*h,)+w[1:] for h in range(1,var.target))
  rows.append((k,missing))
 return tuple(rows)
@lru_cache(None)
def profs(var):
 E=var.E; U=tuple(g for g in range(4,16) if g not in E);gs=var.groups
 rows=var.rows;ns=[n for i,n,a in gs];types=[i for i,n,a in gs]
 seen=set();out=[]
 for r in (3,2,1,0):
  for Q in combinations(U,r):
   G=[sum(hit(w,g) for g in U)-2*sum(hit(w,g) for g in Q) for w in range(16)]
   if min(G)<0:continue
   modes=tuple(j for j in product(*(range(n+1) for n in ns)) if sum(j)%2==r%2 and any(G[w]+sum(n-v if hit(w,i) else v for n,v,i in zip(ns,j,types))<=4-r for w in range(16)))
   if (r%2,modes) in seen:continue
   seen.add((r%2,modes));mat=tuple(tuple(mul(kraw(n,jj,kk) for n,jj,kk in zip(ns,j,k)) for j in modes) for k,_ in rows)
   out.append((Q,mat))
 return tuple(sorted(out,key=lambda a:len(a[1][0])))

def prime_factors(n):
 n=abs(n);r=set();i=2
 while i*i<=n:
  if n%i==0:
   r.add(i)
   while n%i==0:n//=i
  i+=1
 if n>1:r.add(n)
 return r

# RREF on affine forms, variable columns first, constant last. Record primes
# where a pivot division could fail; proof tree covers all other primes.
def rref(forms, p=0):
 if not forms:return (),set()
 ex=set();bas={};d=len(forms[0]);order=list(range(1,d))+[0]
 for form in forms:
  v=[F(x) for x in form] if not p else [x%p for x in form]
  for j in order:
   if not v[j]:continue
   if j in bas:
    a=v[j];w=bas[j];v=[x-a*y for x,y in zip(v,w)] if not p else [(x-a*y)%p for x,y in zip(v,w)]
   else:
    a=v[j]
    if not p:
     ex|=prime_factors(a.numerator)|prime_factors(a.denominator);v=[x/a for x in v]
    else:
     a=pow(a,-1,p);v=[x*a%p for x in v]
    for i,w in list(bas.items()):
     a=w[j]
     if a:bas[i]=[x-a*y for x,y in zip(w,v)] if not p else [(x-a*y)%p for x,y in zip(w,v)]
    bas[j]=v;break
 # output rows ordered by pivot
 return tuple(tuple(bas[j]) for j in order if j in bas),ex

def reduce_form(f,R,p=0):
 v=list(map(F,f)) if not p else [x%p for x in f]
 for r in R:
  j=next((j for j in list(range(1,len(r)))+[0] if r[j]),None)
  if j is None:continue
  a=v[j]
  if a:v=[x-a*y for x,y in zip(v,r)] if not p else [(x-a*y)%p for x,y in zip(v,r)]
 return tuple(v)
def impossible(R):return any(r[0] and not any(r[1:]) for r in R)

def _fraction_or_modular_dependency(mat, inds, p=0):
 # Return integer (or modular) row combination yielding nonzero endpoint value.
 n=len(mat[0]);bas={}
 for i in inds:
  v=list(mat[i])+[int(i==0)]
  if p:v=[x%p for x in v]
  else:v=list(map(F,v))
  c={i:1 if p else F(1)}
  for j in range(n):
   if not v[j]:continue
   if j in bas:
    w,b=bas[j];a=v[j]
    if p:
     v=[(x-a*y)%p for x,y in zip(v,w)]
     for k,t in b.items():c[k]=(c.get(k,0)-a*t)%p
    else:
     v=[x-a*y for x,y in zip(v,w)]
     for k,t in b.items():c[k]=c.get(k,0)-a*t
   else:
    a=v[j]
    if p:
     a=pow(a,-1,p);v=[x*a%p for x in v];c={k:t*a%p for k,t in c.items() if t%p}
    else:v=[x/a for x in v];c={k:t/a for k,t in c.items() if t}
    bas[j]=(v,c);break
  else:
   if v[-1]:
    if p:return tuple(sorted((k,t) for k,t in c.items() if t)),v[-1]
    D=lcm(*(x.denominator for x in c.values()));C=[(k,int(t*D)) for k,t in c.items() if t];g=gcd(*(a for k,a in C));C=tuple(sorted((k,a//g) for k,a in C));return C,sum(a for k,a in C if k==0)
 return None

def integer_dependency(mat,inds):
 # Primitive integer elimination from the Agent 1 Davenport subtask.
 # The resulting annihilator is rechecked directly by Solver below.
 n=len(mat[0]);basis={}
 for i in inds:
  v=list(mat[i])+[int(i==0)];c={i:1}
  for j in range(n):
   x=v[j]
   if not x:continue
   if j not in basis:
    if x<0:v=[-z for z in v];c={k:-a for k,a in c.items()}
    basis[j]=(v,c);break
   b,bc=basis[j];y=b[j];common=gcd(x,y);left=y//common;right=x//common
   v=[left*z-right*w for z,w in zip(v,b)]
   c={k:left*a for k,a in c.items()}
   for k,a in bc.items():c[k]=c.get(k,0)-right*a
   c={k:a for k,a in c.items() if a}
   common=gcd(*c.values())
   if common>1:
    assert all(z%common==0 for z in v)
    v=[z//common for z in v];c={k:a//common for k,a in c.items()}
  else:
   if v[-1]:
    cert=tuple(sorted(c.items()));rhs=sum(a for k,a in cert if k==0)
    assert rhs==v[-1] and rhs!=0
    return cert,rhs
 return None

@lru_cache(maxsize=8192)
def _cached_integer_dependency(matrix_id,inds):return integer_dependency(_DEPENDENCY_MATRICES[matrix_id],inds)

@lru_cache(maxsize=8192)
def _cached_dependency(matrix_id,inds,p,fast_modular):
 mat=_DEPENDENCY_MATRICES[matrix_id]
 if not p:return _cached_integer_dependency(matrix_id,inds)
 if fast_modular:
  result=_cached_integer_dependency(matrix_id,inds)
  if result is not None:
   cert,rhs=result
   if rhs%p:
    return tuple((i,a%p) for i,a in cert if a%p),rhs%p
 return _fraction_or_modular_dependency(mat,inds,p)

def dependency(mat,inds,p=0):
 matrix_id=id(mat)
 _DEPENDENCY_MATRICES[matrix_id]=mat
 return _cached_dependency(matrix_id,tuple(inds),p,FAST_MODULAR)

def canonical_eq(f,p=0,exceptions=None):
 if p:
  a=next((x for x in f if x),0)
  return tuple(x*pow(a,-1,p)%p for x in f) if a else f
 D=lcm(*(x.denominator for x in f));v=[int(x*D) for x in f];g=gcd(*v);
 if exceptions is not None:exceptions.update(prime_factors(D)|prime_factors(g))
 v=[x//g for x in v];a=next(x for x in v if x)
 return tuple(x if a>0 else -x for x in v)

class Solver:
 def __init__(self,variants,forbidden,p=0,limit=50000,gates=()):
  self.variants=variants;self.forbidden=forbidden;self.p=p;self.limit=limit;self.memo={};self.exceptions=set();self.leaves=[];self.nodes=0;self.certcount=Counter();self.maxbranch=0;self.certdata=[];self.gates=gates;self.gatecount=0
 def solve(self,forms=()):
  R,exc=rref(forms,self.p);self.exceptions|=exc
  if R in self.memo:return self.memo[R]
  self.nodes+=1
  if self.nodes>self.limit:raise RuntimeError('node limit')
  if impossible(R) or any(not any(reduce_form(f,R,self.p)) for f in self.forbidden):self.memo[R]=True;return True
  for gate in self.gates:
   fs=tuple(reduce_form(f,R,self.p) for f in gate)
   if any(not any(f) for f in fs):continue
   branches={canonical_eq(f,self.p,self.exceptions) for f in fs if any(f[1:])}
   if not self.p:
    for f in fs:
     if not any(f[1:]):self.exceptions|=prime_factors(f[0].numerator)|prime_factors(f[0].denominator)
   self.gatecount+=1
   rr=tuple(canonical_eq(r,self.p,self.exceptions) for r in R)
   ok=True
   for f in sorted(branches):
    if not self.solve(rr+(f,)):ok=False
   self.memo[R]=ok
   return ok
  best=None
  for vi,var in enumerate(self.variants):
   eqs=[tuple(reduce_form(f,R,self.p) for f in fs) for k,fs in var.rows]
   inds=[i for i,fs in enumerate(eqs) if all(any(f) for f in fs)]
   assert 0 in inds
   for Q,M in profs(var):
    c=dependency(M,inds,self.p)
    if c:
     cert,rhs=c;branches={canonical_eq(f,self.p,self.exceptions) for i,a in cert for f in eqs[i] if any(f[1:])}
     # constant nonzero forms cannot vanish outside finitely many primes; track numerator
     if not self.p:
      const_ex=set()
      for i,a in cert:
       for f in eqs[i]:
        if not any(f[1:]):const_ex|=prime_factors(f[0].numerator)|prime_factors(f[0].denominator)
     else:const_ex=set()
     score=(len(branches),len(cert),len(M[0]))
     if best is None or score<best[0]:best=(score,vi,Q,cert,rhs,branches,const_ex)
     if not branches:break
   if best is not None and best[0][0]==0:break
  if best is None:
   self.leaves.append(R);self.memo[R]=False;return False
  sc,vi,Q,cert,rhs,branches,ce=best
  # Directly verify the annihilating row combination found by elimination.
  M=next(M for q,M in profs(self.variants[vi]) if q==Q)
  lhs=[sum(a*M[i][j] for i,a in cert) for j in range(len(M[0]))]
  endpoint=sum(a for i,a in cert if i==0)
  if self.p:
   assert all(x%self.p==0 for x in lhs) and endpoint%self.p==rhs%self.p!=0
  else:
   assert not any(lhs) and endpoint==rhs!=0
  self.exceptions|=ce|prime_factors(rhs);self.certcount[(vi,Q)]+=1;self.maxbranch=max(self.maxbranch,len(branches));self.certdata.append((R,vi,Q,cert,rhs,tuple(sorted(branches))))
  ok=True
  for f in sorted(branches):
   # R may be rational. Pass the original rows in normalized integer form.
   rr=[canonical_eq(r,self.p,self.exceptions) for r in R]
   if not self.solve(tuple(rr)+(f,)):ok=False
  self.memo[R]=ok;return ok

# Utility for easy linear-form construction.
def add(*v):return tuple(map(sum,zip(*v)))
def scale(v,s):return tuple(s*x for x in v)
def const(d,x):return (x,)+(0,)*d
def var(d,j):return (0,)+tuple(int(i==j) for i in range(d))
def V(E,groups,target=2):return Variant(tuple(E),tuple((i,n,tuple(a)) for i,n,a in groups),target)

# Type-5 defect with exactly one large good type. The other good masses
# a,b are at most one; a genuine mass>=2 defect has one exceptional position.
def build_type5(g,a,b,major,c,equal=False):
 E=(4,5,8,12); small=tuple(t for t in (4,8,12) if t!=g);h=a+b
 if equal:
  assert c==0
  one=const(1,1);u=var(1,0)
  other=add(one,scale(u,-1))
  v=add(scale(one,2*a-2),scale(u,-2*(a-b)))
  forbidden=(u,other,add(v,scale(one,-1)),add(v,one))
  variants=[]
  for split in (1,2):
   groups=[(g,2*split+1,one),(5,1,v),
           (small[0],2*a+1,u),(small[1],2*b+1,other)]
   variants.append(V(E,groups,target=h+split))
 else:
  assert c>=1 and major in (0,1)
  one=const(2,1);q=var(2,0);u=var(2,1)
  if major==0:
   other=add(one,scale(u,-1))
   v=add(scale(one,2*c+2*a-2),scale(q,-2*c),scale(u,-2*(a-b)))
   forbidden=(q,add(q,scale(one,-1)),u,other,add(v,scale(q,-1)),add(v,q))
  else:
   other=add(q,scale(u,-1))
   v=add(scale(one,2*(h+c)),scale(q,-2*(c+b+1)),scale(u,-2*(a-b)))
   forbidden=(q,add(q,scale(one,-1)),u,other,add(v,scale(one,-1)),add(v,one))
  variants=[]
  for minor_split in range(min(2,c)+1):
   for split in (1,2):
    groups=[]
    if c-minor_split:groups.append((0,c-minor_split,scale(q,2)))
    if major==0:
     groups.extend(((g,2*split+1,one),(5,1,v)))
     if minor_split:groups.append((5,2*minor_split,q))
    else:groups.extend(((5,2*split,one),(5,1,v),(g,2*minor_split+1,q)))
    groups.extend(((small[0],2*a+1,u),(small[1],2*b+1,other)))
    variants.append(V(E,groups,target=h+c+split))
 for variant in variants:
  total=tuple(sum(n*f[j] for _,n,f in variant.groups)
              for j in range(len(variant.groups[0][2])))
  assert total==const(len(total)-1,2*variant.target),(g,a,b,major,c,total)
 return tuple(variants),forbidden

def run_type5(g,a,b,major,c,p=0,equal=False,limit=50000,ratio=None):
 if g==5:
  # Constant type5, defective large type8; positive type12 is separately
  # excluded by the two A10 outlier certificates. Type5 may have mass one.
  assert a in (0,1) and b==0
  variants,forbidden=build_type5(8,a,b,major,c,equal)
  swap=lambda t: 8 if t==5 else 5 if t==8 else t
  variants=tuple(V(v.E,[(swap(t),n,f) for t,n,f in v.groups],v.target)
                 for v in variants)
  if a==1 and equal:
   # The constant type5 can have mass one; split at large type8 instead.
   one=const(1,1);u=var(1,0);v=scale(u,-2);other=add(one,scale(u,-1))
   variants=tuple(V((4,5,8,12),[(8,2*s,one),(8,1,v),(5,1,one),
                              (4,3,u),(12,1,other)],target=1+s) for s in (1,2))
 else:variants,forbidden=build_type5(g,a,b,major,c,equal)
 if p:
  for variant in variants:
   assert 1<=p-variant.target<p
   assert max(n for _,n,_ in variant.groups)<p
 gates=[]
 if c==2 and a+b:
  # For total degree <=2 the second x-difference is independent of t.
  six=((0,0,1),(1,0,-2),(2,0,1),(0,1,-1),(1,1,2),(2,1,-1))
  assert all(sum(w*x**i*t**j for x,t,w in six)==0
             for i in range(3) for j in range(3-i))
  one=const(2,1);q=var(2,0);u=var(2,1)
  other=add(one if major==0 else q,scale(u,-1))
  upper=a+b+1
  if g!=5:
   # The three GOOD singletons form a disjoint binary-zero block whose
   # scalar equals one extra large-good pair (large=small+small).
   if major==0:upper=a+b
   else:gates.append(tuple(add(scale(q,x),scale(one,-j))
                           for x in range(1,4) for j in range(1,a+b+2)))
  if a+b==2 and major==0:
   # Add the two small-pair gates: (i+j)q=r+s-1. Denominator zero
   # is impossible since 1<=r+s-1<=2*upper-1<p.
   gates.append(tuple(add(scale(q,d),scale(one,-n))
                      for n in range(1,2*upper) for d in range(1,5)))
  for s in ([u] if a else [])+([other] if b else []):
   sums=(q,scale(q,2),s,add(q,s),add(scale(q,2),s))
   gates.append(tuple(add(v,scale(one,-j)) for v in sums for j in range(1,upper+1)))
 repacked=False
 if g!=5 and not equal:
  # A triple, and for h=2 a four-position block, provide h extra
  # large-good-scalar blocks. The resulting two-valued block count is p.
  count=c if major==0 else c+a+b
  if count>=3:
   repacked=True;one=const(2,1);q=var(2,0)
   if p:
    values=tuple(v for v in range(2,p) if sum(
     1<=(-v*x)%p<=p-count for x in range(1,count+1))<3)
    gates.insert(0,tuple(add(q,scale(one,-v)) for v in values))
   elif count==3:
    gates.insert(0,tuple(add(scale(q,x),scale(one,-j))
                         for x in range(1,4) for j in range(1,3)))
   elif count==4:gates.insert(0,(add(scale(q,2),scale(one,-1)),))
   else:gates.insert(0,())
 sol=Solver(variants,forbidden,p,limit,tuple(gates))
 forms=((-ratio,1,0),) if ratio is not None else ()
 ok=sol.solve(forms)
 if ratio is not None and not p:sol.exceptions|=prime_factors(F(ratio).denominator)
 if repacked and not p:sol.exceptions|={7,11}
 return ok,sol

def rational_line_ratios(h,c):
 assert c>=3
 upper=h+c-1
 candidates={F(j,x) for x in range(1,c+1) for j in range(1,upper+1)}-{F(1)}
 return tuple(sorted(q for q in candidates if sum(
  (q*x).denominator==1 and 1<=q*x<=upper for x in range(1,c+1))>=c-2))

def field_line_ratios(h,c,p):
 return tuple(q for q in range(2,p) if sum(
  1<=(-q*x)%p<=p-h-c for x in range(1,c+1))<3)

def run_ratio_mixed(patterns=None,resume=False):
 """Ratio-sliced finite proof: only c=1,2 retain two free parameters."""
 global FAST_MODULAR
 FAST_MODULAR=True
 import json
 from pathlib import Path
 if patterns is None:patterns=((5,1,0),(4,0,1),(4,1,1),(8,0,1),(8,1,0),(8,1,1))
 all_records=[]
 expected={(1,3):(F(1,3),F(1,2),F(2,3),F(3,2),F(2),F(3)),
  (1,4):(F(1,2),F(2)),
  (2,3):(F(1,3),F(1,2),F(2,3),F(4,3),F(3,2),F(2),F(3),F(4)),
  (2,4):(F(1,2),F(2)),(2,5):(F(2),)}
 for key,ratios in expected.items():assert rational_line_ratios(*key)==ratios
 small_primes=(7,11,13,17,19,23,29)
 for g,a,b in patterns:
  h=a+b;bound=4 if h==1 else 5
  out=Path(__file__).with_name(f'mixed_ratio_{g}_{a}_{b}.json')
  prior={};records=[];last_shape=None
  if resume:
   for path in (Path(__file__).with_name('type5_defect_rational_results.json'),
                Path(__file__).with_name('mixed_defect_results.json'),out):
    if path.exists():
     for r in json.loads(path.read_text()):
      if r['ok'] and (r['g'],r['a'],r['b'])==(g,a,b):
       ratio=None if r.get('ratio') is None else str(r['ratio'])
       prior[(r['major'],r['c'],r.get('p',0),ratio)]=r
  def run(major,c,p=0,ratio=None):
   nonlocal last_shape
   shape=(major,c)
   if shape!=last_shape:
    rowdata.cache_clear();profs.cache_clear();_cached_dependency.cache_clear();_cached_integer_dependency.cache_clear();_DEPENDENCY_MATRICES.clear();last_shape=shape
   serial=None if ratio is None else str(ratio);key=(major,c,p,serial)
   if key in prior:
    r=dict(prior[key]);r['p']=p;r['ratio']=serial
    print('RATIO CHECKPOINT',(g,a,b)+key,flush=True)
   else:
    started=time.monotonic();ok,sol=run_type5(g,a,b,major,c,p,equal=(c==0),ratio=ratio)
    r={'g':g,'a':a,'b':b,'major':major,'c':c,'p':p,'ratio':serial,
       'ok':ok,'nodes':sol.nodes,'duals':len(sol.certdata),
       'exceptions':sorted(sol.exceptions),'leaves':str(sol.leaves)}
    print('RATIO',(g,a,b)+key,ok,'nodes',sol.nodes,'duals',len(sol.certdata),
          'sec',round(time.monotonic()-started,2),'exceptions',sorted(sol.exceptions),flush=True)
    assert ok and not sol.leaves,('unclosed ratio case',(g,a,b)+key,sol.leaves)
   records.append(r);out.write_text(json.dumps(records,indent=2)+'\n')
   return r
  # Retain exactly the existing two-parameter cases; do not broaden them.
  for major,c in [(0,0)]+([(1,1)] if g==5 else [])+[(0,2),(1,2)]:
   r=run(major,c)
   for p in r['exceptions']:
    if p>=7 and c<=(p-h)//2:run(major,c,p)
  # At large p, every surviving ratio occurs in these tiny rational lists.
  # At p<=c(h+c-1), exact finite line tests replace the rational multiplicity test.
  for c in range(3,bound+1):
   for major in (0,1):
    finite=set()
    for q in rational_line_ratios(h,c):
     r=run(major,c,ratio=q)
     for p in r['exceptions']:
      if p>=7 and c<=(p-h)//2 and q.denominator%p:
       value=q.numerator*pow(q.denominator,-1,p)%p
       if value in field_line_ratios(h,c,p):finite.add((p,value))
    for p in small_primes:
     if p<=c*(h+c-1) and c<=(p-h)//2:
      finite.update((p,q) for q in field_line_ratios(h,c,p))
    for p,q in sorted(finite):run(major,c,p,ratio=q)
  # Check every natural minority count at the remaining small primes.
  for p in small_primes:
   for c in range(bound+1,(p-h)//2+1):
    qs=field_line_ratios(h,c,p)
    if p>=(17 if h==1 else 19):assert not qs
    for major in (0,1):
     for q in qs:run(major,c,p,ratio=q)
  print('RATIO TOPOLOGY COMPLETE',g,a,b,'cases',len(records),'nodes',sum(r['nodes'] for r in records),
        'duals',sum(r['duals'] for r in records),flush=True)
  all_records.extend(records)
 return all_records

def run_two_zero(resume=False):
 """Complete theorem, including exceptional characteristics; no open leaves."""
 global FAST_MODULAR
 FAST_MODULAR=False
 import json
 from pathlib import Path
 out=Path(__file__).with_name('two_zero_defect_results.json')
 records=[]
 prior={}
 last_shape=None
 if resume:
  # Working-run checkpoint only. The standalone proof replay defaults to false.
  old=Path(__file__).with_name('type5_defect_rational_results.json')
  if old.exists():
   for r in json.loads(old.read_text()):
    if r['a']==r['b']==0 and r['ok']:
     prior[(r['g'],r['major'],r['c'],0)]=r
  if out.exists():
   for r in json.loads(out.read_text()):
    if r['ok']:prior[(r['g'],r['major'],r['c'],r['p'])]=r
 def run(g,major,c,p=0):
  nonlocal last_shape
  shape=(g,major,c)
  if shape!=last_shape:
   rowdata.cache_clear();profs.cache_clear();_cached_dependency.cache_clear();_cached_integer_dependency.cache_clear();_DEPENDENCY_MATRICES.clear();last_shape=shape
  key=(g,major,c,p)
  if key in prior:
   r=dict(prior[key]);r['p']=p
   print('CHECKPOINT',key,flush=True)
  else:
   started=time.monotonic()
   ok,sol=run_type5(g,0,0,major,c,p,equal=(c==0))
   r={'g':g,'a':0,'b':0,'major':major,'c':c,'p':p,'ok':ok,
      'nodes':sol.nodes,'duals':len(sol.certdata),
      'exceptions':sorted(sol.exceptions),'leaves':str(sol.leaves)}
   print('CASE',key,ok,'nodes',sol.nodes,'duals',len(sol.certdata),
         'leaves',len(sol.leaves),'sec',round(time.monotonic()-started,2),
         'exceptions',sorted(sol.exceptions),flush=True)
   assert ok and not sol.leaves,('unclosed two-zero defect',key,sol.leaves)
  records.append(r)
  out.write_text(json.dumps(records,indent=2)+'\n')
  return r
 rational=[]
 for g in (4,8,5):
  for major,c in [(0,0)]+[(m,c) for m in (0,1) for c in range(2,5)]:
   rational.append(run(g,major,c))
 for r in rational:
  for p in r['exceptions']:
   if p<7 or r['c']>(p-1)//2:continue
   run(r['g'],r['major'],r['c'],p)
 # A94's no-omitted-pair line bound gives c<=4 already at p>=13.
 # Only p=11 has a further feasible minority count not covered rationally.
 for g in (4,8,5):
  for major in (0,1):run(g,major,5,11)
 print('PASS: all two-zero defect cases',len(records),'nodes',
       sum(r['nodes'] for r in records),'duals',sum(r['duals'] for r in records),flush=True)
 return records

def run_mixed(resume=False):
 """One large good, other good masses zero/one; K5>=2 except g5 mode."""
 global FAST_MODULAR
 FAST_MODULAR=True
 import json
 from pathlib import Path
 out=Path(__file__).with_name('mixed_defect_results.json')
 prior={};records=[];last_shape=None
 if resume:
  for path in (Path(__file__).with_name('type5_defect_rational_results.json'),out):
   if path.exists():
    for r in json.loads(path.read_text()):
     if r['ok']:prior[(r['g'],r['a'],r['b'],r['major'],r['c'],r.get('p',0),r.get('ratio'))]=r
 def run(g,a,b,major,c,p=0,ratio=None):
  nonlocal last_shape
  shape=(g,a,b,major,c)
  if shape!=last_shape:
   rowdata.cache_clear();profs.cache_clear();_cached_dependency.cache_clear();_cached_integer_dependency.cache_clear();_DEPENDENCY_MATRICES.clear();last_shape=shape
  key=shape+(p,ratio)
  if key in prior:
   r=dict(prior[key]);r['p']=p
   print('CHECKPOINT',key,flush=True)
  else:
   started=time.monotonic();ok,sol=run_type5(g,a,b,major,c,p,equal=(c==0),ratio=ratio)
   r={'g':g,'a':a,'b':b,'major':major,'c':c,'p':p,'ok':ok,
      'nodes':sol.nodes,'duals':len(sol.certdata),
      'exceptions':sorted(sol.exceptions),'leaves':str(sol.leaves),'ratio':ratio}
   print('MIXED',key,ok,'nodes',sol.nodes,'duals',len(sol.certdata),
         'leaves',len(sol.leaves),'sec',round(time.monotonic()-started,2),
         'exceptions',sorted(sol.exceptions),flush=True)
   assert ok and not sol.leaves,('unclosed mixed defect',key,sol.leaves)
  records.append(r);out.write_text(json.dumps(records,indent=2)+'\n')
  return r
 # Finish each coherent topology before starting the next one.
 for g,a,b in ((5,1,0),(4,0,1),(4,1,1),(8,0,1),(8,1,0),(8,1,1)):
  bound=5 if a+b==2 else 4
  cases=[(0,0)]+([(1,1)] if g==5 else [])+[(m,c) for m in (0,1) for c in range(2,bound+1)]
  rational=[run(g,a,b,m,c) for m,c in cases]
  for r in rational:
   for p in r['exceptions']:
    if p<7 or r['c']>(p-a-b)//2:continue
    run(g,a,b,r['major'],r['c'],p)
  # Extra small-prime minority counts absent from the rational lane.
  extra=((11,5),(13,5),(13,6)) if a+b==1 else ((17,6),(17,7))
  for p,c in extra:
   ratios=[q for q in range(2,p) if sum(1<=(-q*x)%p<=p-a-b-c for x in range(1,c+1))<3]
   expected={(1,11,5):(3,4,5,9),(1,13,5):(),(1,13,6):(3,9),
             (2,17,6):(6,),(2,17,7):(6,)}
   assert tuple(ratios)==expected[a+b,p,c]
   print('FINITE LINE CUT',a+b,p,c,ratios,flush=True)
   for m in (0,1):
    for q in ratios:run(g,a,b,m,c,p,ratio=q)
  print('TOPOLOGY COMPLETE',g,a,b,flush=True)
 print('PASS: all mixed defect cases',len(records),'nodes',sum(r['nodes'] for r in records),
       'duals',sum(r['duals'] for r in records),flush=True)
 return records

def main():
 import json
 if len(sys.argv)>1 and sys.argv[1] in ('ratio_mixed','ratio_mixed_resume'):
  return run_ratio_mixed(resume=sys.argv[1].endswith('resume'))
 if len(sys.argv)>1 and sys.argv[1] in ('ratio_one','ratio_one_resume'):
  return run_ratio_mixed((tuple(map(int,sys.argv[2:5])),),resume=sys.argv[1].endswith('resume'))
 if len(sys.argv)>1 and sys.argv[1] in ('two_zero','two_zero_resume'):
  return run_two_zero(sys.argv[1]=='two_zero_resume')
 if len(sys.argv)>1 and sys.argv[1] in ('mixed','mixed_resume'):
  return run_mixed(sys.argv[1]=='mixed_resume')
 if len(sys.argv)>1 and sys.argv[1]!='all':
  g,a,b,major,c,p=map(int,sys.argv[1:])
  ok,sol=run_type5(g,a,b,major,c,p,equal=(c==0))
  print('RESULT',g,a,b,major,c,p,ok,'nodes',sol.nodes,'duals',len(sol.certdata),
        'leaves',len(sol.leaves),'exceptions',sorted(sol.exceptions),flush=True)
  if sol.leaves:print('LEAVES',sol.leaves,flush=True)
  return
 patterns=((4,0,0),(4,0,1),(4,1,1),
           (8,0,0),(8,0,1),(8,1,0),(8,1,1))
 records=[]
 for g,a,b in patterns:
  for major,c in [(0,0)]+[(m,c) for m in (0,1)
                        for c in range(2,6 if a+b==2 else 5)]:
   started=time.monotonic()
   ok,sol=run_type5(g,a,b,major,c,equal=(c==0))
   record={'g':g,'a':a,'b':b,'major':major,'c':c,'ok':ok,
           'nodes':sol.nodes,'duals':len(sol.certdata),
           'exceptions':sorted(sol.exceptions),'leaves':str(sol.leaves)}
   records.append(record)
   print('Q',g,a,b,major,c,ok,sol.nodes,len(sol.certdata),
         'leaves',len(sol.leaves),'sec',round(time.monotonic()-started,2),
         'exceptions',sorted(sol.exceptions),flush=True)
   Path=__import__('pathlib').Path
   Path(__file__).with_name('type5_defect_rational_results.json').write_text(
      json.dumps(records,indent=2)+'\n')
   rowdata.cache_clear();profs.cache_clear();_cached_dependency.cache_clear();_cached_integer_dependency.cache_clear();_DEPENDENCY_MATRICES.clear()
 if any(not r['ok'] for r in records):
  print('OPEN CASES',[(r['g'],r['a'],r['b'],r['major'],r['c']) for r in records if not r['ok']],flush=True)
 else:print('ALL RATIONAL CASES CLOSED',len(records),flush=True)
 return records

if __name__=='__main__':main()
